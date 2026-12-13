#include "dsp/comb.h"

#include <cmath>

namespace anchor::dsp
{

void comb_init(CombState& s, double sampleRate)
{
    // §7 行 16-31：采样率钳位
    double sr = sampleRate;
    if (std::isnan(sr))
        sr = 48000.0;
    sr = fmin(fmax(sr, 16000.0), 192000.0);   // 0x40CF40 / 0x410770

    s.sampleRate = sr;

    // §7 行 33-36：延迟平滑系数（25 ms 一阶低通）
    s.smoothCoef = (float) (-expm1(-1.0 / (sr * 0.025)));

    // §7 行 47-55：初始延迟 5/7/11 ms
    const double srMs = sr * 0.001;
    s.delaySmooth[0] = (float) (srMs * 5.0);
    s.delaySmooth[1] = (float) (srMs * 7.0);
    s.delaySmooth[2] = (float) (srMs * 11.0);

    // §7 行 37-46 + 状态清零
    s.writePos = 0;
    std::memset(s.ringL, 0, sizeof(s.ringL));
    std::memset(s.ringR, 0, sizeof(s.ringR));
    std::memset(s.apStateL, 0, sizeof(s.apStateL));
    std::memset(s.apStateR, 0, sizeof(s.apStateR));
}

void comb_process(CombState& s, const CombParams& p,
                  float* ioL, float* ioR, int n)
{
    const float smooth = s.smoothCoef;

    for (int i = 0; i < n; ++i)
    {
        const float inL = ioL[i];
        const float inR = ioR[i];
        float outL = 0.0f;
        float outR = 0.0f;

        for (int t = 0; t < kCombTaps; ++t)
        {
            // ① 延迟值平滑（一阶低通）→ 钳位 [1, 16382]（§3 ①）
            float cur = (p.delayTargets[t] - s.delaySmooth[t]) * smooth
                        + s.delaySmooth[t];
            s.delaySmooth[t] = cur;
            cur = fminf(fmaxf(cur, 1.0f), 16382.0f);

            // ② 读环形缓冲（分数延迟 + 线性插值）（§3 ②）
            const int   d   = (int) ((uint16_t) (s.writePos - (uint16_t) (int) cur)) & (int) kCombMask;
            const int   d1  = (d - 1) & (int) kCombMask;
            const float frac = cur - (float) (int) cur;

            const float sL0 = s.ringL[d];
            const float sL1 = s.ringL[d1];
            const float interpL = frac * sL1 + (1.0f - frac) * sL0;

            const float sR0 = s.ringR[d];
            const float sR1 = s.ringR[d1];
            const float interpR = (1.0f - frac) * sR0 + frac * sR1;

            // ③ 一阶全通 + 去 denormal（§3 ③）
            float apL = (interpL - s.apStateL[t]) * p.allpassCoef + s.apStateL[t];
            s.apStateL[t] = apL;
            if (fabsf(apL) < 1e-20f)
            {
                apL = 0.0f;
                s.apStateL[t] = 0.0f;
            }

            float apR = (interpR - s.apStateR[t]) * p.allpassCoef + s.apStateR[t];
            s.apStateR[t] = apR;
            if (fabsf(apR) < 1e-20f)
            {
                apR = 0.0f;
                s.apStateR[t] = 0.0f;
            }

            // 增益叠加（§3 ③/④ 尾）
            outL += p.tapGains[t] * apL;
            outR += p.tapGains[t] * apR;
        }

        // ⑤ 写环形缓冲（当前输入）（§3 ⑤）
        s.ringL[s.writePos] = inL;
        s.ringR[s.writePos] = inR;
        s.writePos = (s.writePos + 1) & kCombMask;

        // ⑥ 输出 = 梳状叠加 + 原始输入（§3 ⑥：加的是未衰减输入）
        ioL[i] = outL + inL;
        ioR[i] = outR + inR;
    }
}

} // namespace anchor::dsp
