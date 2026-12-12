// libphonon.so 冒烟测试：验证 Linux 原生 phonon 能读 SOFA HRTF 并做双耳渲染。
// 目的：证明 Steam Audio 4.8.1 的 Linux 构建可用（与 Windows 版同源同数据）。
//
// 用法（从 ANCHOR.vst3 目录）：
//   g++ -std=gnu++17 -O2 test-phonon-smoke.cpp -o build-phonon/test-phonon-smoke \
//       -Isteam-audio-4.8.1/fmod/include -Lbuild-phonon/src/core -lphonon \
//       -Wl,-rpath,"$PWD/build-phonon/src/core"
//   ./build-phonon/test-phonon-smoke
#include <phonon/phonon.h>

#include <cmath>
#include <cstdio>
#include <cstring>
#include <vector>

static const char* kSofaPaths[] = {
    "steam-audio-4.8.1/core/data/hrtf/cipic_124.sofa",
    "steam-audio-4.8.1/core/data/hrtf/sadie_d1.sofa",
    "steam-audio-4.8.1/core/data/hrtf/sadie_h12.sofa",
};

int main() {
    int errors = 0;

    // ── 1. Context ──
    IPLContextSettings ctxSettings{};
    ctxSettings.version = STEAMAUDIO_VERSION;
    ctxSettings.simdLevel = IPL_SIMDLEVEL_AVX2;

    IPLContext context = nullptr;
    IPLerror err = iplContextCreate(&ctxSettings, &context);
    if (err != IPL_STATUS_SUCCESS || context == nullptr) {
        std::printf("[1] Context: FAIL (err=%d)\n", static_cast<int>(err));
        return 1;
    }
    std::printf("[1] Context: OK (version=%u)\n", ctxSettings.version);

    // ── 2. 三个 HRTF 档案：内存 SOFA → IPLHRTF → Binaural / Direct ──
    const IPLint32 numChannels = 128;
    IPLHRTF hrtfs[3] = {nullptr, nullptr, nullptr};
    IPLBinauralEffect binaurals[3] = {nullptr, nullptr, nullptr};
    IPLDirectEffect directs[3] = {nullptr, nullptr, nullptr};

    for (int i = 0; i < 3; ++i) {
        FILE* f = std::fopen(kSofaPaths[i], "rb");
        if (!f) {
            std::printf("[2] %s: cannot open\n", kSofaPaths[i]);
            ++errors; continue;
        }
        std::fseek(f, 0, SEEK_END);
        const long size = std::ftell(f);
        std::fseek(f, 0, SEEK_SET);
        std::vector<unsigned char> data(static_cast<size_t>(size));
        const size_t got = std::fread(data.data(), 1, data.size(), f);
        std::fclose(f);
        if (got != data.size()) {
            std::printf("[2] %s: read failed\n", kSofaPaths[i]);
            ++errors; continue;
        }

        IPLAudioSettings audioSettings{};
        audioSettings.samplingRate = 48000;
        audioSettings.frameSize = 512;

        IPLHRTFSettings hrtfSettings{};
        hrtfSettings.type = IPL_HRTFTYPE_SOFA;
        hrtfSettings.sofaData = data.data();
        hrtfSettings.sofaDataSize = static_cast<IPLint32>(data.size());

        IPLHRTF hrtf = nullptr;
        err = iplHRTFCreate(context, &audioSettings, &hrtfSettings, &hrtf);
        if (err != IPL_STATUS_SUCCESS || hrtf == nullptr) {
            std::printf("[2] HRTF %d (%s): FAIL err=%d\n", i, kSofaPaths[i], static_cast<int>(err));
            ++errors; continue;
        }

        IPLBinauralEffectSettings binauralSettings{};
        binauralSettings.hrtf = hrtf;
        IPLBinauralEffect binaural = nullptr;
        err = iplBinauralEffectCreate(context, &audioSettings, &binauralSettings, &binaural);
        if (err != IPL_STATUS_SUCCESS || binaural == nullptr) {
            std::printf("[2] Binaural %d: FAIL err=%d\n", i, static_cast<int>(err));
            ++errors; continue;
        }

        IPLDirectEffectSettings directSettings{};
        IPLDirectEffect direct = nullptr;
        err = iplDirectEffectCreate(context, &audioSettings, &directSettings, &direct);
        if (err != IPL_STATUS_SUCCESS || direct == nullptr) {
            std::printf("[2] Direct %d: FAIL err=%d\n", i, static_cast<int>(err));
            ++errors; continue;
        }

        hrtfs[i] = hrtf;
        binaurals[i] = binaural;
        directs[i] = direct;
        std::printf("[2] HRTF %d (%s): OK  (%ld bytes)\n", i, kSofaPaths[i], size);
    }

    // ── 3. 双耳渲染 ──
    if (binaurals[0] && directs[0]) {
        const IPLint32 numSamples = 512;

        std::vector<float> in(numSamples);
        for (int s = 0; s < numSamples; ++s)
            in[s] = 0.5f * std::sin(0.1f * static_cast<float>(s));

        // 输入单声道，输出双耳（2 声道）
        IPLAudioBuffer inBuffer{};
        IPLAudioBuffer outBuffer{};
        if (iplAudioBufferAllocate(context, 1, numSamples, &inBuffer) != IPL_STATUS_SUCCESS
            || iplAudioBufferAllocate(context, 2, numSamples, &outBuffer) != IPL_STATUS_SUCCESS) {
            std::printf("[3] alloc: FAIL\n");
            ++errors;
        } else {
            std::memcpy(inBuffer.data[0], in.data(), numSamples * sizeof(float));

            // ANCHOR 的用法：单位方向向量（+X 右, +Y 上, -Z 前）+ 距离增益走 DirectEffect
            IPLBinauralEffectParams binauralParams{};
            binauralParams.direction.x = 0.0f;
            binauralParams.direction.y = 0.0f;
            binauralParams.direction.z = -1.0f;
            binauralParams.interpolation = IPL_HRTFINTERPOLATION_BILINEAR;
            binauralParams.spatialBlend = 1.0f;
            binauralParams.hrtf = hrtfs[0];

            IPLDirectEffectParams directParams{};
            directParams.flags = IPL_DIRECTEFFECTFLAGS_APPLYDISTANCEATTENUATION;
            directParams.distanceAttenuation = 1.0f;
            directParams.airAbsorption[0] = 1.0f;
            directParams.airAbsorption[1] = 1.0f;
            directParams.airAbsorption[2] = 1.0f;
            directParams.directivity = 1.0f;
            directParams.occlusion = 1.0f;

            // IPLAudioEffectState 只表示"是否有尾音"，不是错误码
            IPLAudioEffectState state = iplBinauralEffectApply(binaurals[0], &binauralParams, &inBuffer, &outBuffer);
            if (state != IPL_AUDIOEFFECTSTATE_TAILCOMPLETE) {
                std::printf("[3] BinauralApply: tail remaining (%d), may need flushing\n", static_cast<int>(state));
            } else {
                const float* outL = outBuffer.data[0];
                const float* outR = outBuffer.data[1];
                float peakL = 0.0f, peakR = 0.0f;
                for (int s = 0; s < numSamples; ++s) {
                    peakL = std::fmax(peakL, std::fabs(outL[s]));
                    peakR = std::fmax(peakR, std::fabs(outR[s]));
                }
                std::printf("[3] BinauralApply: OK  peakL=%.6f peakR=%.6f  diff=%.6f\n",
                            peakL, peakR, std::fabs(peakL - peakR));
                if (!(peakL > 1e-6f) || !(peakR > 1e-6f)) {
                    std::printf("     output is silent!\n");
                    ++errors;
                }
            }

            state = iplDirectEffectApply(directs[0], &directParams, &inBuffer, &outBuffer);
            if (state != IPL_AUDIOEFFECTSTATE_TAILCOMPLETE) {
                std::printf("[3] DirectApply: tail remaining (%d)\n", static_cast<int>(state));
            } else {
                std::printf("[3] DirectApply: OK\n");
            }

            iplAudioBufferFree(context, &inBuffer);
            iplAudioBufferFree(context, &outBuffer);
        }
    }

    // ── 4. 空气吸收（ANCHOR 用 log(dist) 技巧的那个调用）──
    {
        IPLVector3 source{};                                  // (0,0,0)
        IPLVector3 listener{};                                 // (0,-3,0) -> 间距 = 3.0
        listener.y = -(0.5f * 6.0f);
        IPLAirAbsorptionModel model{};
        model.type = IPL_AIRABSORPTIONTYPE_DEFAULT;

        float absorption[3] = {0.0f, 0.0f, 0.0f};
        iplAirAbsorptionCalculate(context, source, listener, &model, absorption);
        std::printf("[4] AirAbsorption: [%.6f %.6f %.6f]\n",
                    absorption[0], absorption[1], absorption[2]);
        // 距离 3.0，exp(-0.0002*3) = 0.99940 ; exp(-0.0017*3) = 0.99492 ; exp(-0.0182*3) = 0.94674
        const float expect[3] = { 0.99940018f, 0.99491298f, 0.94686382f };
        for (int b = 0; b < 3; ++b) {
            if (std::fabs(absorption[b] - expect[b]) > 1e-4f) {
                std::printf("     band %d: expected %.6f\n", b, expect[b]);
                ++errors;
            }
        }
    }

    // ── 清理 ──
    for (int i = 0; i < 3; ++i) {
        if (binaurals[i]) iplBinauralEffectRelease(&binaurals[i]);
        if (directs[i])   iplDirectEffectRelease(&directs[i]);
        if (hrtfs[i])     iplHRTFRelease(&hrtfs[i]);
    }
    if (context) iplContextRelease(&context);

    std::printf("\n%s (errors=%d)\n", errors == 0 ? "ALL PASS" : "HAS FAILURES", errors);
    return errors == 0 ? 0 : 1;
}
