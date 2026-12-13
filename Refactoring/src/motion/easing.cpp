#include "motion/easing.h"

namespace anchor::motion
{

double easing(double phase, int type)
{
    // sub_180407DA0：clamp [0,1]（v7=0, v8=1, 按 a1 符号选）
    double v = phase;
    if (v < 0.0)  v = 0.0;
    if (v > 1.0)  v = 1.0;

    switch (type)
    {
    case 1: return v * v;                          // Ease In
    case 2: return 1.0 - (1.0 - v) * (1.0 - v);    // Ease Out
    case 3: return (3.0 - (v + v)) * (v * v);      // Ease In Out / smoothstep
    default: return v;                             // Linear
    }
}

} // namespace anchor::motion
