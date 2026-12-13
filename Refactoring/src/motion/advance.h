// M3 · 运动相位推进（sub_1804072E0，7 参数）
//
// 依据：docs/pseudocode/MOTION_ADVANCE_FULL.md（IDA 逐行）
//
// 状态块（引擎 +41312）：
//   +0 double  平滑 tempo
//   +8 bool    freeRunning
//   +16 double motionPhase (0..1)
//   +24 double motionTravel (累加)
//   +32 double motionStartSeconds
//   +40 int    lastMotionType
//   +44 bool   hasAnchor
//   +45 bool   hasClock
//   +46 bool   lastReverse
//   +47 bool   needResync
//   +48 float  directionPhase (圈相位)
//   +52 int    lastShapeId
//
// 三条 travel 更新路径（行 227-271）：
//   A: syncEnabled + 宿主播放 + (无锚点/需重锚) → ppqPos / beatsPerCycle
//   B: spatialModel + 有时钟 + ... → (hostPos - startRef) / duration
//   C: 其他 → travel += blockSeconds / cycleSeconds
#pragma once

namespace anchor::motion
{

struct MotionStateView
{
    float type;          // a3[0]   motion type
    int   division;      // a3[1]   byte 4  → beatsPerCycle 的 sync 等级
    bool  motionLoop;    // byte 8
    float duration;      // a3[7]   byte 28
    float phaseInit;     // a3[38]  byte 152（重置初始相位 0..2）
    float initPhaseOff;  // a3[39]  byte 156（初始圈相位）
    float turns;         // a3[32]  byte 128
    float shapeId;       // a3[40]
    bool  spatialModel;  // byte 84
    bool  syncEnabled;   // byte 9
    bool  reverse;       // byte 10
    float easingType;    // a2[23]（传给 trajectory 的 easing）
    float startRef;      // (double)a3+18, byte 144
};

struct HostTimingView
{
    bool   playing;      // a4+0
    bool   changed;      // a4+2  位置有变化
    bool   recording;    // a4+32 录音中
    bool   hasClock;     // a4+33
    double tempo;        // a4+16
    double ppqPos;       // a4+8
    double hostPosSec;   // a4+40
    int    timeSigNum;   // a2+24 (beatsPerCycle)
    int    timeSigDen;   // a2+28
};

struct AdvanceState
{
    double smoothTempo = 0;      // +0
    bool   freeRunning = false;  // +8
    double phase = 0;            // +16 (0..1)
    double travel = 0;           // +24 (累加)
    double startSeconds = 0;     // +32
    int    lastType = -1;        // +40
    bool   hasAnchor = false;    // +44
    bool   hasClock = false;     // +45
    bool   lastReverse = false;  // +46
    bool   needResync = false;   // +47
    float  directionPhase = 0;   // +48
    int    lastShapeId = -1;     // +52
};

// sub_180408A30：motionSync → 每周期拍数
//   sync<4: pow(2,sync)*0.25
//   sync>=4: pow(2, clamp(sync-4,0,3)) * (num*4/den)，无拍号或 num/den<=0 → 0
double beats_per_cycle(int sync, bool hasTimeSig, int num, int den);

// sub_180407DA0 的低层 easing 在 easing.h
// 圈相位翻转（行 114-147）：reverse 变化时按类型乘圈数，remainderf 折回 [-0.5,0.5]
void apply_reverse_flip(AdvanceState& st, const MotionStateView& ms);

// 模型变更 → 重置（行 79-113）
void check_reset(AdvanceState& st, const MotionStateView& ms);

// 相位推进主函数（行 158-274）
//   blockSeconds = 128 / sampleRate
//   hasSignal    = 有输入信号
//   返回归一化相位 phase（0..1），交给 trajectory 求值
double advance(AdvanceState& st, const MotionStateView& ms,
               const HostTimingView& host, double blockSeconds, bool hasSignal);

} // namespace anchor::motion
