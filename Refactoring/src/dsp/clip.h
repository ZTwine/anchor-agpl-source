// M0 · 软削波
//
// 依据：AUDIOCALLBACK_FULL.md §8（行 396-420）
//
// 公式（汇编级确认）：
//   |x| <= T : x                    （线性区，直通）
//   |x| >  T : copysign(tanh((|x|-T)/W)*W + T, x)
//
// 常量（十进制字面量恰好舍入到原版位模式）：
//   T = 0.95f → 0x3F733333 = 0.94999998807907104
//   W = 0.05f → 0x3D4CCCCD = 0.05000000074505806
#pragma once

namespace anchor::dsp
{

inline constexpr float kSoftClipThreshold = 0.95f;  // 0x3F733333
inline constexpr float kSoftClipWidth     = 0.05f;  // 0x3D4CCCCD

// 软削波：|x| > 0.95 才起作用，最大输出 ≈ ±1.0（tanh 饱和）
float soft_clip(float x);

} // namespace anchor::dsp
