// M7 · BinauralRenderer 实现（真实 phonon binaural，替换 M6 假湿声）
#include "phonon/BinauralRenderer.h"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstring>

namespace anchor::phonon
{

namespace
{
    constexpr double kPi = 3.14159265358979323846;

    // slot → SOFA 文件名（size 常量与原版内嵌逐一相等，见任务规格）
    const char* const kSofaNames[Session::kNumProfiles] = {
        "cipic_124.sofa", "sadie_d1.sofa", "sadie_h12.sofa"
    };

    std::vector<unsigned char> read_file(const std::string& path)
    {
        std::FILE* f = std::fopen(path.c_str(), "rb");
        if (!f) return {};
        std::fseek(f, 0, SEEK_END);
        const long sz = std::ftell(f);
        std::fseek(f, 0, SEEK_SET);
        if (sz <= 0) { std::fclose(f); return {}; }
        std::vector<unsigned char> d(static_cast<size_t>(sz));
        const size_t got = std::fread(d.data(), 1, d.size(), f);
        std::fclose(f);
        if (got != d.size()) return {};
        return d;
    }

}

BinauralRenderer::BinauralRenderer() = default;
BinauralRenderer::~BinauralRenderer() { releaseDirects(); }

void BinauralRenderer::releaseDirects()
{
    if (lib_ && lib_->ok())
    {
        if (stereoDirect_) lib_->DirectEffectRelease(&stereoDirect_);
        if (monoDirect_)   lib_->DirectEffectRelease(&monoDirect_);
    }
    stereoDirect_ = nullptr;
    monoDirect_ = nullptr;
}

bool BinauralRenderer::makeDirects(int sampleRate)
{
    if (!session_ || !session_->ok()) return false;
    releaseDirects();

    IPLAudioSettings as{};
    as.samplingRate = sampleRate;
    as.frameSize = frameSize_;

    // 立体声 Direct（2ch）—— 显式 numChannels=2
    IPLDirectEffectSettings ds2{};
    ds2.numChannels = 2;
    if (lib_->DirectEffectCreate(session_->context(), &as, &ds2, &stereoDirect_)
        != IPL_STATUS_SUCCESS || !stereoDirect_)
    {
        error_ = "stereo DirectEffectCreate failed";
        return false;
    }

    // 单声道 Direct（1ch）—— 显式 numChannels=1
    IPLDirectEffectSettings ds1{};
    ds1.numChannels = 1;
    if (lib_->DirectEffectCreate(session_->context(), &as, &ds1, &monoDirect_)
        != IPL_STATUS_SUCCESS || !monoDirect_)
    {
        error_ = "mono DirectEffectCreate failed";
        return false;
    }
    return true;
}

bool BinauralRenderer::init(PhononLib& lib, int sampleRate, const std::string& sofaDir)
{
    lib_ = &lib;
    ready_ = false;
    usingBuiltin_ = false;
    error_.clear();

    session_ = std::make_unique<Session>(lib, sampleRate, frameSize_);
    if (!session_->ok())
    {
        error_ = "Session failed: " + session_->error();
        return false;
    }

    // 逐 slot 加载 SOFA；失败回退 builtin（volume=1.0 已在 Session 内处理）
    bool any = false;
    for (int slot = 0; slot < Session::kNumProfiles; ++slot)
    {
        std::string path = sofaDir;
        if (!path.empty() && path.back() != '/' && path.back() != '\\') path += '/';
        path += kSofaNames[slot];

        sofaData_[slot] = read_file(path);
        bool ok = false;
        if (!sofaData_[slot].empty())
            ok = session_->load_hrtf(slot, sofaData_[slot].data(), (int) sofaData_[slot].size());
        if (!ok)
        {
            usingBuiltin_ = true;
            sofaData_[slot].clear();
            ok = session_->load_builtin_hrtf(slot);
        }
        if (ok && slot == 0) any = true;
    }

    // 至少 profile 0 + 反射可用
    if (!any || !session_->hrtf(0) || !session_->binaural(0))
    {
        error_ = "HRTF/Binaural init failed: " + session_->error();
        return false;
    }
    if (!session_->create_reflection_binaural(profile_) || !session_->reflectionBinaural())
    {
        error_ = "reflection Binaural init failed: " + session_->error();
        return false;
    }
    if (!makeDirects(sampleRate))
        return false;

    // 复用一个 BinauralEffectParams，其余字段固定，direction 每次 render 改
    bparams_ = IPLBinauralEffectParams{};
    bparams_.interpolation = IPL_HRTFINTERPOLATION_BILINEAR;  // = 1
    bparams_.spatialBlend = 1.0f;
    bparams_.peakDelays = nullptr;

    ready_ = true;
    return true;
}

void BinauralRenderer::setProfile(int p)
{
    if (!session_ || !session_->ok()) return;
    profile_ = std::max(0, std::min(Session::kNumProfiles - 1, p));
    // 反射 Binaural 复用当前 profile 的 HRTF → 必须重建
    session_->create_reflection_binaural(profile_);
}

void BinauralRenderer::rotateY(float x, float y, float z, float theta,
                               float& ox, float& oy, float& oz)
{
    const float s = std::sin((float) theta);
    const float c = std::cos((float) theta);
    ox = x * c - z * s;
    oy = y;
    oz = z * c + x * s;
}

void BinauralRenderer::makeDirectParams(IPLDirectEffectParams& out,
                                        const spatial::DirectEffectParams& in) const
{
    // 两个结构位布局完全一致（44B）：flags, transmissionType, distanceAttenuation,
    // airAbsorption[3], directivity, occlusion, transmission[3]。逐字段拷贝，不 memset。
    out.flags = (IPLDirectEffectFlags) in.flags;
    out.transmissionType = (IPLTransmissionType) in.transmissionType;
    out.distanceAttenuation = in.distanceAttenuation;
    for (int b = 0; b < IPL_NUM_BANDS; ++b)
        out.airAbsorption[b] = b < 3 ? in.airAbsorption[b] : 1.0f;
    out.directivity = in.directivity;
    out.occlusion = in.occlusion;
    for (int b = 0; b < IPL_NUM_BANDS; ++b)
        out.transmission[b] = b < 3 ? in.transmission[b] : 1.0f;
}

void BinauralRenderer::renderStereo(float* wetL, float* wetR,
                                    const float* inL, const float* inR,
                                    const spatial::DirectEffectParams& direct,
                                    float srcX, float srcY, float srcZ,
                                    float azimuthSmooth, float wetBlend)
{
    if (!ready_ || !session_) return;
    const int n = frameSize_;

    // 归一化方向（listener→source 单位向量）
    const float mag = std::sqrt(srcX*srcX + srcY*srcY + srcZ*srcZ);
    const float inv = 1.0f / std::fmax(mag, 1e-8f);
    const float nx = srcX * inv, ny = srcY * inv, nz = srcZ * inv;

    // θ = ((azimuthSmooth*40)+8)*π/180；主 rot(-θ)，反射 rot(+θ)
    const float theta = (float) (((azimuthSmooth * 40.0f) + 8.0f) * kPi / 180.0);
    float mx, my, mz, rx, ry, rz;
    rotateY(nx, ny, nz, -theta, mx, my, mz);
    rotateY(nx, ny, nz, +theta, rx, ry, rz);

    // ── 栈上 deinterleaved buffer ──
    float inBufL[128], inBufR[128];
    float dirL[128], dirR[128];
    float mainL[128], mainR[128], reflL[128], reflR[128];
    std::memcpy(inBufL, inL, sizeof(float) * static_cast<size_t>(n));
    std::memcpy(inBufR, inR, sizeof(float) * static_cast<size_t>(n));
    std::memset(dirL, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(dirR, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(mainL, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(mainR, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(reflL, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(reflR, 0, sizeof(float) * static_cast<size_t>(n));

    float* inPtrs2[2]  = { inBufL, inBufR };
    float* dirPtrs2[2] = { dirL, dirR };
    float* mainPtrs[2] = { mainL, mainR };
    float* reflPtrs[2] = { reflL, reflR };
    float* onePtr[1]   = { dirL };
    float* reflOnePtr[1]= { dirR };

    IPLAudioBuffer in2{}, dir2{}, mainOut{}, reflOut{};
    in2.numChannels = 2;  in2.numSamples = n;  in2.data = inPtrs2;
    dir2.numChannels = 2; dir2.numSamples = n; dir2.data = dirPtrs2;
    mainOut.numChannels = 2; mainOut.numSamples = n; mainOut.data = mainPtrs;
    reflOut.numChannels = 2; reflOut.numSamples = n; reflOut.data = reflPtrs;

    IPLAudioBuffer mainIn{}, reflIn{};
    mainIn.numChannels = 1; mainIn.numSamples = n; mainIn.data = onePtr;
    reflIn.numChannels = 1; reflIn.numSamples = n; reflIn.data = reflOnePtr;

    IPLDirectEffectParams dp{};
    makeDirectParams(dp, direct);

    // 1) Direct(2ch) → dirL/dirR
    lib_->DirectEffectApply(stereoDirect_, &dp, &in2, &dir2);

    // 复用 bparams_，只改 direction / hrtf / spatialBlend
    bparams_.hrtf = session_->hrtf(profile_);
    bparams_.spatialBlend = wetBlend;

    // 2) 主 Binaural：单声道 dirL → mainL/mainR，方向 rot(-θ)
    bparams_.direction = IPLVector3{ mx, my, mz };
    lib_->BinauralEffectApply(session_->binaural(profile_), &bparams_, &mainIn, &mainOut);

    // 3) 反射 Binaural：单声道 dirR → reflL/reflR，方向 rot(+θ)
    bparams_.direction = IPLVector3{ rx, ry, rz };
    lib_->BinauralEffectApply(session_->reflectionBinaural(), &bparams_, &reflIn, &reflOut);

    // 4) 25% 混合
    for (int i = 0; i < n; ++i)
    {
        wetL[i] = (reflL[i] + mainL[i]) * 0.25f;
        wetR[i] = (reflR[i] + mainR[i]) * 0.25f;
    }
}

void BinauralRenderer::renderMono(float* wetL, float* wetR, const float* in,
                                  const spatial::DirectEffectParams& direct,
                                  float srcX, float srcY, float srcZ, float wetBlend)
{
    if (!ready_ || !session_) return;
    const int n = frameSize_;

    const float mag = std::sqrt(srcX*srcX + srcY*srcY + srcZ*srcZ);
    const float inv = 1.0f / std::fmax(mag, 1e-8f);
    const float nx = srcX * inv, ny = srcY * inv, nz = srcZ * inv;

    float monoIn[128], dirMono[128], bL[128], bR[128];
    std::memcpy(monoIn, in, sizeof(float) * static_cast<size_t>(n));
    std::memset(dirMono, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(bL, 0, sizeof(float) * static_cast<size_t>(n));
    std::memset(bR, 0, sizeof(float) * static_cast<size_t>(n));

    float* oneIn[1]  = { monoIn };
    float* oneDir[1] = { dirMono };
    float* outPtrs[2]= { bL, bR };
    IPLAudioBuffer in1{}, dir1{}, bout{};
    in1.numChannels = 1; in1.numSamples = n; in1.data = oneIn;
    dir1.numChannels = 1; dir1.numSamples = n; dir1.data = oneDir;
    bout.numChannels = 2; bout.numSamples = n; bout.data = outPtrs;

    IPLDirectEffectParams dp{};
    makeDirectParams(dp, direct);

    // Direct(1ch) → Binaural(主, 无旋转, 1ch→2ch)
    lib_->DirectEffectApply(monoDirect_, &dp, &in1, &dir1);

    bparams_.hrtf = session_->hrtf(profile_);
    bparams_.spatialBlend = wetBlend;
    bparams_.direction = IPLVector3{ nx, ny, nz };
    lib_->BinauralEffectApply(session_->binaural(profile_), &bparams_, &dir1, &bout);

    for (int i = 0; i < n; ++i)
    {
        wetL[i] = bL[i] * 0.5f;
        wetR[i] = bR[i] * 0.5f;
    }
}

} // namespace anchor::phonon
