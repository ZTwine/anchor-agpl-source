// M6 · JUCE VST3 插件壳实现

#include "shell/PluginProcessor.h"
#include "shell/PluginEditor.h"
#include "shell/ParamIDs.h"

#include <algorithm>
#include <cmath>
#include <cstring>

#include <dlfcn.h>
#include <filesystem>

namespace fs = std::filesystem;

// M7：设为 0 可完全关闭 phonon 集成（仅用 makeWetFallback），用于隔离 JUCE/phonon.h 冲突
#ifndef ANCHOR_ENABLE_PHONON
#define ANCHOR_ENABLE_PHONON 1
#endif

namespace
{
    // 用 dladdr 定位本 .so 所在目录（对应原版 GetModuleFileName）
    std::string moduleDir()
    {
        Dl_info info{};
        if (dladdr ((void*) &moduleDir, &info) && info.dli_fname)
        {
            std::error_code ec;
            fs::path p = fs::path (info.dli_fname).parent_path();
            if (!p.empty())
                return fs::weakly_canonical (p, ec).string();
        }
        return {};
    }

    // 从 start 向上最多 8 级找 rel，返回第一个存在的路径
    bool findUpwards (const std::string& start, const fs::path& rel, std::string& out)
    {
        if (start.empty()) return false;
        fs::path dir (start);
        // 插件 .so 位于 VST3 bundle 深层，最多向上 16 级才能到 ANCHOR.vst3 根
        for (int i = 0; i < 16 && !dir.empty(); ++i)
        {
            fs::path cand = dir / rel;
            std::error_code ec;
            if (fs::exists (cand, ec))
            {
                out = cand.lexically_normal().string();
                return true;
            }
            dir = dir.parent_path();
        }
        return false;
    }

    // ── 枚举选项（PARAMETERS.md §1 / .linux-excluded/src/Parameters.h）──
    const juce::StringArray kMotionChoices{ "Static", "Linear", "Orbit", "Flyby", "Oscillation" };
    const juce::StringArray kSourceModeChoices{ "Source", "Stereo Preserve" };
    const juce::StringArray kOrbitCenterChoices{ "Listener", "Custom" };
    const juce::StringArray kControlSourceChoices{ "Manual", "Internal Motion", "Host Automation" };
    const juce::StringArray kMotionModelChoices{ "Legacy", "Spatial Precision" };
    const juce::StringArray kMotionShapeChoices{ "Legacy", "Spiral", "Helix", "Sweep", "Figure Eight" };
    const juce::StringArray kMotionPlaybackChoices{ "Legacy", "Once", "Loop", "Ping Pong" };
    const juce::StringArray kMotionEasingChoices{ "Linear", "Ease In", "Ease Out", "Ease In Out" };
    const juce::StringArray kHrtfProfileChoices{ "CIPIC 124", "SADIE D1", "SADIE H12" };
    const juce::StringArray kMotionSyncChoices{ "Free", "1/4", "1/2", "1 bar", "2 bars", "4 bars" };

    juce::NormalisableRange<float> makeRange (float start, float end,
                                               float interval, float skew)
    {
        juce::NormalisableRange<float> r (start, end, interval);
        r.skew = skew;
        return r;
    }

    std::unique_ptr<juce::AudioParameterFloat> makeFloat (
        const char* id, const char* name,
        float start, float end, float interval, float def, float skew)
    {
        return std::make_unique<juce::AudioParameterFloat> (
            juce::ParameterID { id, 1 }, name,
            makeRange (start, end, interval, skew), def);
    }

    std::unique_ptr<juce::AudioParameterBool> makeBool (
        const char* id, const char* name, bool def)
    {
        return std::make_unique<juce::AudioParameterBool> (
            juce::ParameterID { id, 1 }, name, def);
    }

    std::unique_ptr<juce::AudioParameterChoice> makeChoice (
        const char* id, const char* name, const juce::StringArray& choices, int def)
    {
        return std::make_unique<juce::AudioParameterChoice> (
            juce::ParameterID { id, 1 }, name, choices, def);
    }

    // ── 45 参数布局：顺序严格等于 shell::kParamNames ──
    juce::AudioProcessorValueTreeState::ParameterLayout createParameterLayout()
    {
        using namespace anchor::shell;
        juce::AudioProcessorValueTreeState::ParameterLayout layout;

        // ParamIDs.h 里的顺序即唯一权威；这里逐槽填好类型/范围/默认值。
        // 显示名与 .linux-excluded/src/Parameters.cpp 一致。
        layout.add (
            makeFloat (kParamNames[0],  "Mix",                          0.0f, 1.0f,   0.001f, 1.0f,  1.0f),    // wet
            makeBool  (kParamNames[1],  "Bypass",                       false),                                 // bypass
            makeFloat (kParamNames[2],  "Output",                      -24.0f, 12.0f, 0.1f,   0.0f,  1.0f),    // output
            makeFloat (kParamNames[3],  "Azimuth",                     -180.0f, 180.0f, 1e-4f, 0.0f, 1.0f),    // azimuth
            makeFloat (kParamNames[4],  "Elevation",                   -90.0f, 90.0f,  1e-4f, 0.0f,  1.0f),    // elevation
            makeFloat (kParamNames[5],  "Distance (m)",                 0.0f, 86.61f, 1e-6f, 1.0f,  0.35f),   // sourceDistance
            makeChoice(kParamNames[6],  "Motion",                       kMotionChoices, 0),                     // motion
            makeFloat (kParamNames[7],  "Motion Seconds",               0.125f, 120.0f, 0.001f, 8.0f,  0.35f),  // duration
            makeBool  (kParamNames[8],  "Motion Loop",                  false),                                 // motionLoop
            makeFloat (kParamNames[9],  "Orbit Radius",                 0.35f, 50.0f,  0.01f,  3.0f,  0.4f),    // radius
            makeFloat (kParamNames[10], "Orbit Height",                 -30.0f, 30.0f, 0.01f,  0.0f,  1.0f),    // motionHeight
            makeFloat (kParamNames[11], "Motion Heading",                -180.0f, 180.0f, 0.1f, 0.0f, 1.0f),    // heading
            makeBool  (kParamNames[12], "Reverse Motion",               false),                                 // reverse
            makeFloat (kParamNames[13], "Flyby Miss Distance",           0.35f, 10.0f,  0.01f,  1.0f,  1.0f),    // closest
            // [14..19] startX/Y/Z + endX/Y/Z（-50..50, 1e-4, skew 1）
            //   默认：startZ=-20, endZ=+20, Y=0.3, X=0
            makeFloat (kParamNames[14], "Start X", -50.0f, 50.0f, 1e-4f,  0.0f, 1.0f),
            makeFloat (kParamNames[15], "Start Y", -50.0f, 50.0f, 1e-4f,  0.3f, 1.0f),
            makeFloat (kParamNames[16], "Start Z", -50.0f, 50.0f, 1e-4f,-20.0f, 1.0f),
            makeFloat (kParamNames[17], "End X",   -50.0f, 50.0f, 1e-4f,  0.0f, 1.0f),
            makeFloat (kParamNames[18], "End Y",   -50.0f, 50.0f, 1e-4f,  0.3f, 1.0f),
            makeFloat (kParamNames[19], "End Z",   -50.0f, 50.0f, 1e-4f, 20.0f, 1.0f),
            makeChoice(kParamNames[20], "Input Rendering",              kSourceModeChoices, 1),                 // sourceMode
            makeBool  (kParamNames[21], "Custom Path",                  false),                                 // pathMode
            makeBool  (kParamNames[22], "Smooth Path",                  false),                                 // pathSmooth
            makeChoice(kParamNames[23], "Orbit Center",                 kOrbitCenterChoices, 0),                // orbitCenter
            makeFloat (kParamNames[24], "Orbit Start",                  -180.0f, 180.0f, 0.1f,  0.0f, 1.0f),    // orbitStart
            makeFloat (kParamNames[25], "Orbit Plane",                  -90.0f, 90.0f,  0.1f,  0.0f, 1.0f),     // orbitTilt
            makeBool  (kParamNames[26], "Mono Monitor (affects output)", false),                                // monoMonitor
            makeChoice(kParamNames[27], "Position Control",             kControlSourceChoices, 0),              // controlSource
            makeBool  (kParamNames[28], "Pause Internal Motion",        false),                                 // motionPaused
            makeBool  (kParamNames[29], "Auto Gain",                    true),                                  // autoGain
            makeBool  (kParamNames[30], "Internal Motion Enabled",      true),                                  // motionEnabled
            makeChoice(kParamNames[31], "Motion Model Compatibility",   kMotionModelChoices, 1),                // motionModel
            makeChoice(kParamNames[32], "Extended Motion",              kMotionShapeChoices, 0),                // motionShape
            makeChoice(kParamNames[33], "Motion Playback",              kMotionPlaybackChoices, 1),             // motionPlayback
            makeChoice(kParamNames[34], "Motion Easing",                kMotionEasingChoices, 0),               // motionEasing
            // [35..37] centerX/Y/Z（默认全 0）
            makeFloat (kParamNames[35], "Center X", -50.0f, 50.0f, 1e-4f, 0.0f, 1.0f),
            makeFloat (kParamNames[36], "Center Y", -50.0f, 50.0f, 1e-4f, 0.0f, 1.0f),
            makeFloat (kParamNames[37], "Center Z", -50.0f, 50.0f, 1e-4f, 0.0f, 1.0f),
            makeFloat (kParamNames[38], "End Radius",        0.35f, 50.0f,  0.01f,  1.0f,  0.4f),              // radiusEnd
            makeFloat (kParamNames[39], "End Height",       -50.0f, 50.0f,  0.01f,  5.0f,  1.0f),              // heightEnd
            makeFloat (kParamNames[40], "Motion Turns",       0.125f, 8.0f, 0.001f,  1.0f,  1.0f),              // turns
            makeFloat (kParamNames[41], "Sweep End Angle",  -180.0f, 180.0f, 0.1f,  90.0f,  1.0f),              // sweepEnd
            makeFloat (kParamNames[42], "Figure Eight Width",0.35f, 50.0f,  0.01f,  2.0f,  0.4f),              // figureWidth
            makeChoice(kParamNames[43], "HRTF Profile",                  kHrtfProfileChoices, 0),                // hrtfProfile
            makeChoice(kParamNames[44], "Motion Sync",                   kMotionSyncChoices, 0)                  // motionSync
        );

        return layout;
    }

    // 按 id 取真实工程值（float 原始值 / bool 0|1 / choice 索引），供 HostParams 用。
    // ⚠️ 不能用 AudioProcessorParameter::getValue()：JUCE 该函数返回 0..1 归一化值，
    //    会把角度、距离、dB、choice 索引全部压成 0..1。APVTS 的 raw 值才是反归一化真实值。
    float param (const juce::AudioProcessorValueTreeState& a, const char* id)
    {
        if (auto* v = a.getRawParameterValue (id))
            return v->load (std::memory_order_relaxed);
        return 0.0f;
    }
}

//==============================================================================
ANCHORProcessor::ANCHORProcessor()
    : apvts (*this, nullptr, "WONDRIFT", createParameterLayout())
{
    anchor::snapshot::init_snapshot (snap);
}

ANCHORProcessor::~ANCHORProcessor() = default;

void ANCHORProcessor::getStateInformation (juce::MemoryBlock& destData)
{
    // 根节点 identifier "WONDRIFT"；copyXmlToBinary 产出 magic 0x21324356 头部
    if (auto xml = apvts.copyState().createXml())
        juce::AudioProcessor::copyXmlToBinary (*xml, destData);
}

void ANCHORProcessor::setStateInformation (const void* data, int sizeInBytes)
{
    if (auto xml = juce::AudioProcessor::getXmlFromBinary (data, sizeInBytes))
    {
        auto loaded = juce::ValueTree::fromXml (*xml);
        if (loaded.isValid() && loaded.getType().toString() == "WONDRIFT")
        {
            // replaceState 会把每个 PARAM 的值同步回对应 AudioProcessorParameter，
            // 并保留 WONDRIFT 根节点下除 PARAM 之外的其它 key（若宿主写入了的话）。
            apvts.replaceState (loaded);
        }
    }
}

bool ANCHORProcessor::isBusesLayoutSupported (const BusesLayout& layouts) const
{
    // 仅立体声 in → 立体声 out
    return layouts.getMainInputChannelSet()  == juce::AudioChannelSet::stereo()
        && layouts.getMainOutputChannelSet() == juce::AudioChannelSet::stereo();
}

void ANCHORProcessor::prepareToPlay (double sampleRate, int samplesPerBlock)
{
    currentSampleRate = sampleRate > 0.0 ? sampleRate : 44100.0;
    output.prepare (currentSampleRate);
    autogainSmooth = 1.0;

    // 湿声延迟线最长 50 ms（phonon 不可用时的 fallback）
    const int maxDelay = std::max (1, (int) std::ceil (currentSampleRate * 0.05));
    wetDelayL.assign ((size_t) maxDelay, 0.0f);
    wetDelayR.assign ((size_t) maxDelay, 0.0f);
    wetDelayPos = 0;
    // 湿声输出缓冲预分配（避免 processBlock 每块构造 AudioBuffer 堆分配）
    // 预留到 4096，宿主临时给更大块时也不会在音频线程重新分配
    const int wetCapacity = std::max (samplesPerBlock, 4096);
    wetL_.assign ((size_t) wetCapacity, 0.0f);
    wetR_.assign ((size_t) wetCapacity, 0.0f);
    juce::ignoreUnused (samplesPerBlock);
    lastProfile_ = -1;

#if ANCHOR_ENABLE_PHONON
    renderer_.reset();
    phononLib_.reset();
    try
    {
        std::error_code fsEc;   // filesystem 查询用（避免临时对象绑引用）
        // 1) 定位 libphonon.so
        //    部署包：与 ANCHOR.so 同目录的 libphonon.so（自包含）
        //    开发期：向上找 build-phonon/src/core/libphonon.so
        const std::string mod = moduleDir();
        std::string libPath;
        const fs::path sameDirLib = fs::path (mod) / "libphonon.so";
        if (fs::exists (sameDirLib, fsEc))
            libPath = sameDirLib.string();
        else if (!findUpwards (mod, fs::path ("build-phonon/src/core/libphonon.so"), libPath))
        {
            // 开发期 fallback（绝对路径，相对工作目录 ANCHOR.vst3）
            if (fs::exists ("build-phonon/src/core/libphonon.so"))
                libPath = fs::absolute ("build-phonon/src/core/libphonon.so").string();
        }

        if (!libPath.empty())
        {
            phononLib_ = std::make_unique<anchor::phonon::PhononLib> (libPath);
            if (!phononLib_->ok())
                phononLib_.reset();
        }

        // 2) SOFA 目录（按优先级）：
        //    部署包同目录 hrtf/ 或 hrtfs/ → 向上找 → 开发期绝对路径
        std::string sofaDir;
        const fs::path sofaRel ("steam-audio-4.8.1/core/data/hrtf");
        const fs::path sameDirHrtf  = fs::path (mod) / "hrtf";
        const fs::path sameDirHrtfs = fs::path (mod) / "hrtfs";
        if (fs::exists (sameDirHrtf, fsEc))
            sofaDir = sameDirHrtf.string();
        else if (fs::exists (sameDirHrtfs, fsEc))
            sofaDir = sameDirHrtfs.string();
        else if (!findUpwards (mod, fs::path ("hrtfs"), sofaDir)
                 && !findUpwards (mod, sofaRel, sofaDir))
        {
            if (fs::exists ("steam-audio-4.8.1/core/data/hrtf"))
                sofaDir = fs::absolute ("steam-audio-4.8.1/core/data/hrtf").string();
        }

        // 3) 初始化渲染器（SOFA 加载失败内部会回退 builtin HRTF，仍可出声）
        if (phononLib_)
        {
            renderer_ = std::make_unique<anchor::phonon::BinauralRenderer>();
            if (!renderer_->init (*phononLib_, (int) currentSampleRate, sofaDir))
                renderer_.reset();
        }
    }
    catch (...)   // filesystem 异常不容许炸掉音频线程
    {
        renderer_.reset();
        phononLib_.reset();
    }
#endif
    // UI 状态：仅反映 renderer_ 是否就绪（不改动 DSP 接线）
    hrtfLoaded_.store (renderer_ && renderer_->ready(), std::memory_order_relaxed);
}

//==============================================================================
// 编辑器（M8）
juce::AudioProcessorEditor* ANCHORProcessor::createEditor()
{
    return new ANCHOREditor (*this);
}

anchor::snapshot::HostParams ANCHORProcessor::readHostParams() const
{
    using namespace anchor::shell;
    anchor::snapshot::HostParams p;

    p.wet             = param (apvts, kParamNames[0]);
    p.bypass          = param (apvts, kParamNames[1]);
    p.output          = param (apvts, kParamNames[2]);
    p.azimuth         = param (apvts, kParamNames[3]);
    p.elevation       = param (apvts, kParamNames[4]);
    p.sourceDistance  = param (apvts, kParamNames[5]);
    p.motion          = param (apvts, kParamNames[6]);   // choice 索引
    p.duration        = param (apvts, kParamNames[7]);
    p.motionLoop      = param (apvts, kParamNames[8]);
    p.radius          = param (apvts, kParamNames[9]);
    p.motionHeight    = param (apvts, kParamNames[10]);
    p.heading         = param (apvts, kParamNames[11]);
    p.reverse         = param (apvts, kParamNames[12]);
    p.closest         = param (apvts, kParamNames[13]);

    p.startX          = param (apvts, kParamNames[14]);
    p.startY          = param (apvts, kParamNames[15]);
    p.startZ          = param (apvts, kParamNames[16]);
    p.endX            = param (apvts, kParamNames[17]);
    p.endY            = param (apvts, kParamNames[18]);
    p.endZ            = param (apvts, kParamNames[19]);

    p.sourceMode      = param (apvts, kParamNames[20]);   // choice 索引 → stereoAvailable
    p.pathMode        = param (apvts, kParamNames[21]);
    p.pathSmooth      = param (apvts, kParamNames[22]);
    p.orbitCenter     = param (apvts, kParamNames[23]);
    p.orbitStart      = param (apvts, kParamNames[24]);
    p.orbitTilt       = param (apvts, kParamNames[25]);
    p.monoMonitor     = param (apvts, kParamNames[26]);
    p.controlSource   = param (apvts, kParamNames[27]);
    p.motionPaused    = param (apvts, kParamNames[28]);
    p.autoGain        = param (apvts, kParamNames[29]);
    p.motionEnabled   = param (apvts, kParamNames[30]);
    p.motionModel     = param (apvts, kParamNames[31]);
    p.motionShape     = param (apvts, kParamNames[32]);
    p.motionPlayback  = param (apvts, kParamNames[33]);
    p.motionEasing    = param (apvts, kParamNames[34]);

    p.centerX         = param (apvts, kParamNames[35]);
    p.centerY         = param (apvts, kParamNames[36]);
    p.centerZ         = param (apvts, kParamNames[37]);
    p.radiusEnd       = param (apvts, kParamNames[38]);
    p.heightEnd       = param (apvts, kParamNames[39]);
    p.turns           = param (apvts, kParamNames[40]);
    p.sweepEnd        = param (apvts, kParamNames[41]);
    p.figureWidth     = param (apvts, kParamNames[42]);
    p.hrtfProfile     = param (apvts, kParamNames[43]);
    p.motionSync      = param (apvts, kParamNames[44]);

    // sourceMode: 0=Source(单声道)/1=Stereo Preserve(立体声)
    p.stereoAvailable = p.sourceMode > 0.5f ? 1.0f : 0.0f;

    return p;
}

anchor::snapshot::HostTiming ANCHORProcessor::readHostTiming (int numSamples) const
{
    anchor::snapshot::HostTiming t;
    t.numSamples = numSamples;
    t.sampleCount = numSamples;

    if (auto* ph = getPlayHead())
    {
        if (auto pos = ph->getPosition())
        {
            t.playing = pos->getIsPlaying();
            if (auto bpm = pos->getBpm())        t.bpm = *bpm;
            if (auto ppq = pos->getPpqPosition()) t.ppqPos = *ppq;
        }
    }
    return t;
}

void ANCHORProcessor::makeWetFallback (float* wetL, float* wetR,
                                        const float* inL, const float* inR,
                                        int n, float distance, float panX, float panY)
{
    // TODO(phonon)：此处替代真正的 M1 dlopen + binaural 渲染。
    // 用短延迟的干声 + 距离衰减 + 简单声像近似湿声，保证链路可运行。
    const size_t delay = wetDelayL.empty() ? 0 : wetDelayL.size();
    if (delay == 0)
    {
        for (int i = 0; i < n; ++i) { wetL[i] = inL[i]; wetR[i] = inR[i]; }
        return;
    }

    const size_t tap = delay / 4;
    const float d = std::fmax (0.35f, std::fmin (86.61f, distance));
    const float atten = 1.0f / (1.0f + d * 0.06f);

    // 声像：panX ∈ [-1,1]，-1 全左 / +1 全右；panY 微调高频亮度（这里忽略）
    float pan = std::fmax (-1.0f, std::fmin (1.0f, panX));
    const float gl = std::sqrt (0.5f * (1.0f - pan));
    const float gr = std::sqrt (0.5f * (1.0f + pan));
    juce::ignoreUnused (panY);

    for (int i = 0; i < n; ++i)
    {
        const size_t idx = (wetDelayPos + tap) % delay;  // tap 已为 size_t
        const float dl = wetDelayL[idx];
        const float dr = wetDelayR[idx];
        wetDelayL[wetDelayPos] = inL[i];
        wetDelayR[wetDelayPos] = inR[i];
        wetDelayPos = (wetDelayPos + 1) % delay;

        const float mono = (dl + dr) * 0.5f;
        wetL[i] = (dl * gl + mono * (1.0f - gl)) * atten;
        wetR[i] = (dr * gr + mono * (1.0f - gr)) * atten;
    }
}

void ANCHORProcessor::processBlock (juce::AudioBuffer<float>& buffer, juce::MidiBuffer&)
{
    juce::ScopedNoDenormals noDenormals;

    const int n = buffer.getNumSamples();
    if (n <= 0)
        return;

    const double sr = currentSampleRate;
    auto* inL = buffer.getReadPointer (0);
    auto* inR = buffer.getNumChannels() > 1 ? buffer.getReadPointer (1) : inL;

    // ── 1. APVTS → HostParams / HostTiming ──
    const auto p = readHostParams();
    const auto timing = readHostTiming (n);
    anchor::snapshot::build (snap, p, &timing);

    // ── 2. motion：advance → eval_trajectory → apply_tail_transform ──
    int motionType = (int) p.motion;
    // pathMode / motionShape 覆盖基础 motion（deriveMotionType 优先级链）
    if (p.pathMode > 0.5f)                    motionType = 5;
    else if (p.motionShape > 0.5f)            motionType = 5 + (int) p.motionShape;
    if (p.bypass > 0.5f || p.motionEnabled < 0.5f) motionType = 0;

    anchor::motion::MotionStateView ms;
    ms.type          = (float) motionType;
    ms.division      = (int) p.motionSync;
    ms.motionLoop    = p.motionLoop > 0.5f;
    ms.duration      = p.duration;
    ms.phaseInit     = 0.0f;
    ms.initPhaseOff  = 0.0f;
    ms.turns         = p.turns;
    ms.shapeId       = (float) motionType;
    ms.spatialModel  = p.motionModel > 0.5f;
    ms.syncEnabled   = p.motionSync > 0.0f;
    ms.reverse       = p.reverse > 0.5f;
    ms.easingType    = p.motionEasing;
    ms.startRef      = 0.0f;

    anchor::motion::HostTimingView hv;
    hv.playing     = timing.playing;
    hv.changed     = timing.playing;
    hv.recording   = false;
    hv.hasClock    = timing.playing;
    hv.tempo       = timing.bpm;
    hv.ppqPos      = timing.ppqPos;
    hv.hostPosSec  = 0.0;
    hv.timeSigNum  = 4;
    hv.timeSigDen  = 4;

    // 有信号检测（干声 RMS）
    float peak = 0.0f;
    for (int i = 0; i < n; ++i)
        peak = std::fmax (peak, std::fmax (std::fabs (inL[i]), std::fabs (inR[i])));
    const bool hasSignal = peak > 1e-6f;

    const double blockSeconds = (double) n / sr;
    const double phase = anchor::motion::advance (advanceState, ms, hv, blockSeconds, hasSignal);

    anchor::motion::TrajState ts;
    ts.type          = motionType;
    ts.motionPlayback = (int) p.motionPlayback;
    ts.motionLoop    = p.motionLoop > 0.5f;
    ts.reverse       = p.reverse > 0.5f;
    ts.scale         = 1.0f;
    ts.radius        = p.radius;
    ts.height        = p.motionHeight;
    ts.heading       = p.heading;
    ts.closest       = p.closest;
    ts.startX = p.startX; ts.startY = p.startY; ts.startZ = p.startZ;
    ts.endX   = p.endX;   ts.endY   = p.endY;   ts.endZ   = p.endZ;
    ts.orbitStart = p.orbitStart;
    ts.orbitTilt  = p.orbitTilt;
    ts.radiusEnd  = p.radiusEnd;
    ts.heightEnd  = p.heightEnd;
    ts.turns      = p.turns;
    ts.sweepEnd   = p.sweepEnd;
    ts.figureWidth = p.figureWidth;
    ts.initPhaseOff = 0.0f;
    ts.easingType  = (int) p.motionEasing;

    float local[3]{ 0, 0, 0 };
    anchor::motion::eval_trajectory (local, ts, phase);
    float world[3]{ 0, 0, 0 };
    anchor::motion::apply_tail_transform (world, local, ts);

    // 源位置：Static 时退化为球坐标静态位置；运动时用轨迹结果
    float srcX = world[0], srcY = world[1], srcZ = world[2];
    if (motionType == 0)
        anchor::snapshot::get_source_pos (p, srcX, srcY, srcZ);
    const float distance = std::sqrt (srcX * srcX + srcY * srcY + srcZ * srcZ);

    // ── 3. spatial：build_direct_params ──
    anchor::spatial::DirectEffectParams direct;
    anchor::spatial::build_direct_params (direct, distance);

    // ── 4. 湿声（真实 phonon binaural，fallback 为 makeWetFallback）+ autoGain 平滑 ──
    // 使用 prepareToPlay 预分配的成员缓冲（实时线程零堆分配）
    if ((int) wetL_.size() < n)
    {
        // 宿主给了比 prepareToPlay 声明更大的块：罕见兜底，扩容一次后不再分配
        wetL_.resize ((size_t) n);
        wetR_.resize ((size_t) n);
    }
    auto* wetL = wetL_.data();
    auto* wetR = wetR_.data();

#if ANCHOR_ENABLE_PHONON
    // hrtfProfile 变化 → setProfile（重建反射 Binaural）
    const int profile = (int) p.hrtfProfile;
    if (renderer_ && profile != lastProfile_)
    {
        renderer_->setProfile (profile);
        lastProfile_ = profile;
    }

    // 源方向已归一化（distance 已知，srcX/Y/Z 为世界坐标）
    const float invDist = 1.0f / std::fmax (distance, 1e-8f);
    const float dirX = srcX * invDist, dirY = srcY * invDist, dirZ = srcZ * invDist;

    // azimuthSmooth：M6 无平滑状态，用方位角近似（原版 v61 常为 0，θ≈8°）
    const float azimuthSmooth = 0.0f;   // 用 0 复刻原版常见 θ≈8° 路径

    const bool stereoPath = p.stereoAvailable > 0.5f;
    bool usedPhonon = false;
    if (renderer_ && renderer_->ready())
    {
        const int frame = renderer_->frameSize();
        // phonon frameSize 固定 128；宿主 block 可能非 128 → 逐 128 块处理，尾块补零
        for (int off = 0; off < n; off += frame)
        {
            const int count = std::min (frame, n - off);
            float tmpL[128], tmpR[128];   // render* 写满 frame 个样本，无需预清零
            if (count == frame)
            {
                if (stereoPath)
                    renderer_->renderStereo (tmpL, tmpR, inL + off, inR + off,
                                             direct, dirX, dirY, dirZ, azimuthSmooth, p.wet);
                else
                    renderer_->renderMono (tmpL, tmpR, inL + off,
                                           direct, dirX, dirY, dirZ, p.wet);
            }
            else
            {
                // 尾块：把有效样本拷到栈前 count 个，其余为 0
                float inLTail[128] = {}, inRTail[128] = {};
                std::memcpy (inLTail, inL + off, sizeof(float) * static_cast<size_t>(count));
                std::memcpy (inRTail, inR + off, sizeof(float) * static_cast<size_t>(count));
                if (stereoPath)
                    renderer_->renderStereo (tmpL, tmpR, inLTail, inRTail,
                                             direct, dirX, dirY, dirZ, azimuthSmooth, p.wet);
                else
                    renderer_->renderMono (tmpL, tmpR, inLTail,
                                           direct, dirX, dirY, dirZ, p.wet);
            }
            std::memcpy (wetL + off, tmpL, sizeof(float) * static_cast<size_t>(count));
            std::memcpy (wetR + off, tmpR, sizeof(float) * static_cast<size_t>(count));
        }
        usedPhonon = true;
    }

    if (!usedPhonon)
    {
#endif
    // 声像：把世界 X 映射到 [-1,1]（半径 50 归一化）—— fallback 用
    const float panX = std::fmax (-1.0f, std::fmin (1.0f, srcX / 50.0f));
    const float panY = srcY / 50.0f;
    makeWetFallback (wetL, wetR, inL, inR, n, distance, panX, panY);
#if ANCHOR_ENABLE_PHONON
    }
#endif

    // 响度补偿（autoGain）750ms 一阶平滑
    const float target = p.autoGain > 0.5f
                       ? anchor::spatial::loudness_comp (distance) : 1.0f;
    const float coef = (float) (1.0 - std::exp (-1.0 / (sr * 0.75)));
    anchor::spatial::apply_autogain_smooth (autogainSmooth, target, coef,
                                            wetL, wetR, n, hasSignal);

    // ── 5. engine::OutputProcessor 逐样本写宿主输出 ──
    anchor::engine::SnapshotGates g;
    g.bypass        = p.bypass > 0.5f;
    g.monoMonitor   = p.monoMonitor > 0.5f;
    g.duckGate2     = false;
    g.duckGate3     = false;
    g.duckMain      = false;
    g.motionEnabled = p.motionEnabled > 0.5f;
    g.hasHrtf       = true;               // 替代湿声始终可用
    g.wet           = p.wet;
    g.outputGainDb  = p.output;

    auto* outL = buffer.getWritePointer (0);
    auto* outR = buffer.getNumChannels() > 1 ? buffer.getWritePointer (1) : outL;
    for (int i = 0; i < n; ++i)
        output.processOne (outL[i], outR[i],
                           inL[i], inR[i], wetL[i], wetR[i], g);
}

//==============================================================================
juce::AudioProcessor* JUCE_CALLTYPE createPluginFilter()
{
    return new ANCHORProcessor();
}
