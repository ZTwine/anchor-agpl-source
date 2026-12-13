#include "dsp/biquad.h"

#include <cmath>

namespace anchor::dsp
{

// RBJ Audio EQ Cookbook 的 shelf 变换。
// ⚠️ 原版用 tan 双线性变换（REVERB_INIT.md），与 RBJ 形式等价；
// 精确系数布局（含 Q 的位模式）在 M7 启用时对拍。

static BiquadCoeffs design_shelf(double sr, double fc, double q, double gainDb, bool high)
{
    const double A  = pow(10.0, gainDb / 40.0);
    const double w0 = 2.0 * 3.14159265358979323846 * fc / sr;
    const double cw = cos(w0);
    const double sw = sin(w0);
    const double alpha = sw / (2.0 * q);

    double b0, b1, b2, a0, a1, a2;
    if (high)
    {
        const double twoSqrtAAlpha = 2.0 * std::sqrt(A) * alpha;
        b0 = A * ((A + 1.0) + (A - 1.0) * cw + twoSqrtAAlpha);
        b1 = -2.0 * A * ((A - 1.0) + (A + 1.0) * cw);
        b2 = A * ((A + 1.0) + (A - 1.0) * cw - twoSqrtAAlpha);
        a0 = (A + 1.0) - (A - 1.0) * cw + twoSqrtAAlpha;
        a1 = 2.0 * ((A - 1.0) - (A + 1.0) * cw);
        a2 = (A + 1.0) - (A - 1.0) * cw - twoSqrtAAlpha;
    }
    else
    {
        const double twoSqrtAAlpha = 2.0 * std::sqrt(A) * alpha;
        b0 = A * ((A + 1.0) - (A - 1.0) * cw + twoSqrtAAlpha);
        b1 = 2.0 * A * ((A - 1.0) - (A + 1.0) * cw);
        b2 = A * ((A + 1.0) - (A - 1.0) * cw - twoSqrtAAlpha);
        a0 = (A + 1.0) + (A - 1.0) * cw + twoSqrtAAlpha;
        a1 = -2.0 * ((A - 1.0) + (A + 1.0) * cw);
        a2 = (A + 1.0) + (A - 1.0) * cw - twoSqrtAAlpha;
    }

    return BiquadCoeffs{
        (float) (b0 / a0), (float) (b1 / a0), (float) (b2 / a0),
        (float) (a1 / a0), (float) (a2 / a0),
    };
}

BiquadCoeffs design_high_shelf(double sampleRate, float gainDb, double fc, double q)
{
    return design_shelf(sampleRate, fc, q, gainDb, true);
}

BiquadCoeffs design_low_shelf(double sampleRate, float gainDb, double fc, double q)
{
    return design_shelf(sampleRate, fc, q, gainDb, false);
}

} // namespace anchor::dsp
