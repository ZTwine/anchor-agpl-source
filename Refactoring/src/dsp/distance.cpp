#include "dsp/distance.h"

#include <cmath>

namespace anchor::dsp
{

float distance_law(float d)
{
    // D-012：钳位常量的十进制字面量恰好舍入到原版位模式
    const float kMinDist = 0.35f;    // 0x3EB33333 = 0.349999994
    const float kMaxDist = 86.61f;  // 0x42AD3852 = 86.6100006

    d = fminf(fmaxf(d, kMinDist), kMaxDist);

    // D-007：两段式。汇编 comiss xmm8(1.0), xmm6(d); jbe → powf 分支
    if (d >= 1.0f)
        return powf(d, -0.30000001192092896f);  // 0xBE99999A
    return (1.0f - d) * 0.21999999880790710f + 1.0f;  // 0x3E6147AE
}

float air_absorption(float d, int band)
{
    // d <= 1：原版 log1pf(max(d-1,0)) = 0 → exp(0) = 1
    if (d <= 1.0f)
        return 1.0f;

    const float c = kAirAbsorptionCoef[band & 3];
    // 闭式解：exp(-c * 6*ln(d)) = d^(-6c)
    return powf(d, -6.0f * c);
}

float loudness_comp(float d)
{
    // D-024：行 634。v87 由行 628 的 fmaxf(...,1.0) 保证 >= 1，
    // 但这里仍防御性钳位，保持公式自洽
    if (d < 1.0f)
        d = 1.0f;
    return fminf(powf(d, 0.18000000715255737f) * 2.8f, 4.0f);
}

} // namespace anchor::dsp
