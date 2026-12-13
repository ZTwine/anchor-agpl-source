#include "dsp/coords.h"

namespace anchor::dsp
{

Vec3 dir_from_spherical(float azDeg, float elDeg)
{
    const float azRad = azDeg * kDegToRad;
    const float elRad = elDeg * kDegToRad;

    const float cosEl = cosf(elRad);
    return Vec3{
        sinf(azRad) * cosEl,    // x
        sinf(elRad),            // y
        -cosf(azRad) * cosEl,   // z（−Z 朝前）
    };
}

Spherical spherical_from_cartesian(Vec3 p)
{
    const float horiz = hypotf(p.x, p.z);  // 水平投影
    return Spherical{
        atan2f(p.x, -p.z) * kRadToDeg,             // azimuth（⭐ -z）
        atan2f(p.y, horiz) * kRadToDeg,            // elevation
        hypotf(horiz, p.y),                        // radius
    };
}

} // namespace anchor::dsp
