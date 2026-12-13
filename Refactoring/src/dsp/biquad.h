// M0 · Biquad（二阶 IIR，M7 计量表用）
//
// 依据：REVERB_INIT.md §8（验证轮更正后的判定）
//   计量滤波链 = 3 通道 × 2 级联 biquad（K-weighting 同构）
//   高 shelf：fc = 5284.078578647628 Hz，Q = 0.7071752369554196
//   低 shelf：fc = 119.8061151453059  Hz，Q = 0.5003270373238773
//   （系数 = tan 双线性变换，具体布局见 112 B/块结构 —— ⚠️ M7 时再对齐）
//
// 本文件只提供通用 DF1 biquad + 两个 shelf 设计；
// 精确到原版 112 字节块布局的对齐推迟到 M7（计量表整体延后）。
#pragma once

#include <array>

namespace anchor::dsp
{

struct BiquadCoeffs
{
    float b0, b1, b2, a1, a2;  // 归一化（a0 = 1）
};

struct BiquadState
{
    float x1 = 0, x2 = 0, y1 = 0, y2 = 0;  // DF1 状态
};

inline float biquad_process(const BiquadCoeffs& c, BiquadState& s, float x)
{
    const float y = c.b0 * x + c.b1 * s.x1 + c.b2 * s.x2 - c.a1 * s.y1 - c.a2 * s.y2;
    s.x2 = s.x1;  s.x1 = x;
    s.y2 = s.y1;  s.y1 = y;
    return y;
}

// RBJ 高 shelf（计量链第 1 级的形态）
// kMeterHighShelfFreq = 5284.078578647628，kMeterHighShelfQ = 0.7071752369554196
BiquadCoeffs design_high_shelf(double sampleRate, float gainDb,
                               double fc = 5284.078578647628,
                               double q = 0.7071752369554196);

// RBJ 低 shelf（计量链第 2 级的形态）
// kMeterLowShelfFreq = 119.8061151453059，kMeterLowShelfQ = 0.5003270373238773
BiquadCoeffs design_low_shelf(double sampleRate, float gainDb,
                              double fc = 119.8061151453059,
                              double q = 0.5003270373238773);

} // namespace anchor::dsp
