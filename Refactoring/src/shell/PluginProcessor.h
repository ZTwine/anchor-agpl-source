// M6 · JUCE VST3 插件壳（ANCHOR / CROSSAXIS，内部代号 WONDRIFT）
//
// 把 M0-M5 串成一个真正能编译的 VST3 插件。
//   - 45 个宿主参数（顺序 = shell/ParamIDs.cpp 的 kParamNames）
//   - APVTS 状态（根节点 "WONDRIFT"，copyXmlToBinary / getXmlFromBinary）
//   - processBlock：APVTS → HostParams/HostTiming → snapshot::build →
//                    motion::advance + eval_trajectory + apply_tail_transform →
//                    spatial::build_direct_params → engine::OutputProcessor::processOne
//
// TODO(phonon)：湿声目前用「延迟干声 + 距离衰减」替代，需真实 SOFA 文件后
//               用 M1 dlopen 桥接 phonon 的 binaural 渲染替换 makeWetFallback。
#pragma once

#include <juce_audio_processors/juce_audio_processors.h>

#include <atomic>
#include <memory>
#include <vector>

#include "engine/OutputChain.h"
#include "motion/advance.h"
#include "motion/trajectory.h"
#include "phonon/BinauralRenderer.h"
#include "phonon/Phonon.h"
#include "snapshot/Snapshot.h"
#include "spatial/Spatial.h"

class ANCHORProcessor : public juce::AudioProcessor
{
public:
    ANCHORProcessor();
    ~ANCHORProcessor() override;

    // ── AudioProcessor 元数据 ──
    const juce::String getName() const override { return "ANCHOR"; }
    // JUCE 9 没有 AudioProcessor::isFx；VST3 类别由 CMake VST3_CATEGORIES 设置
    bool isFx() const noexcept { return true; }
    bool acceptsMidi() const override { return false; }
    bool producesMidi() const override { return false; }
    bool isMidiEffect() const override { return false; }
    double getTailLengthSeconds() const override { return 0.0; }

    // ── 程序（无预设，单一 program）──
    int getNumPrograms() override { return 1; }
    int getCurrentProgram() override { return 0; }
    void setCurrentProgram (int) override {}
    const juce::String getProgramName (int) override { return {}; }
    void changeProgramName (int, const juce::String&) override {}

    // ── 状态 ──
    void getStateInformation (juce::MemoryBlock& destData) override;
    void setStateInformation (const void* data, int sizeInBytes) override;

    // ── 生命周期 / 音频 ──
    void prepareToPlay (double sampleRate, int samplesPerBlock) override;
    void releaseResources() override {}

    bool isBusesLayoutSupported (const BusesLayout& layouts) const override;

    using juce::AudioProcessor::processBlock;  // 保留 double 重载，避免 -Woverloaded-virtual
    void processBlock (juce::AudioBuffer<float>&, juce::MidiBuffer&) override;

    // ── 编辑器（M8：全中文 UI）──
    juce::AudioProcessorEditor* createEditor() override;
    bool hasEditor() const override { return true; }

    // UI 只读查询：HRTF 是否已载入（不影响 DSP 逻辑，仅反映 renderer_ 状态）
    bool isHrtfLoaded() const noexcept { return hrtfLoaded_.load (std::memory_order_relaxed); }

    // APVTS 公开，便于宿主/测试直接访问参数
    juce::AudioProcessorValueTreeState apvts;

    // 测试用只读访问：暴露 45 参数 → HostParams 的映射结果（不参与 DSP）
    anchor::snapshot::HostParams readHostParamsForTest() const { return readHostParams(); }

private:
    // 从 APVTS 读 45 参数 → HostParams（choice 读索引）
    anchor::snapshot::HostParams readHostParams() const;

    // 用宿主 AudioPlayHead 构造 HostTiming
    anchor::snapshot::HostTiming readHostTiming (int numSamples) const;

    // 无 phonon 时的湿声替代：延迟干声 + 距离衰减（返回立体声 wet）
    void makeWetFallback (float* wetL, float* wetR,
                          const float* inL, const float* inR,
                          int n, float distance, float panX, float panY);

    // ── DSP 持久状态（跨块）──
    anchor::snapshot::Snapshot   snap;
    anchor::engine::OutputProcessor output;
    anchor::motion::AdvanceState advanceState;
    double                    autogainSmooth = 1.0;
    double                    currentSampleRate = 44100.0;

    // 湿声延迟线（phonon 不可用时的 fallback，保留 M6 行为）
    std::vector<float>        wetDelayL, wetDelayR;
    size_t                    wetDelayPos = 0;

    // 湿声输出缓冲：prepareToPlay 预分配，processBlock 内不再堆分配（实时线程零分配）
    std::vector<float>        wetL_, wetR_;

    // M7：真实 phonon binaural 渲染（dlopen libphonon.so，不链接）
    std::unique_ptr<anchor::phonon::PhononLib>        phononLib_;
    std::unique_ptr<anchor::phonon::BinauralRenderer> renderer_;
    int                    lastProfile_ = -1;   // 检测 hrtfProfile 变化
    std::atomic<bool>      hrtfLoaded_ { false }; // UI 状态：renderer_ 是否就绪

    JUCE_DECLARE_NON_COPYABLE_WITH_LEAK_DETECTOR (ANCHORProcessor)
};

// createPluginFilter() 由 JUCE 的 juce_audio_processors.h 声明，实现见 .cpp
