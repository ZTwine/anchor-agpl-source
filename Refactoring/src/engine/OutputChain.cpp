#include "engine/OutputChain.h"
#include "dsp/clip.h"

#include <cmath>
#include <cstring>

namespace anchor::engine
{

void RmsAutoGain::reset()
{
    inRms = 0.0;
    outRms = 0.0;
    count = 0;
}

bool RmsAutoGain::accumulate(double inPower, double outPower, double sampleRate)
{
    // 行 421-442：逐样本功率累加（含 0.5 系数）
    inRms  += inPower  * 0.5;
    outRms += outPower * 0.5;
    ++count;

    if (count < 128)
        return false;

    // 行 443-470：每 128 采样算一次
    if (inRms > 1e-8 && outRms > 1e-12)
    {
        const double target = std::sqrt(outRms / inRms);
        std::uint32_t bits;
        double clamped;
        if (std::isnan(target)) clamped = 0.001;
        else if (target < 0.001) clamped = 0.001;
        else if (target > 32.0) clamped = 32.0;
        else clamped = target;
        (void) bits;

        // forget = -expm1(-128/(0.2*sr))
        const double forget = -std::expm1(-128.0 / (0.2 * sampleRate));
        wet = (float) ((clamped - wet) * forget + wet);
    }
    reset();
    return true;
}

float soft_clip_output(float x)
{
    // 复用 M0 的 soft_clip（已位模式验证：T=0.95, W=0.05）
    if (std::isnan(x)) return 0.0f;
    return dsp::soft_clip(x);
}

float MonoMonitor::process(float L, float R, bool enabled, float coef20ms)
{
    // 行 519-539：20ms 平滑 + 突变直接跳
    const float target = enabled ? 1.0f : 0.0f;
    const float prev = mix;
    mix = (target - prev) * coef20ms + prev;
    if (mix == prev || std::fabs(mix - target) < 1e-6f)
    {
        mix = target;
    }
    // 返回 mono 系数供调用方做 (L+R)/2 混合：
    //   L' = (mono - L)*mix + L; R' = (mono - R)*mix + R
    // 这里只返回 mix，实际混合在调用方（需要 L/R）
    (void) L; (void) R;
    return mix;
}

void apply_mono(float& L, float& R, float w)
{
    if (w <= 0.0f) return;
    const float m = L * 0.5f + R * 0.5f;
    L = (m - L) * w + L;
    R = (m - R) * w + R;
}

float duck_ramp(float& state, bool active, float rate)
{
    // 行 473-518：目标 1/0，限幅 ±rate（两阶段共用）
    const float target = active ? 1.0f : 0.0f;
    const float delta = target - state;
    float stepv = delta;
    if (stepv > rate)  stepv = rate;
    if (stepv < -rate) stepv = -rate;
    state += stepv;
    return state;
}

void OutputProcessor::prepare(double sampleRate)
{
    sampleRate_ = sampleRate > 0.0 ? sampleRate : 48000.0;
    // ⭐ 每样本原本要算的常数，这里一次算好（性能优化）
    coef20_   = (float) (1.0 - std::exp(-1.0 / (sampleRate_ * 0.02)));
    duckRate_ = duck_rate_default(sampleRate_);
    cachedGain_ = 1.0f;
    lastGainDb_ = NAN;           // 强制首次重算增益

    rms.reset();
    wetFade.state = 1.0f;        // a1+47524 初值 1.0
    outGain.state = 1.0f;        // a1+43896
    mono.state = 0.0f;           // a1+6340
    duckState1 = 0.0f;
    duckState2 = 0.0f;
    std::memset(dryRingL, 0, sizeof(dryRingL));
    std::memset(dryRingR, 0, sizeof(dryRingR));
    ringPos = 0;
}

void OutputProcessor::processOne(float& outL, float& outR,
                                 float inL, float inR, float spatialL, float spatialR,
                                 const SnapshotGates& g)
{
    const float coef20 = coef20_;
    const int idx = ringPos;

    // ── 输入环形缓冲：读历史干声，写当前 ──
    const float dryL = dryRingL[idx];   // v59（L 通道历史）
    const float dryR = dryRingR[idx];   // v58（R 通道历史）
    dryRingL[idx] = inL;
    dryRingR[idx] = inR;

    // ── ① wet 交叉淡入 ──
    const float wetfade = wetFade.step(g.bypass ? 0.0f : g.wet, coef20);
    float L = wet_crossfade(spatialL, dryL, wetfade);
    float R = wet_crossfade(spatialR, dryR, wetfade);
    if (!g.hasHrtf) { L = dryL; R = dryR; }   // 无 HRTF 直通

    // ── ② 输出增益平滑 ──
    // 非 bypass: 目标 = 10^(dB/20); bypass: 目标 = RMS wet（这里用 1.0 近似）
    // ⭐ pow(10,dB/20) 只在 dB 变化时算（原来每样本算一次）
    if (!g.bypass && g.outputGainDb != lastGainDb_)
    {
        cachedGain_ = (float) std::pow(10.0, g.outputGainDb / 20.0);
        lastGainDb_ = g.outputGainDb;
    }
    const float gainTarget = g.bypass ? rms.wet : cachedGain_;
    const float env = outGain.step(gainTarget, coef20);
    L *= env;
    R *= env;

    // ── ③ 软削波（motionEnabled && !bypass）──
    if (g.motionEnabled && !g.bypass)
    {
        L = soft_clip_output(L);
        R = soft_clip_output(R);
    }

    // ── ④ RMS 累加（用 0.5 能量）+ 每 128 autoGain ──
    const double inPow = ((double) dryL * dryL + (double) dryR * dryR) * 0.5;
    rms.accumulate(inPow, ((double) L * L + (double) R * R) * 0.5, sampleRate_);

    // ⚠️ v91/v92（L-wet*dry）只进遥测，不改音频 —— 不在这里做

    // ── ⑤ Ducking#1：软削波结果渐入混入 ──
    const float rate = duckRate_;   // ⭐ prepare 时算好，不再每样本算
    const float s1 = duck_ramp(duckState1, g.duckMain && g.duckGate2, rate);
    if (s1 > 0.0f)
    {
        L += (soft_clip_output(L) - L) * s1;
        R += (soft_clip_output(R) - R) * s1;
    }

    // ── ⑥ Ducking#2：真正减干声（默认门关）──
    const float s2 = duck_ramp(duckState2, g.duckMain && g.duckGate3, rate);
    if (s2 > 0.0f)
    {
        L -= (s2 * dryL) * rms.wet;
        R -= (s2 * dryR) * rms.wet;
    }

    // ── ⑦ monoMonitor ──
    const float mw = mono.step(g.monoMonitor ? 1.0f : 0.0f, coef20);
    const float mfinal = (std::fabs(mw - (g.monoMonitor ? 1.0f : 0.0f)) < 1e-6f)
                         ? (g.monoMonitor ? 1.0f : 0.0f) : mw;
    apply_mono(L, R, mfinal);

    ringPos = (ringPos + 1) & 127;

    outL = L;
    outR = R;
}

} // namespace anchor::engine
