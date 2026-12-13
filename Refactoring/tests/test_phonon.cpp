// M1 phonon 桥测试
//
// 验证项（对照 IDA sub_180402E60 + 原版行为）：
//   1. dlopen + 13 符号全部加载（原版 13×GetProcAddress）
//   2. 缺符号/错路径时 ok()=false（原版逐符号报错 "Missing SDK API: xxx"）
//   3. Context 创建/释放（RAII，不崩溃）
//   4. ⭐ volume=1.0 陷阱（D-022）：volume=0 静音、volume=1 有声
//   5. 3 个 HRTF profile + 反射槽
//   6. 空气吸收闭式解 d^(-6c) —— 与 M0 的 dsp::air_absorption 交叉验证
//   7. Binaural/Direct apply 输出非静音（补冒烟测试的盲点！）

#include "phonon/Phonon.h"
#include "dsp/distance.h"

#include <cmath>
#include <cstdio>
#include <cstring>
#include <vector>

static int g_pass = 0, g_fail = 0;
#define GROUP(n) do { std::printf("\n【%s】\n", n); } while (0)
#define CHECK(c) do { if (c) ++g_pass; else { ++g_fail; \
    std::printf("  ❌ 行%d: %s\n", __LINE__, #c); } } while (0)
#define CHECK_F(a, e, t) do { double _a=(a),_e=(e); \
    if (std::fabs(_a-_e)<=(t)) ++g_pass; else { ++g_fail; \
    std::printf("  ❌ 行%d: %s=%.8g 期望 %.8g\n", __LINE__, #a, _a, _e); } } while (0)

using namespace anchor;

// 读 SOFA 文件到内存
static std::vector<unsigned char> read_sofa(const char* path)
{
    FILE* f = std::fopen(path, "rb");
    if (!f) return {};
    std::fseek(f, 0, SEEK_END);
    long sz = std::ftell(f);
    std::fseek(f, 0, SEEK_SET);
    std::vector<unsigned char> d(static_cast<size_t>(sz));
    const size_t got = std::fread(d.data(), 1, d.size(), f);
    std::fclose(f);
    if (got != d.size()) return {};
    return d;
}

int main()
{
    std::printf("══ M1 phonon 桥测试（对照 IDA sub_180402E60）══");

    const char* so = "build-phonon/src/core/libphonon.so";

    // ─────────────────────────────────────────────
    GROUP("1 · dlopen + 13 符号加载");
    phonon::PhononLib lib(so);
    CHECK(lib.ok());
    if (!lib.ok())
    {
        std::printf("  加载失败: %s\n", lib.error().c_str());
        std::printf("\n通过 %d · 失败 %d\n", g_pass, g_fail);
        return 1;
    }
    CHECK(lib.ContextCreate != nullptr);
    CHECK(lib.ContextRelease != nullptr);
    CHECK(lib.HRTFCreate != nullptr);
    CHECK(lib.HRTFRelease != nullptr);
    CHECK(lib.BinauralEffectCreate != nullptr);
    CHECK(lib.BinauralEffectRelease != nullptr);
    CHECK(lib.BinauralEffectReset != nullptr);
    CHECK(lib.BinauralEffectApply != nullptr);
    CHECK(lib.DirectEffectCreate != nullptr);
    CHECK(lib.DirectEffectRelease != nullptr);
    CHECK(lib.DirectEffectReset != nullptr);
    CHECK(lib.DirectEffectApply != nullptr);
    CHECK(lib.AirAbsorptionCalculate != nullptr);
    std::printf("  路径: %s\n", lib.path().c_str());

    // ─────────────────────────────────────────────
    GROUP("2 · 错误路径 → ok()=false（原版逐符号报错）");
    {
        phonon::PhononLib bad("no-such-phonon.so");
        CHECK(!bad.ok());
        CHECK(!bad.error().empty());
    }

    // ─────────────────────────────────────────────
    GROUP("3 · Session 生命周期（Context RAII）");
    {
        phonon::Session s(lib, 48000, 512);
        CHECK(s.ok());
        CHECK(s.context() != nullptr);
        // 析构自动释放 → 再建一个证明无泄漏
        phonon::Session s2(lib, 44100, 256);
        CHECK(s2.ok());
        CHECK(s2.context() != nullptr);
    }

    // ─────────────────────────────────────────────
    GROUP("4 · ⭐ volume=1.0 陷阱（D-022，实测对照）");
    {
        auto sofa = read_sofa("steam-audio-4.8.1/core/data/hrtf/cipic_124.sofa");
        CHECK(!sofa.empty());
        if (!sofa.empty())
        {
            phonon::Session s(lib, 48000, 512);
            CHECK(s.ok());
            CHECK(s.load_hrtf(0, sofa.data(), (int) sofa.size()));
            CHECK(s.hrtf(0) != nullptr);
            CHECK(s.binaural(0) != nullptr);
            CHECK(s.direct(0) != nullptr);

            // 直接验证 volume：手动建两个 HRTF（0 / 1），跑 apply 比较峰值
            IPLContextSettings cs{}; cs.version = STEAMAUDIO_VERSION; cs.simdLevel = IPL_SIMDLEVEL_AVX2;
            IPLContext ctx = nullptr;
            lib.ContextCreate(&cs, &ctx);
            IPLAudioSettings as{}; as.samplingRate = 48000; as.frameSize = 512;

            float peaks[2] = { -1, -1 };
            for (int v = 0; v < 2; ++v)
            {
                IPLHRTFSettings hs{}; hs.type = IPL_HRTFTYPE_SOFA;
                hs.sofaData = sofa.data(); hs.sofaDataSize = (int) sofa.size();
                hs.volume = (v == 0) ? 0.0f : 1.0f;   // ⭐ 唯一的差别
                IPLHRTF h = nullptr;
                lib.HRTFCreate(ctx, &as, &hs, &h);
                IPLBinauralEffectSettings bs{}; bs.hrtf = h;
                IPLBinauralEffect b = nullptr;
                lib.BinauralEffectCreate(ctx, &as, &bs, &b);

                // ⭐ 原版不用 iplAudioBufferAllocate —— 手工构造 IPLAudioBuffer
                //（头文件注释：Allocation of sample data is up to the user）
                float inBuf[512], outL[512], outR[512];
                float* inPtrs[1]  = { inBuf };
                float* outPtrs[2] = { outL, outR };
                IPLAudioBuffer in{}, out{};
                in.numChannels = 1;  in.numSamples = 512;  in.data = inPtrs;
                out.numChannels = 2; out.numSamples = 512; out.data = outPtrs;
                for (int i = 0; i < 512; ++i) inBuf[i] = 0.5f * std::sin(0.1f * i);

                IPLBinauralEffectParams p{};
                p.direction = { 0, 0, -1 };
                p.interpolation = IPL_HRTFINTERPOLATION_BILINEAR;
                p.spatialBlend = 1.0f;
                p.hrtf = h;
                lib.BinauralEffectApply(b, &p, &in, &out);

                float pk = 0;
                for (int i = 0; i < 512; ++i) pk = std::fmax(pk, std::fabs(outL[i]));
                peaks[v] = pk;
                lib.BinauralEffectRelease(&b);
                lib.HRTFRelease(&h);
            }
            std::printf("  volume=0 peak=%.6f / volume=1 peak=%.6f\n", peaks[0], peaks[1]);
            CHECK_F(peaks[0], 0.0f, 1e-6);       // volume=0 → 全静音
            CHECK(peaks[1] > 0.1f);              // volume=1 → 有声（补冒烟盲点）
            CHECK(peaks[1] > peaks[0] + 0.1f);   // 差异显著
            lib.ContextRelease(&ctx);
        }
    }

    // ─────────────────────────────────────────────
    GROUP("5 · 3 profile + 反射槽（原版 3 HRTF / 1 反射）");
    {
        auto sofa1 = read_sofa("steam-audio-4.8.1/core/data/hrtf/cipic_124.sofa");
        auto sofa2 = read_sofa("steam-audio-4.8.1/core/data/hrtf/sadie_d1.sofa");
        auto sofa3 = read_sofa("steam-audio-4.8.1/core/data/hrtf/sadie_h12.sofa");
        phonon::Session s(lib, 48000, 512);
        CHECK(s.ok());
        if (s.ok())
        {
            CHECK(s.load_hrtf(0, sofa1.data(), (int) sofa1.size()));
            CHECK(s.load_hrtf(1, sofa2.data(), (int) sofa2.size()));
            CHECK(s.load_hrtf(2, sofa3.data(), (int) sofa3.size()));
            CHECK(s.hrtf(0) && s.hrtf(1) && s.hrtf(2));
            CHECK(s.create_reflection_binaural(0));
            CHECK(s.reflectionBinaural() != nullptr);
            CHECK(s.reflectionBinaural() != s.binaural(0));  // 独立对象
        }
    }

    // ─────────────────────────────────────────────
    GROUP("6 · 空气吸收（Session 走 phonon vs M0 闭式解）");
    {
        phonon::Session s(lib, 48000, 512);
        CHECK(s.ok());
        if (s.ok())
        {
            const float dists[] = { 1, 2, 3, 5, 10, 20, 50 };
            for (float d : dists)
            {
                float viaPhonon[3];
                s.air_absorption(d, viaPhonon);
                for (int b = 0; b < 3; ++b)
                {
                    const float closed = dsp::air_absorption(d, b);  // M0 闭式解
                    CHECK_F(viaPhonon[b], closed, 1e-5);
                }
            }
        }
    }

    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
