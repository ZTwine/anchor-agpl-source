// M9 · 处理器参数映射与音频冒烟测试
//
// 验证：
//   1. readHostParams 读到的是真实工程值（不是 0..1 归一化值）
//   2. float / bool / choice 三类参数映射正确（choice 为索引）
//   3. prepareToPlay + processBlock 空缓冲 / 冲激 / 超长块 不崩、无 NaN
#include "shell/PluginProcessor.h"
#include "shell/ParamIDs.h"

#include <cmath>
#include <cstdio>

static int g_pass = 0, g_fail = 0;
#define GROUP(n) do { std::printf("\n【%s】\n", n); } while (0)
#define CHECK(c) do { if (c) ++g_pass; else { ++g_fail; \
    std::printf("  FAIL line %d: %s\n", __LINE__, #c); } } while (0)
#define CHECK_F(a, e, t) do { double _a = (a), _e = (e); \
    if (std::fabs (_a - _e) <= (t)) ++g_pass; else { ++g_fail; \
        std::printf("  FAIL line %d: %s = %.8g, expect %.8g\n", __LINE__, #a, _a, _e); } } while (0)

static void setReal (juce::AudioProcessorValueTreeState& apvts, const char* id, float realValue)
{
    auto* p = apvts.getParameter (id);
    if (p != nullptr)
        p->setValueNotifyingHost (p->convertTo0to1 (realValue));
}

int main()
{
    std::printf("=== M9 处理器参数映射与音频冒烟测试 ===\n");

    ANCHORProcessor proc;

    GROUP("1 · 默认参数是真实工程值（非归一化）");
    {
        const auto p = proc.readHostParamsForTest();
        CHECK_F (p.wet,            1.0f,  1e-6);
        CHECK_F (p.bypass,         0.0f,  1e-6);
        CHECK_F (p.output,         0.0f,  1e-6);
        CHECK_F (p.azimuth,        0.0f,  1e-6);
        CHECK_F (p.elevation,      0.0f,  1e-6);
        CHECK_F (p.sourceDistance, 1.0f,  1e-6);   // 旧实现会给 ≈0.09 归一化值
        CHECK_F (p.radius,         3.0f,  1e-6);   // 旧实现会给 ≈0.05
        CHECK_F (p.duration,       8.0f,  1e-6);
        CHECK_F (p.autoGain,       1.0f,  1e-6);
        CHECK_F (p.motionEnabled,  1.0f,  1e-6);
        CHECK_F (p.hrtfProfile,    0.0f,  1e-6);
        CHECK_F (p.motionSync,     0.0f,  1e-6);
    }

    GROUP("2 · 写入真实值后读回一致");
    {
        setReal (proc.apvts, "azimuth",        90.0f);
        setReal (proc.apvts, "elevation",      30.0f);
        setReal (proc.apvts, "sourceDistance", 10.0f);
        setReal (proc.apvts, "output",        -6.0f);
        setReal (proc.apvts, "radius",         12.5f);
        setReal (proc.apvts, "duration",       2.5f);
        setReal (proc.apvts, "hrtfProfile",    2.0f);   // choice 索引 2
        setReal (proc.apvts, "motion",         1.0f);   // Linear
        setReal (proc.apvts, "motionSync",     3.0f);   // 1 小节

        const auto p = proc.readHostParamsForTest();
        CHECK_F (p.azimuth,        90.0f,  1e-4);
        CHECK_F (p.elevation,      30.0f,  1e-4);
        CHECK_F (p.sourceDistance, 10.0f,  1e-4);
        CHECK_F (p.output,         -6.0f,  1e-4);
        CHECK_F (p.radius,         12.5f,  1e-4);
        CHECK_F (p.duration,        2.5f,  1e-4);
        CHECK_F (p.hrtfProfile,     2.0f,  1e-6);
        CHECK_F (p.motion,          1.0f,  1e-6);
        CHECK_F (p.motionSync,      3.0f,  1e-6);
    }

    GROUP("3 · 布尔参数映射为 0/1");
    {
        setReal (proc.apvts, "bypass", 1.0f);
        setReal (proc.apvts, "autoGain", 0.0f);
        const auto p = proc.readHostParamsForTest();
        CHECK_F (p.bypass,   1.0f, 1e-6);
        CHECK_F (p.autoGain, 0.0f, 1e-6);
        setReal (proc.apvts, "bypass", 0.0f);
        setReal (proc.apvts, "autoGain", 1.0f);
    }

    GROUP("4 · prepareToPlay + processBlock 空缓冲不崩");
    {
        proc.prepareToPlay (48000.0, 256);
        juce::AudioBuffer<float> buf (2, 256);
        buf.clear();
        juce::MidiBuffer midi;
        proc.processBlock (buf, midi);

        bool finite = true;
        for (int c = 0; c < 2; ++c)
            for (int i = 0; i < buf.getNumSamples(); ++i)
                finite = finite && std::isfinite (buf.getSample (c, i));
        CHECK (finite);
    }

    GROUP("5 · 冲激输入输出有限、无 NaN");
    {
        juce::AudioBuffer<float> buf (2, 256);
        buf.clear();
        buf.setSample (0, 0, 1.0f);
        buf.setSample (1, 0, 1.0f);
        juce::MidiBuffer midi;
        proc.processBlock (buf, midi);

        bool finite = true;
        float peak = 0.0f;
        for (int c = 0; c < 2; ++c)
            for (int i = 0; i < buf.getNumSamples(); ++i)
            {
                const float v = buf.getSample (c, i);
                finite = finite && std::isfinite (v);
                peak = std::fmax (peak, std::fabs (v));
            }
        CHECK (finite);
        CHECK (peak >= 0.0f);
    }

    GROUP("6 · 超过 prepare 块长的缓冲仍可处理");
    {
        proc.prepareToPlay (48000.0, 128);
        juce::AudioBuffer<float> buf (2, 300);
        buf.clear();
        buf.setSample (0, 10, 0.5f);
        buf.setSample (1, 10, 0.5f);
        juce::MidiBuffer midi;
        proc.processBlock (buf, midi);

        bool finite = true;
        for (int c = 0; c < 2; ++c)
            for (int i = 0; i < buf.getNumSamples(); ++i)
                finite = finite && std::isfinite (buf.getSample (c, i));
        CHECK (finite);
    }

    std::printf ("\n通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
