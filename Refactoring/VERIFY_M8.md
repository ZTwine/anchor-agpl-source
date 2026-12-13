# M8 全中文 UI 验证报告

**时间**：2026-12-13
**目标**：做一个全中文的 JUCE UI（用户要求界面全中文）
**结论**：编译通过，45 参数全绑定，VST3 产物生成。

---

## 一、实现

| 文件 | 内容 |
|---|---|
| `src/shell/PluginEditor.h/.cpp` | ANCHOREditor（~520 行）+ SpatialView2D 自绘俯视图 |
| `src/shell/PluginProcessor.h/.cpp` | createEditor() 返回 ANCHOREditor，hasEditor()=true，加 isHrtfLoaded() 只读状态 |
| `plugin/CMakeLists.txt` | 加 PluginEditor.cpp + 显式链接 juce_gui_basics / juce_graphics |

---

## 二、布局（1000×700 深色，可缩放）

- **顶栏**：「ANCHOR 空间音频」+ 状态「空间引擎就绪 · HRTF 已载入」/「HRTF 未载入」
- **左侧 SpatialView2D**（自绘，不依赖 OpenGL）：
  - 二维俯视图，中心听者蓝点，同心圆距离网格（10~50 米）
  - 坐标轴「前 −Z / 后 +Z / 左 −X / 右 +X」（U+2212 减号）
  - 按 x=sin(az)cos(el), z=−cos(az)cos(el) ×距离画声源点
  - 拖动改方位角/仰角，双击复位
- **右侧 10 页签**（全中文）：混音/输出、位置与空间、基础运动、轨迹参数、轨道、
  起止点、扩展运动、运动模型、HRTF、自定义路径
- **底栏**：「方位角：x° 仰角：y° 距离：z 米」+「参数：45」
- 字体：Noto Sans CJK SC（系统已装 91 个中文字体，原版也用 Noto Sans SC）

---

## 三、独立复核（我亲自跑，非子代理报告）

| 检查 | 方法 | 结果 |
|---|---|---|
| VST3 产物 | ls | ANCHOR.so 6.9M ✅ |
| createEditor | grep | `return new ANCHOREditor(*this)` ✅ |
| 中文标签 | grep 枚举 | 静止/直线/环绕/掠过/摇摆、单声源/保留立体声… 全中文 ✅ |
| 英文残留 | grep setText | 仅中文标签行（误报），无可见英文 ✅ |
| 页签名 | grep kTabNames | 10 个全中文 ✅ |
| **45 参数绑定** | Python 精确统计 | 26 slider + 9 button + 10 combo = 45，**0 遗漏/0 重复/0 多余** ✅ |
| 类型吻合 | 与类型分布对比 | 26 float / 9 bool / 10 choice 完全一致 ✅ |
| 全测试 | ctest | 11/11 ✅ |

---

## 四、约束遵守

- 未改 DSP / 参数 ID / 顺序 / 状态格式
- 保留 makeWetFallback 与 phonon renderer 接线
- 所有可见文字中文（除 ANCHOR/HRTF/CIPIC/SADIE 等专有名词）

---

## 五、已知限制

1. 声源拖动是增量式（非绝对点选定位），满足可选交互
2. 俯视图只画 x/z 平面，仰角以圆点大小示意（无原版的透视主视图 + 侧视图）
3. sourceDistance 滑块保留注册范围 0~86.61（>50 无额外效果，符合文档建议）
4. 未在宿主中实际打开验证渲染效果（无 GUI 会话）——需带显示的 DAW 截图确认
