// M7 · BinauralRenderer 单测（真实 phonon + SOFA）
//
// 验证项：
//   1. dlopen libphonon.so + init(BinauralRenderer) 成功（SOFA 或 builtin）
//   2. renderStereo 冲激输入 → 输出非静音、左右有差异（HRTF 生效）
//   3. renderMono 冲激输入 → 输出非静音、左右有差异
//   4. direction 旋转：不同 azSmooth 输出不同（θ = (az*40+8)°）
//   5. phonon/SOFA 不可用时 skip（不 fail，兼容性能环境差异）
//
// 工作目录约定与 test_phonon 一致：ANCHOR.vst3/
#include "phonon/BinauralRenderer.h"
#include "spatial/Spatial.h"

#include <cmath>
#include <cstdio>
#include <cstring>

static int g_pass = 0, g_fail = 0;
#define GROUP(n) do { std::printf("\n【%s】\n", n); } while (0)
#define CHECK(c) do { if (c) ++g_pass; else { ++g_fail; \
    std::printf("  FAIL line %d: %s\n", __LINE__, #c); } } while (0)

using namespace anchor;

static float peak (const float* b, int n)
{
    float p = 0.0f;
    for (int i = 0; i < n; ++i) p = fmaxf (p, fabsf (b[i]));
    return p;
}

static float lrdiff (const float* l, const float* r, int n)
{
    float s = 0.0f;
    for (int i = 0; i < n; ++i) s += fabsf (l[i] - r[i]);
    return s;
}

int main()
{
    std::printf("=== M7 BinauralRenderer 单测（真实 phonon binaural）===\n");

    const char* so = "build-phonon/src/core/libphonon.so";
    const char* sofaDir = "steam-audio-4.8.1/core/data/hrtf";

    GROUP("1 · dlopen + init");
    phonon::PhononLib lib (so);
    if (!lib.ok())
    {
        std::printf("  SKIP: dlopen 失败: %s\n", lib.error().c_str());
        std::printf("\n通过 %d · 失败 %d (skipped)\n", g_pass, g_fail);
        return 0;
    }
    CHECK (lib.ok());

    phonon::BinauralRenderer r;
    bool inited = r.init (lib, 48000, sofaDir);
    if (!inited)
    {
        std::printf("  SKIP: renderer.init 失败: %s\n", r.error().c_str());
        std::printf("\n通过 %d · 失败 %d (skipped)\n", g_pass, g_fail);
        return 0;
    }
    CHECK (r.ready());
    std::printf("  frameSize=%d profile=%d builtinFallback=%d\n",
                r.frameSize(), r.profile(), (int) r.usingBuiltin());

    const int n = r.frameSize();

    // DirectEffectParams（distance=2m，flags=3）
    spatial::DirectEffectParams direct;
    spatial::build_direct_params (direct, 2.0f);

    GROUP("2 · renderStereo 冲激 → 非静音 + 左右差异");
    {
        float inL[128] = {}, inR[128] = {}, wetL[128] = {}, wetR[128] = {};
        inL[0] = 1.0f; inR[0] = 1.0f;
        // 方向偏右前：srcX=0.7, srcY=0, srcZ=-0.7
        r.renderStereo (wetL, wetR, inL, inR, direct,
                        0.7f, 0.0f, -0.7f, 0.0f, 1.0f);
        const float pl = peak (wetL, n), pr = peak (wetR, n);
        const float dlr = lrdiff (wetL, wetR, n);
        std::printf("  peakL=%.6f peakR=%.6f |L-R|=%.6f\n", pl, pr, dlr);
        CHECK (pl > 1e-4f);
        CHECK (pr > 1e-4f);
        CHECK (dlr > 1e-4f);   // HRTF 左右差异
    }

    GROUP("3 · renderMono 冲激 → 非静音 + 左右差异");
    {
        float in[128] = {}, wetL[128] = {}, wetR[128] = {};
        in[0] = 1.0f;
        r.renderMono (wetL, wetR, in, direct,
                      0.7f, 0.0f, -0.7f, 1.0f);
        const float pl = peak (wetL, n), pr = peak (wetR, n);
        const float dlr = lrdiff (wetL, wetR, n);
        std::printf("  peakL=%.6f peakR=%.6f |L-R|=%.6f\n", pl, pr, dlr);
        CHECK (pl > 1e-4f);
        CHECK (pr > 1e-4f);
        CHECK (dlr > 1e-4f);
    }

    GROUP("4 · direction 旋转：不同 azSmooth 输出不同（θ=(az*40+8)°）");    {
        // 用相同的持续正弦输入，分别 azSmooth=0 和 0.75，输出应明显不同。
        // 每次新建 renderer，避免 effect 内部状态串扰。
        float inL[128] = {}, inR[128] = {};
        float aL[128] = {}, aR[128] = {}, bL[128] = {}, bR[128] = {};
        for (int i = 0; i < n; ++i)
        {
            const float s = 0.3f * std::sin (0.05f * i);
            inL[i] = inR[i] = s;
        }
        {
            phonon::BinauralRenderer r0;
            if (r0.init (lib, 48000, sofaDir))
                r0.renderStereo (aL, aR, inL, inR, direct,
                                 0.8f, 0.0f, -0.6f, 0.0f, 1.0f);
        }
        {
            phonon::BinauralRenderer r1;
            if (r1.init (lib, 48000, sofaDir))
                r1.renderStereo (bL, bR, inL, inR, direct,
                                 0.8f, 0.0f, -0.6f, 0.75f, 1.0f);
        }
        float diff = 0.0f;
        for (int i = 0; i < n; ++i)
            diff += fabsf (bL[i] - aL[i]) + fabsf (bR[i] - aR[i]);
        std::printf("  sum|a-b|=%.6f\n", diff);
        CHECK (diff > 1e-4f);
    }

    GROUP("5 · setProfile 只切槽（不重建对象）+ 仍可渲染");
    {
        phonon::BinauralRenderer rp;
        const bool okInit = rp.init (lib, 48000, sofaDir);
        CHECK (okInit);
        if (okInit)
        {
            CHECK (rp.profile() == 0);
            rp.setProfile (1);
            CHECK (rp.profile() == 1);
            rp.setProfile (2);
            CHECK (rp.profile() == 2);
            // 越界 profile 被 clamp 到合法范围
            rp.setProfile (99);
            CHECK (rp.profile() == 2);
            rp.setProfile (-5);
            CHECK (rp.profile() == 0);

            // 切到 profile 1 后渲染仍非静音、左右有差异
            rp.setProfile (1);
            float inL[128] = {}, inR[128] = {}, wetL[128] = {}, wetR[128] = {};
            inL[0] = 1.0f; inR[0] = 1.0f;
            rp.renderStereo (wetL, wetR, inL, inR, direct,
                             0.7f, 0.0f, -0.7f, 0.0f, 1.0f);
            const float pl = peak (wetL, n), pr = peak (wetR, n);
            const float dlr = lrdiff (wetL, wetR, n);
            std::printf ("  profile1 peakL=%.6f peakR=%.6f |L-R|=%.6f\n", pl, pr, dlr);
            CHECK (pl > 1e-4f);
            CHECK (pr > 1e-4f);
            CHECK (dlr > 1e-4f);
        }
    }

    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
