// M8 · ANCHOR 全中文 UI 实现
#include "shell/PluginEditor.h"
#include "shell/PluginProcessor.h"

#include <algorithm>
#include <atomic>
#include <cmath>
#include <map>
#include <vector>

namespace
{
    // 深色主题配色
    const juce::Colour kBg        (0xff161619);  // 主背景
    const juce::Colour kPanel     (0xff202024);  // 面板背景
    const juce::Colour kPanelLine (0xff2f2f36);  // 分隔线
    const juce::Colour kBlue      (0xff4a9eff);  // 滑块蓝
    const juce::Colour kText      (0xffcccccc);  // 浅灰文字
    const juce::Colour kTextDim   (0xff8a8a92);
    const juce::Colour kGreen     (0xff4aff4a);
    const juce::Colour kOrange    (0xffffa54a);

    // 统一中文字体：优先 Noto Sans CJK SC，逐级 fallback
    // ⭐ 缓存字体对象：构造带 fallback 链的 Font 很贵（要解析字体名），
    //    paint 每帧调用多次，用 map 按 (size,style) 缓存，只构造一次。
    juce::Font zhFont (float size, int style = juce::Font::plain)
    {
        static std::map<int, juce::Font> cache;
        const int key = (int) (size * 10.0f) * 16 + (style & 0xF);
        auto it = cache.find (key);
        if (it != cache.end())
            return it->second;

        juce::FontOptions opt (size, style);
        opt = opt.withName (juce::String::fromUTF8 ("Noto Sans CJK SC"))
                 .withFallbacks (std::vector<juce::String> {
                     juce::String::fromUTF8 ("WenQuanYi Micro Hei"),
                     juce::String::fromUTF8 ("Droid Sans Fallback"),
                     juce::String::fromUTF8 ("Sans") });
        juce::Font f (opt);
        cache.emplace (key, f);
        return f;
    }

    float readParam (juce::AudioProcessorValueTreeState& a, const char* id)
    {
        if (auto* v = a.getRawParameterValue (id))
            return v->load (std::memory_order_relaxed);
        return 0.0f;
    }

    // §6.2：写参数实际值
    void writeParam (juce::AudioProcessorValueTreeState& a, const char* id, float value)
    {
        if (auto* p = a.getParameter (id))
            p->setValueNotifyingHost (p->convertTo0to1 (value));
    }

    juce::String zh (const char* s) { return juce::String::fromUTF8 (s); }

    juce::StringArray toArr (const char* const* items, int n)
    {
        juce::StringArray a;
        for (int i = 0; i < n; ++i) a.add (zh (items[i]));
        return a;
    }

    // 枚举中文选项（UI_INTERFACE.md §5 末表）；顺序与 APVTS 注册一致
    const char* kMotionChoices[]         = { "静止", "直线", "环绕", "掠过", "摇摆" };
    const char* kSourceModeChoices[]     = { "单声源", "保留立体声" };
    const char* kOrbitCenterChoices[]    = { "以听者为中心", "自定义" };
    const char* kControlSourceChoices[]  = { "手动", "内部运动", "宿主自动化" };
    const char* kMotionModelChoices[]    = { "旧版", "空间精度" };
    const char* kMotionShapeChoices[]    = { "旧版", "螺旋", "螺旋上升", "扇形扫掠", "8 字运动" };
    const char* kMotionPlaybackChoices[] = { "旧版", "一次", "循环", "往返" };
    const char* kMotionEasingChoices[]   = { "线性", "渐入", "渐出", "渐入渐出" };
    const char* kHrtfProfileChoices[]    = { "CIPIC 124", "SADIE D1", "SADIE H12" }; // 专有名词保留英文
    const char* kMotionSyncChoices[]     = { "自由", "1/4", "1/2", "1 小节", "2 小节", "4 小节" };

    // 10 组页签（§4）
    const char* kTabNames[] = {
        "混音 / 输出", "位置与空间", "基础运动", "轨迹参数", "轨道",
        "起止点", "扩展运动", "运动模型", "HRTF", "自定义路径"
    };
} // namespace

//==============================================================================
// SpatialView2D —— 二维俯视位置视图
//==============================================================================

SpatialView2D::SpatialView2D (juce::AudioProcessorValueTreeState& apvts)
    : apvts_ (apvts)
{
    refreshFromParams();
}

juce::Point<float> SpatialView2D::centre() const noexcept
{
    return { getWidth() * 0.5f, getHeight() * 0.5f + 6.0f };
}

float SpatialView2D::viewRadius() const noexcept
{
    return std::max (40.0f, std::min (getWidth(), getHeight()) * 0.38f);
}

void SpatialView2D::updateSourcePoint()
{
    const float az   = readParam (apvts_, "azimuth")   * (float) juce::MathConstants<double>::pi / 180.0f;
    const float el   = readParam (apvts_, "elevation") * (float) juce::MathConstants<double>::pi / 180.0f;
    const float dist = std::max (0.0f, readParam (apvts_, "sourceDistance"));

    const float cosEl = std::cos (el);
    // 公式（§2）：x=sin(az)·cos(el), y=sin(el), z=−cos(az)·cos(el)，再乘距离
    srcX_ = std::sin (az) * cosEl * dist;
    srcY_ = std::sin (el) * dist;
    srcZ_ = -std::cos (az) * cosEl * dist;
}

void SpatialView2D::refreshFromParams()
{
    // ⭐ 脏检查：只有参数真的变了才重绘（timerCallback 4Hz 会周期调用）
    //    原版每次都 repaint，触发整个视图重绘 + 4 次字体查询
    const float az   = readParam (apvts_, "azimuth");
    const float el   = readParam (apvts_, "elevation");
    const float dist = readParam (apvts_, "sourceDistance");
    if (az == lastAz_ && el == lastEl_ && dist == lastDist_)
        return;
    lastAz_ = az; lastEl_ = el; lastDist_ = dist;

    updateSourcePoint();
    repaint();
}

void SpatialView2D::resized()
{
    repaint();
}

void SpatialView2D::paint (juce::Graphics& g)
{
    updateSourcePoint();

    g.fillAll (kPanel);
    g.setColour (kPanelLine);
    g.drawRect (getLocalBounds(), 1);

    const auto c = centre();
    const float R = viewRadius();
    const float scale = R / 50.0f;   // 50 米 = R 像素（有效范围 §1.0）

    // 网格：同心圆（10/20/30/40/50 米）
    for (int r = 10; r <= 50; r += 10)
    {
        const float rr = R * (float) r / 50.0f;
        g.setColour (juce::Colour (0xff2f3947));
        g.drawEllipse (c.x - rr, c.y - rr, rr * 2.0f, rr * 2.0f, 1.0f);
        g.setColour (kTextDim);
        g.setFont (zhFont (10.0f));
        g.drawText (juce::String (r) + zh (" 米"),
                    juce::Rectangle<float> (c.x + rr - 24.0f, c.y - 9.0f, 48.0f, 16.0f),
                    juce::Justification::centredLeft);
    }

    // 坐标轴
    g.setColour (juce::Colour (0xff3a4454));
    g.drawLine (c.x - R - 16.0f, c.y, c.x + R + 16.0f, c.y, 1.0f);
    g.drawLine (c.x, c.y - R - 16.0f, c.x, c.y + R + 16.0f, 1.0f);

    g.setFont (zhFont (12.0f));
    g.setColour (kText);
    g.drawText (zh ("前 −Z"), juce::Rectangle<float> (c.x - 30.0f, 6.0f, 60.0f, 18.0f), juce::Justification::centred);
    g.drawText (zh ("后 +Z"), juce::Rectangle<float> (c.x - 30.0f, getHeight() - 24.0f, 60.0f, 18.0f), juce::Justification::centred);
    g.drawText (zh ("左 −X"), juce::Rectangle<float> (4.0f, c.y - 10.0f, 62.0f, 18.0f), juce::Justification::centredLeft);
    g.drawText (zh ("右 +X"), juce::Rectangle<float> (getWidth() - 66.0f, c.y - 10.0f, 62.0f, 18.0f), juce::Justification::centredRight);

    // 听者（中心）
    g.setColour (kBlue);
    g.fillEllipse (c.x - 4.0f, c.y - 4.0f, 8.0f, 8.0f);
    g.setColour (kTextDim);
    g.setFont (zhFont (10.0f));
    g.drawText (zh ("听者"), juce::Rectangle<float> (c.x - 18.0f, c.y + 6.0f, 36.0f, 14.0f), juce::Justification::centred);

    // 声源：俯视把 (x, z) 映射到屏幕 (右, 下)；前方 −Z 即屏幕上方
    const float px = c.x + srcX_ * scale;
    const float py = c.y + srcZ_ * scale;

    g.setColour (juce::Colour (0x804a9eff));
    g.drawLine (c.x, c.y, px, py, 1.5f);

    const float dist = std::max (1.0f, readParam (apvts_, "sourceDistance"));
    const float elevNorm = juce::jlimit (-1.0f, 1.0f, srcY_ / dist);
    const float dotR = 7.0f + elevNorm * 3.0f;

    g.setColour (kBlue);
    g.fillEllipse (px - dotR, py - dotR, dotR * 2.0f, dotR * 2.0f);
    g.setColour (juce::Colour (0xffffffff));
    g.drawEllipse (px - dotR, py - dotR, dotR * 2.0f, dotR * 2.0f, 1.0f);

    // 操作提示
    g.setColour (kTextDim);
    g.setFont (zhFont (10.0f));
    g.drawText (zh ("拖动定位声源 · 滚轮调仰角 · 双击复位"),
                juce::Rectangle<float> (4.0f, getHeight() - 14.0f, getWidth() - 8.0f, 12.0f),
                juce::Justification::centred);
}

void SpatialView2D::setFromMouse (const juce::MouseEvent& e)
{
    // ⭐ 绝对定位：声源球直接落到鼠标位置（跟手）
    // 屏幕 → 世界：sx = mx - cx, sy = my - cy；scale = R / 50
    //   x = sx / scale,  z = sy / scale（屏幕下 = +Z 向后，与 paint 一致）
    // 反解球坐标（CARTESIAN_TO_SPHERICAL.md）：az = atan2(x, -z)，dist = hypot(x, z)
    const auto c = centre();
    const float R = viewRadius();
    const float scale = R / 50.0f;
    const float x = (e.position.x - c.x) / scale;
    const float z = (e.position.y - c.y) / scale;

    // 方位角：atan2(x, -z) → 度；正前方(−Z) = 0°，右(+X) = 90°
    float az = std::atan2 (x, -z) * 180.0f / (float) juce::MathConstants<double>::pi;
    // 距离：径向长度，clamp 到有效范围 [0, 50]（超过 50 无额外效果，§1.0）
    float dist = std::sqrt (x * x + z * z);
    dist = juce::jlimit (0.0f, 50.0f, dist);
    // ⭐ 去抖：值没变就不写回，避免每个鼠标事件触发 APVTS 通知 + 控件附件回写 + 重绘
    if (std::sqrt (x * x + z * z) > 0.5f && std::fabs (az - readParam (apvts_, "azimuth")) > 0.01f)
        writeParam (apvts_, "azimuth", az);
    if (std::fabs (dist - readParam (apvts_, "sourceDistance")) > 0.001f)
        writeParam (apvts_, "sourceDistance", dist);
    // 直接用本次计算结果更新缓存并重绘（不再重复读参数、不再二次 repaint）
    lastAz_   = readParam (apvts_, "azimuth");
    lastEl_   = readParam (apvts_, "elevation");
    lastDist_ = readParam (apvts_, "sourceDistance");
    updateSourcePoint();
    repaint();
}

void SpatialView2D::mouseDown (const juce::MouseEvent& e)
{
    dragging_ = true;
    setFromMouse (e);          // 点击即定位（不用先拖）
}

void SpatialView2D::mouseDrag (const juce::MouseEvent& e)
{
    if (dragging_) setFromMouse (e);
}

void SpatialView2D::mouseUp (const juce::MouseEvent&)
{
    dragging_ = false;
}

void SpatialView2D::mouseWheelMove (const juce::MouseEvent&,
                                    const juce::MouseWheelDetails& wheel)
{
    // 滚轮调仰角（俯视图 x/z 平面无法表达 y，用滚轮独立控制）
    float el = readParam (apvts_, "elevation");
    el = juce::jlimit (-90.0f, 90.0f, el - wheel.deltaY * 30.0f);
    if (std::fabs (el - readParam (apvts_, "elevation")) > 0.01f)
        writeParam (apvts_, "elevation", el);
    lastAz_   = readParam (apvts_, "azimuth");
    lastEl_   = readParam (apvts_, "elevation");
    lastDist_ = readParam (apvts_, "sourceDistance");
    updateSourcePoint();
    repaint();
}

void SpatialView2D::mouseDoubleClick (const juce::MouseEvent&)
{
    writeParam (apvts_, "azimuth", 0.0f);
    writeParam (apvts_, "elevation", 0.0f);
    writeParam (apvts_, "sourceDistance", 1.0f);
    lastAz_ = 0.0f; lastEl_ = 0.0f; lastDist_ = 1.0f;
    updateSourcePoint();
    repaint();
}

//==============================================================================
// ANCHOREditor
//==============================================================================

ANCHOREditor::ANCHOREditor (ANCHORProcessor& p)
    : juce::AudioProcessorEditor (p), processor (p)
{
    buildFonts();
    buildTopBar();
    buildTabs();
    buildStatusBar();

    spatialView = std::make_unique<SpatialView2D> (processor.apvts);
    addAndMakeVisible (*spatialView);

    setSize (1000, 700);
    setResizable (true, false);
    setResizeLimits (760, 540, 1800, 1100);

    startTimerHz (4);
}

ANCHOREditor::~ANCHOREditor()
{
    stopTimer();
}

void ANCHOREditor::buildFonts()
{
    fontTitle  = zhFont (20.0f, juce::Font::bold);
    fontNormal = zhFont (14.0f);
    fontSmall  = zhFont (11.0f);
    fontLabel  = zhFont (13.0f);
}

void ANCHOREditor::buildTopBar()
{
    titleLabel.setText (zh ("ANCHOR 空间音频"), juce::dontSendNotification); // ANCHOR 产品名
    titleLabel.setFont (fontTitle);
    titleLabel.setColour (juce::Label::textColourId, juce::Colours::white);
    titleLabel.setJustificationType (juce::Justification::centredLeft);
    addAndMakeVisible (titleLabel);

    statusLabel.setFont (fontNormal);
    statusLabel.setColour (juce::Label::textColourId, kGreen);
    statusLabel.setJustificationType (juce::Justification::centredRight);
    statusLabel.setText (engineStatusText(), juce::dontSendNotification);
    addAndMakeVisible (statusLabel);
}

juce::Component* ANCHOREditor::pageComponent (int page)
{
    return tabPages[page];
}

void ANCHOREditor::buildTabs()
{
    for (int i = 0; i < 10; ++i)
    {
        auto* page = new juce::Component();
        tabPages.add (page);
        tabs.addTab (zh (kTabNames[i]), kPanel, page, false);
    }
    addAndMakeVisible (tabs);

    // ── 0 混音 / 输出 ──
    addSlider (0, "wet",    zh ("混音"));
    addSlider (0, "output", zh ("输出"));
    addButton (0, "bypass",      zh ("旁通"));
    addButton (0, "autoGain",    zh ("自动增益"));
    addButton (0, "monoMonitor", zh ("单声道监听"));

    // ── 1 位置与空间 ──
    addSlider (1, "azimuth",        zh ("方位角"));
    addSlider (1, "elevation",      zh ("仰角"));
    addSlider (1, "sourceDistance", zh ("距离 (米)"));
    addCombo  (1, "sourceMode",    zh ("输入渲染"), toArr (kSourceModeChoices, 2));
    addCombo  (1, "controlSource", zh ("定位控制"), toArr (kControlSourceChoices, 3));

    // ── 2 基础运动 ──
    addCombo  (2, "motion",        zh ("基础运动"), toArr (kMotionChoices, 5));
    addSlider (2, "duration",      zh ("持续时间 (秒)"));
    addButton (2, "motionEnabled", zh ("启用运动"));
    addButton (2, "motionPaused",  zh ("暂停"));
    addButton (2, "motionLoop",    zh ("循环"));
    addButton (2, "reverse",       zh ("反向"));

    // ── 3 轨迹参数 ──
    addSlider (3, "radius",       zh ("轨道半径"));
    addSlider (3, "radiusEnd",    zh ("末端半径"));
    addSlider (3, "motionHeight", zh ("轨道高度"));
    addSlider (3, "heightEnd",    zh ("末端高度"));
    addSlider (3, "heading",      zh ("运动朝向"));
    addSlider (3, "closest",      zh ("最近经过"));

    // ── 4 轨道 ──
    addSlider (4, "orbitStart",  zh ("起始方位"));
    addSlider (4, "orbitTilt",   zh ("倾角"));
    addCombo  (4, "orbitCenter", zh ("环绕中心"), toArr (kOrbitCenterChoices, 2));
    addSlider (4, "centerX", zh ("中心 X"));
    addSlider (4, "centerY", zh ("中心 Y"));
    addSlider (4, "centerZ", zh ("中心 Z"));

    // ── 5 起止点 ──
    addSlider (5, "startX", zh ("起点 X"));
    addSlider (5, "startY", zh ("起点 Y"));
    addSlider (5, "startZ", zh ("起点 Z"));
    addSlider (5, "endX",   zh ("终点 X"));
    addSlider (5, "endY",   zh ("终点 Y"));
    addSlider (5, "endZ",   zh ("终点 Z"));

    // ── 6 扩展运动 ──
    addCombo  (6, "motionShape", zh ("扩展运动"), toArr (kMotionShapeChoices, 5));
    addSlider (6, "turns",       zh ("圈数"));
    addSlider (6, "sweepEnd",    zh ("终止方位"));
    addSlider (6, "figureWidth", zh ("8 字宽度"));

    // ── 7 运动模型 ──
    addCombo (7, "motionModel",   zh ("运动模型兼容"), toArr (kMotionModelChoices, 2));
    addCombo (7, "motionPlayback",zh ("播放模式"),     toArr (kMotionPlaybackChoices, 4));
    addCombo (7, "motionEasing",  zh ("缓动"),         toArr (kMotionEasingChoices, 4));
    addCombo (7, "motionSync",    zh ("节拍同步"),     toArr (kMotionSyncChoices, 6));

    // ── 8 HRTF ──
    addCombo (8, "hrtfProfile", zh ("HRTF 配置"), toArr (kHrtfProfileChoices, 3));

    // ── 9 自定义路径 ──
    addButton (9, "pathMode",   zh ("自定义轨迹"));
    addButton (9, "pathSmooth", zh ("有界平滑"));
}

void ANCHOREditor::buildStatusBar()
{
    paramCountLabel.setText (zh ("参数：45"), juce::dontSendNotification);
    paramCountLabel.setFont (fontSmall);
    paramCountLabel.setColour (juce::Label::textColourId, kTextDim);
    paramCountLabel.setJustificationType (juce::Justification::centredRight);
    addAndMakeVisible (paramCountLabel);

    auto makeRead = [this] (juce::Label& l)
    {
        l.setFont (fontNormal);
        l.setColour (juce::Label::textColourId, kBlue);
        l.setJustificationType (juce::Justification::centredLeft);
        addAndMakeVisible (l);
    };
    makeRead (readAzimuth);
    makeRead (readElevation);
    makeRead (readDistance);
}

ANCHOREditor::SliderRow* ANCHOREditor::addSlider (int page, const juce::String& id,
                                                  const juce::String& zhName, const juce::String& unit)
{
    auto* row = sliderRows.add (new SliderRow());

    row->label.setText (zhName, juce::dontSendNotification);
    row->label.setFont (fontLabel);
    row->label.setColour (juce::Label::textColourId, kText);
    row->label.setJustificationType (juce::Justification::centredLeft);
    row->label.setTooltip (zhName);
    pageComponent (page)->addAndMakeVisible (row->label);

    row->slider.setSliderStyle (juce::Slider::LinearHorizontal);
    row->slider.setTextBoxStyle (juce::Slider::TextBoxRight, false, 78, 20);
    row->slider.setNumDecimalPlacesToDisplay (2);
    row->slider.setColour (juce::Slider::trackColourId, kBlue);
    row->slider.setColour (juce::Slider::thumbColourId, juce::Colour (0xff9acbff));
    row->slider.setColour (juce::Slider::backgroundColourId, juce::Colour (0xff2a2a2e));
    row->slider.setColour (juce::Slider::textBoxTextColourId, kText);
    row->slider.setColour (juce::Slider::textBoxBackgroundColourId, kPanel);
    row->slider.setColour (juce::Slider::textBoxOutlineColourId, kPanelLine);
    if (unit.isNotEmpty()) row->slider.setTooltip (unit);
    pageComponent (page)->addAndMakeVisible (row->slider);

    row->attachment.reset (new juce::AudioProcessorValueTreeState::SliderAttachment (
        processor.apvts, id, row->slider));

    layoutRows.push_back ({ page, &row->slider, &row->label });
    return row;
}

ANCHOREditor::ComboRow* ANCHOREditor::addCombo (int page, const juce::String& id,
                                                const juce::String& zhName, const juce::StringArray& choices)
{
    auto* row = comboRows.add (new ComboRow());

    row->label.setText (zhName, juce::dontSendNotification);
    row->label.setFont (fontLabel);
    row->label.setColour (juce::Label::textColourId, kText);
    row->label.setJustificationType (juce::Justification::centredLeft);
    pageComponent (page)->addAndMakeVisible (row->label);

    row->combo.addItemList (choices, 1);
    row->combo.setColour (juce::ComboBox::backgroundColourId, juce::Colour (0xff2a2a2e));
    row->combo.setColour (juce::ComboBox::textColourId, kText);
    row->combo.setColour (juce::ComboBox::outlineColourId, juce::Colour (0xff3a3a42));
    pageComponent (page)->addAndMakeVisible (row->combo);

    row->attachment.reset (new juce::AudioProcessorValueTreeState::ComboBoxAttachment (
        processor.apvts, id, row->combo));

    layoutRows.push_back ({ page, &row->combo, &row->label });
    return row;
}

ANCHOREditor::ButtonRow* ANCHOREditor::addButton (int page, const juce::String& id,
                                                  const juce::String& zhName)
{
    auto* row = buttonRows.add (new ButtonRow());

    row->button.setButtonText (zhName);
    row->button.setClickingTogglesState (true);
    row->button.setColour (juce::TextButton::buttonColourId, juce::Colour (0xff2a2a2e));
    row->button.setColour (juce::TextButton::buttonOnColourId, kBlue.withAlpha (0.55f));
    row->button.setColour (juce::TextButton::textColourOffId, kText);
    row->button.setColour (juce::TextButton::textColourOnId, juce::Colours::white);
    pageComponent (page)->addAndMakeVisible (row->button);

    row->attachment.reset (new juce::AudioProcessorValueTreeState::ButtonAttachment (
        processor.apvts, id, row->button));

    layoutRows.push_back ({ page, &row->button, nullptr });
    return row;
}

juce::String ANCHOREditor::engineStatusText() const
{
    // 引擎状态由 processor 暴露的只读查询给出（不触碰 DSP 逻辑）
    return processor.isHrtfLoaded()
         ? zh ("空间引擎就绪 · HRTF 已载入")
         : zh ("HRTF 未载入");
}

void ANCHOREditor::timerCallback()
{
    // ⭐ 性能优化：只在文本真的变化时 setText（setText 会触发重绘）
    const auto s = engineStatusText();
    if (statusLabel.getText() != s)
    {
        statusLabel.setText (s, juce::dontSendNotification);
        statusLabel.setColour (juce::Label::textColourId,
                               processor.isHrtfLoaded() ? kGreen : kOrange);
    }

    if (spatialView) spatialView->refreshFromParams();   // 内部有脏检查

    const juce::String azText  = zh ("方位角：") + juce::String (readParam (processor.apvts, "azimuth"),        1) + zh ("°");
    const juce::String elText  = zh ("仰角：")   + juce::String (readParam (processor.apvts, "elevation"),      1) + zh ("°");
    const juce::String diText  = zh ("距离：")   + juce::String (readParam (processor.apvts, "sourceDistance"), 2) + zh (" 米");
    if (readAzimuth.getText()    != azText) readAzimuth.setText   (azText, juce::dontSendNotification);
    if (readElevation.getText()  != elText) readElevation.setText (elText, juce::dontSendNotification);
    if (readDistance.getText()   != diText) readDistance.setText  (diText, juce::dontSendNotification);
}

void ANCHOREditor::paint (juce::Graphics& g)
{
    g.fillAll (kBg);

    g.setColour (kPanel);
    g.fillRect (0, 0, getWidth(), 58);
    g.setColour (kPanelLine);
    g.fillRect (0, 57, getWidth(), 1);

    const int sbTop = getHeight() - 36;
    g.setColour (kPanel);
    g.fillRect (0, sbTop, getWidth(), 36);
    g.setColour (kPanelLine);
    g.fillRect (0, sbTop, getWidth(), 1);
}

void ANCHOREditor::resized()
{
    const int topH = 58, bottomH = 36;

    titleLabel.setBounds (16, 6, 300, 32);
    statusLabel.setBounds (getWidth() - 430, 12, 414, 26);

    auto main = getLocalBounds().withTrimmedTop (topH)
                                .withTrimmedBottom (bottomH)
                                .reduced (10, 10);

    const int viewW = juce::jlimit (240, 440, (int) (main.getWidth() * 0.40f));
    spatialView->setBounds (main.removeFromLeft (viewW));
    main.removeFromLeft (10);
    tabs.setBounds (main);

    // 页内控件：label 左 148px，控件右侧，行高 42px
    int y[10] = {};
    for (const auto& r : layoutRows)
    {
        auto* page = tabPages[r.page];
        const int ry = y[r.page];
        const int pw = page->getWidth();

        if (r.label != nullptr)
            r.label->setBounds (10, ry + 8, 142, 26);

        const int ctrlX = 158;
        const int ctrlW = std::max (80, pw - ctrlX - 12);
        r.control->setBounds (ctrlX, ry + 6, ctrlW, 30);

        y[r.page] += 42;
    }

    // 底栏读数
    auto bottom = getLocalBounds().removeFromBottom (bottomH).reduced (16, 0);
    const int seg = (bottom.getWidth() - 130) / 3;
    readAzimuth.setBounds   (bottom.removeFromLeft (seg));
    readElevation.setBounds (bottom.removeFromLeft (seg));
    readDistance.setBounds  (bottom.removeFromLeft (seg));
    paramCountLabel.setBounds (bottom);
}
