// M0 · 空间宏梳状滤波器（3 抽头）
//
// 依据：SPACE_MACRO_DSP.md §3（主循环）、§7（初始化）
//   对应原版：sub_1804049A0（process）、sub_180405980（init，58 行）
//
// 结构（汇编级确认，引擎 +44136）：
//   ring L/R 各 16384 float（2 × 64 KB）
//   3 条延迟线共享读写指针（writePos & 0x3FFF 回绕）
//   延迟值一阶平滑（25ms）→ 钳位 [1, 16382] → 分数延迟线性插值
//     → 一阶全通 → 增益叠加 → 输出加原始输入（不衰减）
//
// ⚠️ 未决（M4 处理）：SPACE_MACRO_DSP.md §2.1 的 v55 右声道目标
//    是 Hex-Rays shuffle 展开，可能实际是 p[3]/p[4]/p[5]——需看汇编。
//    M0 先按 §3 主循环实现（左右共享延迟索引）。
#pragma once

#include <cstdint>
#include <cstring>

namespace anchor::dsp
{

constexpr int  kCombTaps      = 3;
constexpr int  kCombRingSize  = 16384;   // 0x4000
constexpr uint32_t kCombMask  = 0x3FFF;

// 每块的处理参数（由 M4 从 12 个空间宏参数算出）
struct CombParams
{
    float delayTargets[kCombTaps];  // 目标延迟（采样数）= sr*0.001*p[3+i]
    float tapGains[kCombTaps];      // v45：各抽头增益
    float allpassCoef;              // v43：一阶全通系数（= 反射增益，§6.2）
};

// 状态（对应原版偏移，见 SPACE_MACRO_DSP.md §7.1）
struct CombState
{
    // 原版 +8..+24：全通状态
    float apStateL[kCombTaps];
    float apStateR[kCombTaps];
    // 原版 +32/+36/+40：延迟平滑值（初始 sr*0.001*{5,7,11}）
    float delaySmooth[kCombTaps];
    // 原版 +44：写指针
    uint32_t writePos;
    // 原版 +48（double）
    double sampleRate;
    // 原版 +56：平滑系数 = -expm1(-1/(sr*0.025))
    float smoothCoef;
    // 原版 +0 / +0x10000：左右环形缓冲
    float ringL[kCombRingSize];
    float ringR[kCombRingSize];
};

// 初始化（sub_180405980 的精确复刻）：
//   sr NaN → 48000；钳位 [16000, 192000]
//   smoothCoef = -expm1(-1.0/(sr*0.025))     ← 25ms 一阶低通
//   延迟初值 = sr*0.001*{5.0, 7.0, 11.0}     ← 5/7/11 ms
//   环形缓冲清零，写指针 0，全通状态 0
void comb_init(CombState& s, double sampleRate);

// 就地处理（左右声道同址输入输出）
// 输出 = 梳状叠加 + 原始输入（§3 ⑥：加的是未衰减输入）
void comb_process(CombState& s, const CombParams& p,
                  float* ioL, float* ioR, int n);

} // namespace anchor::dsp
