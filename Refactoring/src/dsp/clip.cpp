#include "dsp/clip.h"

#include <cmath>

namespace anchor::dsp
{

float soft_clip(float x)
{
    const float ax = fabsf(x);
    if (ax <= kSoftClipThreshold)
        return x;
    return copysignf(tanhf((ax - kSoftClipThreshold) / kSoftClipWidth) * kSoftClipWidth
                         + kSoftClipThreshold,
                     x);
}

} // namespace anchor::dsp
