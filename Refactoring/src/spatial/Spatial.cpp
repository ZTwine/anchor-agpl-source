#include "spatial/Spatial.h"
#include "dsp/distance.h"

#include <cmath>

namespace anchor::spatial
{

static constexpr double kPi = 3.141592653589793;

void build_direct_params(DirectEffectParams& out, float distance)
{
    // 行 381：flags = 3 = distance attenuation | air absorption
    out.flags = 3;

    // 行 383-386：距离律（M0 distance_law 已含 clamp，这里用裸公式保持一致）
    //   ⚠️ DIRECT_EFFECT_PARAMS.md §3：先 clamp [0.35,86.61] 再两段式
    float d = distance;
    if (d < 0.35f) d = 0.35f;
    if (d > 86.61f) d = 86.61f;
    out.distanceAttenuation = dsp::distance_law(d);

    // 行 387-400：空气吸收。原版通过 phonon 的假距离技巧，
    //   数学等价闭式解 d^(-6c)（M0 air_absorption 已 7×3 实测验证）
    for (int b = 0; b < 3; ++b)
        out.airAbsorption[b] = dsp::air_absorption(d, b);

    // 其余字段保持默认（directivity/occlusion/transmission 恒 1，未使用）
}

void stereo_rotate(Direction& mainOut, Direction& reflOut,
                   const Direction& in, float azSmooth, float extent)
{
    // 行 488：θ = ((v61*40)+8) * π / 180
    const float thetaDeg = azSmooth * 40.0f + 8.0f;
    const float theta = (float)(thetaDeg * kPi / 180.0);

    Direction v = in;

    // extent>0：方向展宽（行 492-504）
    //   v66 = extent*0.45 + Y; norm; 方向 = normalize({Z, v66, X})
    if (extent > 0.0f)
    {
        const float v66 = extent * 0.44999998807907104f + v.y;
        const float mag = std::sqrt(v.z*v.z + v66*v66 + v.x*v.x);
        const float inv = 1.0f / std::fmax(mag, 0.0099999998f);
        v = Direction{ v.z * inv, v66 * inv, v.x * inv };
    }

    // 主方向：rotate -θ（行 505-509）
    //   x' = x*cos(-θ) - z*sin(-θ); z' = z*cos(-θ) + x*sin(-θ)
    {
        const float s = sinf(-theta), c = cosf(-theta);
        mainOut = Direction{ v.x * c - v.z * s, v.y, v.z * c + v.x * s };
    }

    // 反射方向：extent>0 先做 Y 展宽，再 rotate +θ（行 518-535）
    Direction r = v;
    if (extent > 0.0f)
    {
        const float v72 = v.y - extent * 0.25f;
        const float mag = std::sqrt(v.z*v.z + v72*v72 + v.x*v.x);
        const float inv = 1.0f / std::fmax(mag, 0.0099999998f);
        r = Direction{ v.z * inv, v72 * inv, v.x * inv };
    }
    {
        const float s = sinf(theta), c = cosf(theta);
        // 行 533-535: x'=x*cos - z*sin (这里 x/z 是 ANCHOR Z/Y/X 顺序)
        reflOut = Direction{ r.x * c - r.z * s, r.y, r.z * c + r.x * s };
    }
}

float loudness_comp(float distance)
{
    return dsp::loudness_comp(distance);
}

void apply_autogain_smooth(double& state, float target, float coef,
                           float* wetL, float* wetR, int n, bool hasSignal)
{
    // 行 641-730：逐样本一阶低通（double 状态）+ 乘进湿声
    for (int i = 0; i < n; ++i)
    {
        state = ((double) target - state) * (double) coef + state;
        wetL[i] = (float) (wetL[i] * state);
        wetR[i] = (float) (wetR[i] * state);
        if (!hasSignal)
        {
            wetL[i] = 0.0f;
            wetR[i] = 0.0f;
        }
    }
}

void stereo_spatial_mix(float* wetL, float* wetR,
                        const float* reflL, const float* reflR, int n, bool stereo)
{
    if (stereo)
    {
        // 行 543-578：wet[i] = (refl[i] + wet[i]) * 0.25
        for (int i = 0; i < n; ++i)
        {
            wetL[i] = (reflL[i] + wetL[i]) * 0.25f;
            wetR[i] = (reflR[i] + wetR[i]) * 0.25f;
        }
    }
    else
    {
        // 行 595-612：单声道两路各 ×0.5
        for (int i = 0; i < n; ++i)
        {
            wetL[i] *= 0.5f;
            wetR[i] *= 0.5f;
        }
    }
}

} // namespace anchor::spatial
