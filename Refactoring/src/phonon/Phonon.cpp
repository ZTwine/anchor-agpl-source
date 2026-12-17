#include "phonon/Phonon.h"

#include <dlfcn.h>
#include <cmath>

namespace anchor::phonon
{

// ═══════════════════════════════════════════════════════════
// PhononLib —— dlopen + 13×dlsym（对应原版 GetProcAddress 表）
// ═══════════════════════════════════════════════════════════
PhononLib::PhononLib(const std::string& path) : path_(path)
{
    handle_ = dlopen(path_.c_str(), RTLD_NOW | RTLD_LOCAL);
    if (!handle_)
    {
        error_ = std::string("dlopen failed: ") + dlerror();
        return;
    }
    if (!load_all())
        error_ = std::string("dlsym failed: ") + dlerror();
}

PhononLib::~PhononLib()
{
    if (handle_)
        dlclose(handle_);
}

// 模板辅助：取一个符号，任一失败即整体失败
template <typename T>
static bool sym(void* h, const char* name, T& out)
{
    dlerror();  // 清旧错误
    void* p = dlsym(h, name);
    const char* err = dlerror();
    if (err || !p)
        return false;
    // 函数指针转换（POSIX dlsym 明确允许）
    out = reinterpret_cast<T>(p);
    return true;
}

bool PhononLib::load_all()
{
    // ⭐ 13 个符号 —— 与原版 sub_180402E60 行 282-370 完全一致
    bool all = true;
    all &= sym(handle_, "iplContextCreate",            ContextCreate);
    all &= sym(handle_, "iplContextRelease",           ContextRelease);
    all &= sym(handle_, "iplHRTFCreate",               HRTFCreate);
    all &= sym(handle_, "iplHRTFRelease",              HRTFRelease);
    all &= sym(handle_, "iplBinauralEffectCreate",     BinauralEffectCreate);
    all &= sym(handle_, "iplBinauralEffectRelease",    BinauralEffectRelease);
    all &= sym(handle_, "iplBinauralEffectReset",      BinauralEffectReset);
    all &= sym(handle_, "iplBinauralEffectApply",      BinauralEffectApply);
    all &= sym(handle_, "iplDirectEffectCreate",       DirectEffectCreate);
    all &= sym(handle_, "iplDirectEffectRelease",      DirectEffectRelease);
    all &= sym(handle_, "iplDirectEffectReset",        DirectEffectReset);
    all &= sym(handle_, "iplDirectEffectApply",        DirectEffectApply);
    all &= sym(handle_, "iplAirAbsorptionCalculate",   AirAbsorptionCalculate);
    return all;
}

// ═══════════════════════════════════════════════════════════
// Session —— Context/HRTF/Effect 生命周期（RAII）
// ═══════════════════════════════════════════════════════════
Session::Session(PhononLib& lib, int sampleRate, int frameSize)
    : lib_(lib)
{
    if (!lib_.ok())
    {
        error_ = "PhononLib not loaded: " + lib_.error();
        return;
    }

    audio_.samplingRate = sampleRate;
    audio_.frameSize = frameSize;

    // 原版行 388-392：ContextCreate(ctxSettings, &ctx)
    IPLContextSettings ctx{};
    ctx.version = STEAMAUDIO_VERSION;
    ctx.simdLevel = IPL_SIMDLEVEL_AVX2;
    if (lib_.ContextCreate(&ctx, &ctx_) != IPL_STATUS_SUCCESS || !ctx_)
    {
        error_ = "iplContextCreate failed";
        return;
    }
    ok_ = true;
}

Session::~Session()
{
    if (!lib_.ok())
        return;

    // 逆序释放（原版清理段）
    for (int i = 0; i < kNumProfiles; ++i)
    {
        if (reflection_[i]) lib_.BinauralEffectRelease(&reflection_[i]);
        if (directs_[i])   lib_.DirectEffectRelease(&directs_[i]);
        if (binaurals_[i]) lib_.BinauralEffectRelease(&binaurals_[i]);
        if (hrtfs_[i])     lib_.HRTFRelease(&hrtfs_[i]);
    }
    if (ctx_) lib_.ContextRelease(&ctx_);
}

bool Session::load_hrtf(int slot, const unsigned char* sofaData, int sofaBytes)
{
    if (!ok_ || slot < 0 || slot >= kNumProfiles)
        return false;
    if (hrtfs_[slot])
        lib_.HRTFRelease(&hrtfs_[slot]);

    IPLHRTFSettings hs{};
    hs.type = IPL_HRTFTYPE_SOFA;
    hs.sofaData = sofaData;
    hs.sofaDataSize = sofaBytes;
    // ⭐⭐ D-022：volume 必须 = 1.0（0.0 → tanh/HRTF 归零 → 全静音，实测确认）
    hs.volume = 1.0f;
    hs.normType = IPL_HRTFNORMTYPE_NONE;

    if (lib_.HRTFCreate(ctx_, &audio_, &hs, &hrtfs_[slot]) != IPL_STATUS_SUCCESS
        || !hrtfs_[slot])
    {
        error_ = "iplHRTFCreate failed";
        return false;
    }

    // 原版行 452-456：BinauralEffectCreate
    IPLBinauralEffectSettings bs{};
    bs.hrtf = hrtfs_[slot];
    if (lib_.BinauralEffectCreate(ctx_, &audio_, &bs, &binaurals_[slot]) != IPL_STATUS_SUCCESS
        || !binaurals_[slot])
    {
        error_ = "iplBinauralEffectCreate failed";
        return false;
    }

    // 原版行 472-486：2 个 DirectEffect（主 + 反射，这里建主）
    IPLDirectEffectSettings ds{};
    if (lib_.DirectEffectCreate(ctx_, &audio_, &ds, &directs_[slot]) != IPL_STATUS_SUCCESS
        || !directs_[slot])
    {
        error_ = "iplDirectEffectCreate failed";
        return false;
    }
    return true;
}

bool Session::load_builtin_hrtf(int slot)
{
    if (!ok_ || slot < 0 || slot >= kNumProfiles)
        return false;
    if (hrtfs_[slot])
        lib_.HRTFRelease(&hrtfs_[slot]);

    // 原版行 413：v75 = 1（volume=1.0）→ iplHRTFCreate(ctx, audio, &v75, &hrtf)
    // 内置 HRTF：type = DEFAULT，SOFA 指针空，volume = 1.0
    IPLHRTFSettings hs{};
    hs.type = IPL_HRTFTYPE_DEFAULT;
    hs.sofaData = nullptr;
    hs.sofaDataSize = 0;
    hs.volume = 1.0f;   // ⭐ D-022
    hs.normType = IPL_HRTFNORMTYPE_NONE;

    if (lib_.HRTFCreate(ctx_, &audio_, &hs, &hrtfs_[slot]) != IPL_STATUS_SUCCESS
        || !hrtfs_[slot])
    {
        error_ = "iplHRTFCreate (builtin) failed";
        return false;
    }

    IPLBinauralEffectSettings bs{};
    bs.hrtf = hrtfs_[slot];
    if (lib_.BinauralEffectCreate(ctx_, &audio_, &bs, &binaurals_[slot]) != IPL_STATUS_SUCCESS)
    {
        error_ = "iplBinauralEffectCreate failed";
        return false;
    }

    IPLDirectEffectSettings ds{};
    if (lib_.DirectEffectCreate(ctx_, &audio_, &ds, &directs_[slot]) != IPL_STATUS_SUCCESS)
    {
        error_ = "iplDirectEffectCreate failed";
        return false;
    }
    return true;
}

bool Session::create_reflection_binaural(int hrtfSlot)
{
    if (!ok_ || hrtfSlot < 0 || hrtfSlot >= kNumProfiles || !hrtfs_[hrtfSlot])
        return false;
    if (reflection_[hrtfSlot])
        lib_.BinauralEffectRelease(&reflection_[hrtfSlot]);

    // 每个 HRTF profile 一个独立反射 Binaural；切换 profile 只改指针，不再重建
    IPLBinauralEffectSettings bs{};
    bs.hrtf = hrtfs_[hrtfSlot];
    if (lib_.BinauralEffectCreate(ctx_, &audio_, &bs, &reflection_[hrtfSlot]) != IPL_STATUS_SUCCESS)
    {
        error_ = "reflection BinauralEffectCreate failed";
        return false;
    }
    reflectionSlot_ = hrtfSlot;
    return true;
}

void Session::air_absorption(float distance, float out[3])
{
    // ANCHOR 调用法（sub_180409310 行 387/394）：
    //   source = (0,0,0)，listener.y = -6·log1p(max(d-1,0))
    //   model = 全零（type = DEFAULT）
    const float fake = 6.0f * log1pf(fmaxf(distance - 1.0f, 0.0f));
    IPLVector3 source{ 0.0f, 0.0f, 0.0f };
    IPLVector3 listener{ 0.0f, -fake, 0.0f };
    IPLAirAbsorptionModel model{};   // type = IPL_AIRABSORPTIONTYPE_DEFAULT
    model.type = IPL_AIRABSORPTIONTYPE_DEFAULT;
    lib_.AirAbsorptionCalculate(ctx_, source, listener, &model, out);
}

} // namespace anchor::phonon
