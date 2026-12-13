// M5 · audioCallback 输出链（sub_180403C10）
//
// 依据：docs/pseudocode/AUDIOCALLBACK_FULL.md §5-§11（IDA 逐行）
//       FINDINGS.md D-024/D-025（响度补偿 vs RMS 跟踪是两套机制）
//       m4-boundary 边界裁决（本模块负责写宿主输出）
//
// 职责：逐样本处理 —— 输入环形缓冲、wet 交叉淡入、软削波、
//       RMS autoGain 跟踪、减干声、ducking×2、monoMonitor、写宿主 L/R。
// 状态跨块持久（一阶平滑器的 state 都放在 struct 里）。
#pragma once

#include <cstdint>
#include <cmath>

namespace anchor::engine
{

// 一阶平滑器（20ms 通用系数 a1+47532 = 1-exp(-1/(sr*0.02))）
struct Smoother
{
    float state = 0.0f;
    float step(float target, float coef)
    {
        state = (target - state) * coef + state;
        return state;
    }
};

// RMS autoGain 跟踪器（行 421-470，恒活）
//   inputRms/outputRms 是 double 累加器
//   每 128 样本：target = clamp(sqrt(outRms/inRms), 0.001, 32)
//              forget = -expm1(-128/(0.2*sr))
//              wet += (target - wet) * forget
struct RmsAutoGain
{
    double inRms = 0.0;       // a1+44088
    double outRms = 0.0;      // a1+44096
    uint32_t count = 0;       // a1+44128
    float wet = 1.0f;         // a1+44112（wet 混合量）

    // 逐样本累加输入/输出功率。返回本样本是否触发了 128 样本更新
    bool accumulate(double inPower, double outPower, double sampleRate);

    // 重置累加器
    void reset();
};

// 软削波（行 396-420）：|x|>0.95 → tanh((|x|-0.95)/0.05)*0.05+0.95
// NaN → 0；只在 motionEnabled && !bypass 时由调用方启用
float soft_clip_output(float x);

// monoMonitor 平滑混合器（行 519-539）
//   门 byte39，20ms 平滑，突变直接跳，(L+R)/2 混合
struct MonoMonitor
{
    float mix = 0.0f;         // a1+6340
    float process(float L, float R, bool enabled, float coef20ms);
};

// duck 状态斜坡（行 473-518 两阶段共用）：限幅趋近目标（0 或 1）
// state a1+44116/#44120, rate a1+44124
// ⚠️ rate 默认 = 1/(0.015*sr)（prepare sub_180405B00 覆盖 engineInit 的 0.001）
//    48kHz → ≈0.001389
float duck_ramp(float& state, bool active, float rate);

// duck 速率默认值（D-035 修正：不是 0.001）
inline float duck_rate_default(double sampleRate)
{
    return (float) (1.0 / (0.015 * sampleRate));
}

// wet 交叉淡入（行 376-395，稳态形式）
//   out = spatial * wetfade + (1 - wetfade) * dry
//   wetfade = a1+47524，一阶平滑向 wet 参数（bypass 时向 0）
inline float wet_crossfade(float spatial, float dry, float wetfade)
{
    return spatial * wetfade + (1.0f - wetfade) * dry;
}

// monoMonitor 双声道混合（行 519-539）
//   mixL = (L+R)/2; L' = (mixL-L)*w+L; R' = (mixL-R)*w+R
//   注意原版 R 用旧 state，稳态两者相等
void apply_mono(float& L, float& R, float w);

// 快照门控位（byte 索引）
struct SnapshotGates
{
    bool bypass;      // byte 36
    bool monoMonitor; // byte 39
    bool duckGate2;   // byte 40
    bool duckGate3;   // byte 41
    bool duckMain;    // byte 42
    bool motionEnabled; // byte 48
    bool hasHrtf;     // a1+47360
    float wet;        // wet 参数（0..1）
    float outputGainDb; // 输出增益 dB（-24..12）
};

// ── 完整逐样本输出处理器（sub_180403C10 行 316-539）──
// 状态跨块持久。所有门控来自快照 byte。
struct OutputProcessor
{
    RmsAutoGain rms;              // a1+44088/44096/44112
    Smoother wetFade;             // a1+47524（向 wet 参数平滑）
    Smoother outGain;             // a1+43896（输出增益包络）
    Smoother mono;                // a1+6340（monoMonitor）
    float duckState1 = 0.0f;      // a1+44116
    float duckState2 = 0.0f;      // a1+44120
    float dryRingL[128]{};        // a1+46252（历史干声）
    float dryRingR[128]{};        // a1+46764
    int ringPos = 0;              // a1+47552

    // ── 性能缓存（prepare 时算一次，避免每样本重复超越函数）──
    double sampleRate_ = 48000.0;
    float coef20_   = 0.0f;       // 1 - exp(-1/(sr*0.02))  通用 20ms 系数
    float duckRate_ = 0.0f;       // 1/(0.015*sr)
    float cachedGain_ = 1.0f;     // 10^(dB/20)，仅 dB 变化时重算
    float lastGainDb_ = NAN;      // NaN 强制首次计算

    void prepare(double sampleRate);

    // 处理一个样本。
    //   inL/inR = 当前宿主输入（会被写入环形缓冲）
    //   spatialL/spatialR = processBlock 写的湿声（a1+45228/45740）
    //   返回写出的 outL/outR
    // 门控: bypass(36), mono(39), duckMain(42), duckGate2(40), duckGate3(41), motion(48), hasHrtf
    // ⚠️ sampleRate 由 prepare() 缓存，不再每样本传入（原先每样本算 exp/pow/duck rate）
    void processOne(float& outL, float& outR,
                    float inL, float inR, float spatialL, float spatialR,
                    const SnapshotGates& g);
};

} // namespace anchor::engine
