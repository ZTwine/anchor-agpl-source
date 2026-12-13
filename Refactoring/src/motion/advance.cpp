#include "motion/advance.h"
#include "motion/easing.h"

#include <cmath>

namespace anchor::motion
{

double beats_per_cycle(int sync, bool hasTimeSig, int num, int den)
{
    // sub_180408A30
    if (sync >= 4)
    {
        if (!hasTimeSig || num <= 0 || den <= 0)
            return 0.0;
        int exp = sync - 4;
        if (exp < 0) exp = 0;
        if (exp > 3) exp = 3;
        return std::pow(2.0, (double) exp) * ((double) num * 4.0 / (double) den);
    }
    int e = sync;
    if (e < 0) e = 0;   // 原版 clamp(sync,0,...) via 指针选择
    return std::pow(2.0, (double) e) * 0.25;
}

void check_reset(AdvanceState& st, const MotionStateView& ms)
{
    // 行 79-113：motion type / shapeId 变化 → 重置
    if ((int) ms.type != st.lastType || (int) ms.shapeId != st.lastShapeId)
    {
        if (ms.spatialModel)
        {
            double p = std::isnan(ms.phaseInit) ? 0.0 : (double) ms.phaseInit;
            if (p < 0.0) p = 0.0;
            if (p > 2.0) p = 2.0;              // 0x4000000000000000 = 2.0
            st.phase = p;
        }
        else
            st.phase = 0.0;

        double off = std::isnan(ms.initPhaseOff) ? 0.0 : (double) ms.initPhaseOff;
        st.directionPhase = (float) off;
        st.needResync = false;
        st.hasClock = false;
        st.lastType = (int) ms.type;
        st.lastShapeId = (int) ms.shapeId;
        st.lastReverse = ms.reverse;
    }
}

void apply_reverse_flip(AdvanceState& st, const MotionStateView& ms)
{
    // 行 114-147：reverse 翻转 → 圈相位按类型倍数调整
    if (!ms.spatialModel)
        return;
    if (ms.reverse == st.lastReverse)
        return;

    const int type = (int) ms.type;
    double mult;
    if (type == 2)                       // Orbit
        mult = 1.0;
    else if (type == 6 || type == 7)     // Spiral / Helix
        mult = ms.turns;
    else if (type == 9)                  // FigureEight
        mult = 1.0;
    else
    {
        st.lastReverse = ms.reverse;
        return;                          // 其他模型跳过翻转
    }

    const double oldDir = st.lastReverse ? -1.0 : 1.0;
    const double newDir = ms.reverse ? -1.0 : 1.0;
    const double eased = easing(st.phase, (int) ms.easingType);
    const double delta = eased * (newDir - oldDir) * mult;

    // remainderf(v24, 1.0) → [-0.5, 0.5]
    double v24 = delta + st.directionPhase;
    st.directionPhase = (float) std::remainder(v24, 1.0);
    st.lastReverse = ms.reverse;
}

double advance(AdvanceState& st, const MotionStateView& ms,
               const HostTimingView& host, double blockSeconds, bool hasSignal)
{
    check_reset(st, ms);
    apply_reverse_flip(st, ms);

    // 行 169：有输入信号 + (未录音 或 位置变化) 才推进
    if (!(hasSignal && (!host.recording || host.changed)))
        return st.phase;

    // ── duration 钳位 [0.125, 120] ──
    double dur = std::isnan(ms.duration) ? 120.0 : (double) ms.duration;
    if (dur < 0.125) dur = 0.125;
    if (dur > 120.0) dur = 120.0;

    // ── freeRunning 判定（行 186-190）──
    st.freeRunning = false;
    if (ms.syncEnabled &&
        (!host.playing || std::isnan(host.tempo) || host.tempo <= 0.0))
        st.freeRunning = true;

    // ── tempo 平滑 + 周期秒数（行 193-208）──
    double cycleSeconds = dur;
    if (ms.syncEnabled && !st.freeRunning)
    {
        if (st.smoothTempo > 0.0)
        {
            const double forget = -std::expm1(-blockSeconds / 0.15);  // τ=0.15s
            st.smoothTempo = (host.tempo - st.smoothTempo) * forget + st.smoothTempo;
        }
        else
            st.smoothTempo = host.tempo;

        const double beats = beats_per_cycle(
            ms.division, host.timeSigNum > 0, host.timeSigNum, host.timeSigDen);
        if (beats <= 0.0)
            st.freeRunning = true;
        else
            cycleSeconds = beats * 60.0 / st.smoothTempo;   // ⭐ 周期秒数
    }

    // ── blockSeconds 钳位 [0, 120]（行 210-225）──
    double bs = std::isnan(blockSeconds) ? 0.0 : blockSeconds;
    if (bs < 0.0) bs = 0.0;
    if (bs > 120.0) bs = 120.0;
    const double phaseStep = bs / cycleSeconds;

    // ── 三条 travel 更新路径（行 227-271）──
    // 路径 A：宿主节拍同步（绝对路径）— 需 sync 标志，暂由调用方 host.ppqPos 有效隐含
    // 路径 B：spatialModel + 时钟
    // 路径 C：增量累加
    bool absolute = false;
    // 路径 A：宿主节拍同步（行 227-243）—— syncEnabled + 播放 + 无锚/需重锚
    if (ms.syncEnabled && !st.freeRunning && host.playing &&
        (!st.hasClock || st.needResync) && !std::isnan(host.ppqPos))
    {
        const double beats = beats_per_cycle(
            ms.division, host.timeSigNum > 0, host.timeSigNum, host.timeSigDen);
        st.travel = (beats <= 0.0) ? st.travel : std::fmax(host.ppqPos / beats, 0.0);
        absolute = true;
    }
    // 路径 B：spatialModel + 宿主时钟
    else if (ms.spatialModel && host.hasClock && !st.hasAnchor &&
        !std::isnan(host.hostPosSec) && !std::isnan(ms.startRef))
    {
        double t = std::isnan(ms.duration) ? 120.0 : (double) ms.duration;
        if (t < 0.125) t = 0.125;
        if (t > 120.0) t = 120.0;
        st.travel = std::fmax((host.hostPosSec - ms.startRef) / t, 0.0);
        absolute = true;
    }
    if (!absolute)
        st.travel = phaseStep + st.travel;

    st.hasAnchor = false;
    st.needResync = false;

    // ── 漂移锚定（行 276-284）──
    if (host.hasClock && !std::isnan(host.hostPosSec) && !std::isnan(ms.startRef))
    {
        st.startSeconds = host.hostPosSec;
        st.hasClock = true;
    }

    // ── 相位归一化（行 291-309）──
    double travel = st.travel;
    if (std::isnan(travel)) { st.travel = 0; travel = 0; }
    const int type = (int) ms.type;
    const bool pingpong = (type == 2) || (type == 0 && ms.motionLoop);
    double phase;
    if (type == 3)                       // Flyby：三角波 fmod 2
    {
        double m = std::fmod(travel, 2.0);
        st.travel = m;
        phase = (m > 1.0) ? (2.0 - m) : m;
    }
    else if (pingpong)                   // Orbit / Static-like：fract
    {
        phase = travel - std::floor(travel);
        st.travel = phase;
    }
    else                                 // 其他：min(1, travel)
    {
        phase = std::fmin(1.0, travel);
        st.travel = phase;
    }
    st.phase = phase;
    return phase;
}

} // namespace anchor::motion
