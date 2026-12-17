// M1 · Steam Audio phonon 桥（dlopen 动态加载）
//
// 依据：
//   原版 sub_180402E60 —— LoadLibraryExW("phonon.dll") + 13×GetProcAddress
//   （IDA 行 158/259/282-370，函数指针存引擎 a1+6064..6160）
//   FINDINGS.md D-022 —— IPLHRTFSettings.volume 必须设 1.0（否则 HRTF 全静音）
//
// Linux 适配：LoadLibraryExW → dlopen，GetProcAddress → dlsym
//   库名 "phonon.dll" → "libphonon.so"（原版策略一致：运行时加载）
//
// 设计：
//   · 直接 include <phonon/phonon.h> 拿 struct/sizeof/offsetof（零漂移）
//   · 只把 13 个函数做成 dlsym 函数指针（不链接 -lphonon）
//   · RAII：PhononLib 持有 dlopen handle；对象析构按逆序 release
#pragma once

#include <phonon/phonon.h>

#include <string>
#include <vector>
#include <memory>

namespace anchor::phonon
{

// ── dlopen 加载器：13 个函数指针 ──
// 加载失败时 ok()=false，error() 给出原因。
class PhononLib
{
public:
    explicit PhononLib(const std::string& path);
    ~PhononLib();

    PhononLib(const PhononLib&) = delete;
    PhononLib& operator=(const PhononLib&) = delete;

    bool ok() const { return handle_ != nullptr; }
    const std::string& error() const { return error_; }
    const std::string& path() const { return path_; }

    // 13 个函数指针（签名与 phonon.h 逐字对应）
    IPLerror (*ContextCreate)(IPLContextSettings*, IPLContext*) = nullptr;
    void     (*ContextRelease)(IPLContext*) = nullptr;
    IPLerror (*HRTFCreate)(IPLContext, IPLAudioSettings*, IPLHRTFSettings*, IPLHRTF*) = nullptr;
    void     (*HRTFRelease)(IPLHRTF*) = nullptr;
    IPLerror (*BinauralEffectCreate)(IPLContext, IPLAudioSettings*, IPLBinauralEffectSettings*, IPLBinauralEffect*) = nullptr;
    void     (*BinauralEffectRelease)(IPLBinauralEffect*) = nullptr;
    void     (*BinauralEffectReset)(IPLBinauralEffect) = nullptr;
    IPLAudioEffectState (*BinauralEffectApply)(IPLBinauralEffect, IPLBinauralEffectParams*, IPLAudioBuffer*, IPLAudioBuffer*) = nullptr;
    IPLerror (*DirectEffectCreate)(IPLContext, IPLAudioSettings*, IPLDirectEffectSettings*, IPLDirectEffect*) = nullptr;
    void     (*DirectEffectRelease)(IPLDirectEffect*) = nullptr;
    void     (*DirectEffectReset)(IPLDirectEffect) = nullptr;
    IPLAudioEffectState (*DirectEffectApply)(IPLDirectEffect, IPLDirectEffectParams*, IPLAudioBuffer*, IPLAudioBuffer*) = nullptr;
    void     (*AirAbsorptionCalculate)(IPLContext, IPLVector3, IPLVector3, IPLAirAbsorptionModel*, IPLfloat32*) = nullptr;

private:
    void* handle_ = nullptr;
    std::string path_;
    std::string error_;
    bool load_all();  // 全部 13 个符号必须存在，否则 ok()=false
};

// ── 高层会话：Context + HRTF 池 + Binaural/Direct 效果（RAII）──
// 对应原版：a1+43912（context）、a1+43976/44000/44024（3×HRTF/Binaural/Direct）、
//          a1+6344（反射 Binaural，只有 1 槽）
class Session
{
public:
    explicit Session(PhononLib& lib, int sampleRate, int frameSize);
    ~Session();

    Session(const Session&) = delete;
    Session& operator=(const Session&) = delete;

    bool ok() const { return ok_; }
    const std::string& error() const { return error_; }

    // 从 SOFA 字节加载一个 HRTF profile（volume 强制 1.0 —— D-022）
    bool load_hrtf(int slot, const unsigned char* sofaData, int sofaBytes);

    // 用内置 HRTF（原版 a5>=0 路径；volume=1.0）
    bool load_builtin_hrtf(int slot);

    // 空气吸收（闭式解的另一条路径；这里走真实 phonon）
    void air_absorption(float distance, float out[3]);

    // 原始句柄（供 M4 spatial 直接调 apply/create）
    IPLContext context() const { return ctx_; }
    IPLHRTF hrtf(int slot) const { return hrtfs_[slot]; }
    IPLBinauralEffect binaural(int slot) const { return binaurals_[slot]; }
    IPLDirectEffect direct(int slot) const { return directs_[slot]; }

    // 反射用 Binaural（原版 1 槽；重写版按 profile 各建 1 个，切换 profile 时不再重建）
    IPLBinauralEffect reflectionBinaural() const { return reflection_[reflectionSlot_]; }
    IPLBinauralEffect reflectionBinauralFor(int hrtfSlot) const
    {
        return (hrtfSlot >= 0 && hrtfSlot < kNumProfiles) ? reflection_[hrtfSlot] : nullptr;
    }
    bool create_reflection_binaural(int hrtfSlot);

    static constexpr int kNumProfiles = 3;

private:
    PhononLib& lib_;
    IPLAudioSettings audio_{};
    IPLContext ctx_ = nullptr;
    IPLHRTF hrtfs_[kNumProfiles] = { nullptr, nullptr, nullptr };
    IPLBinauralEffect binaurals_[kNumProfiles] = { nullptr, nullptr, nullptr };
    IPLDirectEffect directs_[kNumProfiles] = { nullptr, nullptr, nullptr };
    IPLBinauralEffect reflection_[kNumProfiles] = { nullptr, nullptr, nullptr };
    int reflectionSlot_ = 0;
    bool ok_ = false;
    std::string error_;
};

} // namespace anchor::phonon
