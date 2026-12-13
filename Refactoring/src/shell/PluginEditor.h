// M8 · ANCHOR 全中文 UI
//
// 设计目标：
//   · 全部可见文字为中文（产品名 ANCHOR / HRTF 型号 CIPIC·SADIE 等专有名词除外）
//   · 深色主题（背景深色、滑块蓝 0xff4a9eff、文字浅灰）
//   · 左侧自绘二维俯视位置视图（不依赖 OpenGL），拖动可改方位角/仰角
//   · 右侧按 UI_INTERFACE.md §4 的 10 组分组（TabbedComponent），
//     中文标签 + 滑块/下拉/按钮，用 APVTS Attachment 自动绑定
//   · 底部状态栏：方位角/仰角/距离数值 + 参数数量 45
//   · 4 Hz Timer 刷新状态与位置视图
#pragma once

#include <juce_audio_processors/juce_audio_processors.h>

#include <memory>
#include <vector>

class ANCHORProcessor;

//==============================================================================
// 二维俯视位置视图（听者在中心，同心圆表示距离）
class SpatialView2D : public juce::Component
{
public:
    explicit SpatialView2D (juce::AudioProcessorValueTreeState& apvts);
    ~SpatialView2D() override = default;

    void paint (juce::Graphics&) override;
    void resized() override;

    void mouseDown (const juce::MouseEvent&) override;
    void mouseDrag (const juce::MouseEvent&) override;
    void mouseUp (const juce::MouseEvent&) override;
    void mouseDoubleClick (const juce::MouseEvent&) override;
    void mouseWheelMove (const juce::MouseEvent&, const juce::MouseWheelDetails&) override;

    // 由 Editor 的 timerCallback 调用：参数变化后重绘
    void refreshFromParams();

private:
    void updateSourcePoint();                 // 参数 → 世界坐标（§2 公式）
    juce::Point<float> centre() const noexcept;
    float viewRadius() const noexcept;
    void setFromMouse (const juce::MouseEvent&); // 鼠标 → 方位角/仰角并写回

    juce::AudioProcessorValueTreeState& apvts_;
    float srcX_ = 0.0f, srcY_ = 0.0f, srcZ_ = -1.0f; // 世界坐标（米）
    juce::Point<float> lastPos_;
    bool dragging_ = false;
    // 脏检查缓存（性能优化：参数没变就不重绘）
    float lastAz_ = NAN, lastEl_ = NAN, lastDist_ = NAN;

    JUCE_DECLARE_NON_COPYABLE_WITH_LEAK_DETECTOR (SpatialView2D)
};

//==============================================================================
class ANCHOREditor : public juce::AudioProcessorEditor,
                     private juce::Timer
{
public:
    explicit ANCHOREditor (ANCHORProcessor& p);
    ~ANCHOREditor() override;

    void paint (juce::Graphics&) override;
    void resized() override;

private:
    void timerCallback() override;   // Timer

    struct SliderRow
    {
        juce::Slider slider;
        juce::Label  label;
        std::unique_ptr<juce::AudioProcessorValueTreeState::SliderAttachment> attachment;
    };
    struct ComboRow
    {
        juce::ComboBox combo;
        juce::Label   label;
        std::unique_ptr<juce::AudioProcessorValueTreeState::ComboBoxAttachment> attachment;
    };
    struct ButtonRow
    {
        juce::TextButton button;
        std::unique_ptr<juce::AudioProcessorValueTreeState::ButtonAttachment> attachment;
    };

    // 布局条目：控件 + 中文标签（可为 nullptr）
    struct RowRef { int page; juce::Component* control; juce::Label* label; };

    void buildFonts();
    void buildTopBar();
    void buildTabs();
    void buildStatusBar();

    SliderRow* addSlider (int page, const juce::String& id,
                          const juce::String& zhName, const juce::String& unit = {});
    ComboRow*  addCombo  (int page, const juce::String& id,
                          const juce::String& zhName, const juce::StringArray& choices);
    ButtonRow* addButton (int page, const juce::String& id,
                          const juce::String& zhName);
    juce::Component* pageComponent (int page);

    juce::String engineStatusText() const;

    ANCHORProcessor& processor;

    juce::Font fontTitle, fontNormal, fontSmall, fontLabel;

    juce::Label titleLabel, statusLabel;
    std::unique_ptr<SpatialView2D> spatialView;
    juce::TabbedComponent tabs { juce::TabbedButtonBar::TabsAtTop };
    juce::Label readAzimuth, readElevation, readDistance, paramCountLabel;

    juce::OwnedArray<juce::Component> tabPages;
    juce::OwnedArray<SliderRow>  sliderRows;
    juce::OwnedArray<ComboRow>   comboRows;
    juce::OwnedArray<ButtonRow>  buttonRows;
    std::vector<RowRef> layoutRows;

    JUCE_DECLARE_NON_COPYABLE_WITH_LEAK_DETECTOR (ANCHOREditor)
};
