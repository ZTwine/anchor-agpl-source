// M7 · 真实 phonon binaural 渲染器（替换 M6 的 makeWetFallback 假湿声）
//
// 依据（IDA 汇编级确认，直接用）：
//   · 所有 IPLAudioBuffer 都是 deinterleaved，frameSize 固定 128（phonon.h:1275）
//   · 原版内嵌 3 个 SOFA（size 3602890/36591729/8753320）→ IPL_HRTFTYPE_SOFA + 内存指针
//   · IPLDirectEffectParams 复用 spatial::build_direct_params（flags=3）
//   · IPLBinauralEffectParams: direction=单位向量, interpolation=1(BILINEAR),
//     spatialBlend=wet, hrtf=session.hrtf(profile), peakDelays=nullptr
//   · 立体声 4 步：Direct(2ch) → 主Binaural(dirL, rot(-θ)) → 反射Binaural(dirR, rot(+θ))
//                  → wetL=(reflL+mainL)*0.25, wetR=(reflR+mainR)*0.25
//   · θ = ((azimuthSmooth*40)+8)*π/180，绕 Y 轴旋转
//   · 单声道：Direct(1ch) → 主Binaural(无旋转, 1ch→2ch) → 各 ×0.5，无反射
//
// 设计：不依赖 JUCE，可独立单测。所有 buffer 用栈上 float[128] + float* 指针数组。
#pragma once

#include "phonon/Phonon.h"
#include "spatial/Spatial.h"

#include <memory>
#include <string>
#include <vector>

namespace anchor::phonon
{

class BinauralRenderer
{
public:
    BinauralRenderer();
    ~BinauralRenderer();

    BinauralRenderer(const BinauralRenderer&) = delete;
    BinauralRenderer& operator=(const BinauralRenderer&) = delete;

    // sofaDir 下找 cipic_124.sofa / sadie_d1.sofa / sadie_h12.sofa；
    // 任一 SOFA 加载失败则对该 slot 回退 load_builtin_hrtf。
    bool init(PhononLib& lib, int sampleRate, const std::string& sofaDir);

    // 切换 profile（0/1/2），并重建反射 Binaural。
    void setProfile(int p);

    // 立体声路径：一次处理恰好 frameSize()（128）个样本。
    void renderStereo(float* wetL, float* wetR,
                      const float* inL, const float* inR,
                      const spatial::DirectEffectParams& direct,
                      float srcX, float srcY, float srcZ,
                      float azimuthSmooth, float wetBlend);

    // 单声道路径：一次处理恰好 frameSize()（128）个样本。
    void renderMono(float* wetL, float* wetR, const float* in,
                    const spatial::DirectEffectParams& direct,
                    float srcX, float srcY, float srcZ, float wetBlend);

    bool ready() const { return ready_; }
    int  frameSize() const { return frameSize_; }
    int  profile() const { return profile_; }
    bool usingBuiltin() const { return usingBuiltin_; }
    const std::string& error() const { return error_; }

private:
    void   releaseDirects();
    bool   makeDirects(int sampleRate);
    void   makeDirectParams(IPLDirectEffectParams& out,
                            const spatial::DirectEffectParams& in) const;
    static void rotateY(float x, float y, float z, float theta,
                        float& ox, float& oy, float& oz);

    PhononLib* lib_ = nullptr;
    std::unique_ptr<Session> session_;
    int  profile_ = 0;
    int  frameSize_ = 128;
    bool ready_ = false;
    bool usingBuiltin_ = false;
    std::string error_;

    // SOFA 字节常驻，保证 HRTFCreate 后数据指针不悬空。
    std::vector<unsigned char> sofaData_[Session::kNumProfiles];

    // 独立 Direct effect：立体声(2ch) / 单声道(1ch) 各一个，numChannels 明确设置。
    IPLDirectEffect stereoDirect_ = nullptr;
    IPLDirectEffect monoDirect_ = nullptr;

    // 复用一个 BinauralEffectParams，每次只改 direction / hrtf / spatialBlend。
    IPLBinauralEffectParams bparams_{};
};

} // namespace anchor::phonon
