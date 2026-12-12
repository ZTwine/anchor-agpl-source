# UI 开发接口（自己画 UI 时需要的信息）

**UI 由你自己设计**，本文档只提供**必须遵守的技术约束**和**可选参考**。

---

## 1. 必须遵守的硬约束

### 1.0 ⭐ `sourceDistance` 的实际有效范围

**参数注册范围**：`0.0 ~ 86.61`（skew 0.35，默认 1.0）

**实际生效范围**：**`0.0 ~ 50.0`**

**原因**（`sub_18034C1B0` 反汇编行 4）：
```c
// scale 参数传入固定值 50.0，不是 sourceDistance
float* result = sub_1801A8C70(out, sph, 50.0f);

// sub_1801A8C70 内部：
maxDist = fminf(scale / unitLen, 86.610001f);   // = min(50.0/1.0, 86.61) = 50.0
r = clamp(sph[2], 0.0f, maxDist);               // ⭐ 距离被限制到 50.0
```

**⇒ UI 滑块可以显示到 86.61，但超过 50.0 的值不产生额外效果。**

**建议**：UI 滑块上限设为 50.0，或保留 86.61 但标注有效范围。

### 1.1 参数 ID 必须完全一致

**45 个参数的完整定义见 [`PARAMETERS.md`](PARAMETERS.md)**（ID / 范围 / 默认值 / skew / 注册顺序）。

ID **不能改**：

```cpp
// 17 个浮点
wet, output, azimuth, elevation, sourceDistance, duration, radius,
motionHeight, heading, closest, orbitStart, orbitTilt, radiusEnd,
heightEnd, turns, sweepEnd, figureWidth

// 9 个位置
startX, startY, startZ, endX, endY, endZ, centerX, centerY, centerZ

// 9 个布尔
bypass, motionLoop, reverse, pathMode, pathSmooth,
monoMonitor, motionPaused, autoGain, motionEnabled

// 10 个枚举
motion, sourceMode, orbitCenter, controlSource, motionModel,
motionShape, motionPlayback, motionEasing, hrtfProfile, motionSync
```

**改 ID 会导致**：旧预设失效、宿主自动化对不上。

### 1.2 参数注册顺序（已按原版对齐）

`Parameters.cpp` 的 `createLayout()` 已按原版顺序注册，**不要重排**：

```
0  wet            9  radius         18 endY          27 controlSource    36 centerY
1  bypass         10 motionHeight   19 endZ          28 motionPaused     37 centerZ
2  output         11 heading        20 sourceMode    29 autoGain         38 radiusEnd
3  azimuth        12 reverse        21 pathMode      30 motionEnabled    39 heightEnd
4  elevation      13 closest        22 pathSmooth    31 motionModel      40 turns
5  sourceDistance 14 startX         23 orbitCenter   32 motionShape      41 sweepEnd
6  motion         15 startY         24 orbitStart    33 motionPlayback   42 figureWidth
7  duration       16 startZ         25 orbitTilt     34 motionEasing     43 hrtfProfile
8  motionLoop     17 endX           26 monoMonitor   35 centerX          44 motionSync
```

### 1.3 APVTS 根节点名 = `WONDRIFT`

```cpp
apvts (*this, nullptr, "WONDRIFT", params::createLayout())
```

**不能改**，否则状态读取校验失败（见 `STATE_FORMAT_FINAL.md` §2）。

### 1.4 状态保存格式

`getStateInformation` / `setStateInformation` 已实现，**如果你要加新状态键**：

```cpp
// 写：加在 getStateInformation 里
state.setProperty ("你的键", 值, nullptr);

// 读：加在 setStateInformation 里
值 = tree.getProperty ("你的键", 默认值);
```

**注意缺键默认值**（原版行为，见 `STATE_FORMAT_FINAL.md` §5）：

| 键 | 缺键默认 |
|---|---|
| `crossaxisMotionScale` | 1.0（clamp [0.1, 3.0]） |
| `motionTravel` | **= motionPhase 的值**（clamp [0, 2]） |
| `motionDirectionPhase` | 0.0（clamp [-1, 1]） |
| `motionEditX/Y/Z` | 0.0（clamp [-150, 150]） |
| `motionReferenceX/Y/Z` | **50.0**（clamp [-50, 50]） |
| `crossaxisClipOffsetX/Y/Z` | 0.0（clamp [-50, 50]） |

---

## 2. 坐标系（画 3D 视图时必须对）

```
X = 右    +X
Y = 上    +Y
Z = 后    +Z
前 = −Z
```

**验证**（`SPHERICAL_TO_CARTESIAN.md`）：

| 方位角 | 仰角 | 世界坐标 | 位置 |
|---|---|---|---|
| 0° | 0° | (0, 0, **-1**) | 正前方 |
| 90° | 0° | (**1**, 0, 0) | 正右方 |
| -90° | 0° | (**-1**, 0, 0) | 正左方 |
| 180° | 0° | (0, 0, **1**) | 正后方 |
| 0° | 90° | (0, **1**, 0) | 正上方 |

**公式**：
```c
x = sin(az) · cos(el)
y = sin(el)
z = -cos(az) · cos(el)
```

---

## 2.5 原版窗口布局（子代理 `ui-paint` 实测）

**窗口最小尺寸**：`1240 × 820`

**三个视图的排版**（`sub_18038D710` 统一处理）：

```
主视图（+408，透视）
  宽 w = min((H - 12) * 0.7, max(160, H - 180))
  高 = H - w - 12

Top View（+3752，正交）  ─┐ 各 (H - 12) / 2，间距 12px
Side View（+7096，正交） ─┘ 吃剩余高度

窗口太小时全部置 0
```

**控件规模参考**：
- 编辑器主构造 `sub_18035B3C0`（4396 行）
- `sub_18018E650` 注册了 **48 个参数控件**
- `sub_180197890` 被调用 **15 次** = 15 个子面板/Group 容器

**组件命名约定**：
- `SpatialView` → `"spatialView"`
- `SpatialWorkbench` → `"spatialWorkbench"`

---

## 3. 可选参考：原版的三维视图参数

**如果你想参考原版的视觉**，这些是逆向出来的精确值：

### 3.1 投影

```c
// 透视（主视图）
tanHalfFov = tanf(0.47999999f);        // 垂直 FOV ≈ 55°
focal = (H / 2) / tanHalfFov;
scale = focal * zoom / (dist - dFwd);

// 正交（俯视/侧视）
pxPerUnit = max(W, H) * 0.5f * zoom / 4.0f;

// 相机基向量
forward = ( cosEl * sinAz,  sinEl,  cosEl * cosAz);
up      = (-sinEl * sinAz,  cosEl, -sinEl * cosAz);
right   = ( cosAz,          0,     -sinAz);
```

### 3.2 相机默认值

| 参数 | 值 |
|---|---|
| 方位角 az | 30° |
| 仰角 el | 30° |
| 距离 dist | 10.0 |
| 缩放 zoom | 1.0 |
| 视口 | 600 × 400 |
| 正交跨度 | 4.0 |

### 3.3 交互

```c
// 旋转（纯线性，无加速度）
az += dx * 0.008f;          // 0.458°/px
el += dy * 0.006f;          // 0.344°/px
el  = clamp(el, 12°, 71.62°);

// 缩放（指数）
zoom *= expf(deltaY);
zoom  = clamp(zoom, 0.65f, 1.25f);

// 自由拖拽
Δworld = right * (dx * 0.01f) + (-up) * (dy * 0.01f);

// 精细模式（Shift）
灵敏度 × 0.1
```

### 3.4 拾取判定（屏幕距离，不是 ray-sphere）

```c
// 声源球
if (hypotf(proj.x + 12 - mouseX, proj.y + 39 - mouseY) <= 9.0f)  → 命中

// 轨迹节点
if (最近距离 < 10.0f)  → 命中
节点扫描半径 = 16 px

// 面板内边距
(+12, +39)

// 相机后方剔除
depth > 0.2  → 剔除
```

---

## 4. 参数分组建议（按原版 UI 的逻辑）

| 组 | 参数 |
|---|---|
| **混音/输出** | `wet`, `output`, `bypass`, `autoGain`, `monoMonitor` |
| **位置与空间** | `azimuth`, `elevation`, `sourceDistance`, `sourceMode`, `controlSource` |
| **基础运动** | `motion`, `duration`, `motionLoop`, `reverse`, `motionEnabled`, `motionPaused` |
| **轨迹参数** | `radius`, `radiusEnd`, `motionHeight`, `heightEnd`, `heading`, `closest` |
| **轨道** | `orbitStart`, `orbitTilt`, `orbitCenter`, `centerX/Y/Z` |
| **起止点** | `startX/Y/Z`, `endX/Y/Z` |
| **扩展运动** | `motionShape`, `turns`, `sweepEnd`, `figureWidth` |
| **运动模型** | `motionModel`, `motionPlayback`, `motionEasing`, `motionSync` |
| **HRTF** | `hrtfProfile` |
| **自定义路径** | `pathMode`, `pathSmooth` |

---

## 5. 原版的中文文案（可直接用）

从二进制提取的 329 条中文里，与参数相关的：

| 英文 | 原版中文 |
|---|---|
| Mix | 混音 |
| Output | 输出 |
| Azimuth | 方位角 |
| Elevation | 仰角 |
| Distance (m) | 距离 (米) |
| Motion Seconds | 持续时间 / 秒 |
| Orbit Radius | 轨道半径 |
| Orbit Height | 轨道高度 |
| Motion Heading | 运动朝向 |
| Flyby Miss Distance | 最近经过 |
| Orbit Start | 起始方位 |
| Orbit Plane | 倾角 |
| End Radius | 末端半径 |
| End Height | 末端高度 |
| Motion Turns | 圈数 |
| Sweep End Angle | 终止方位 |
| Figure Eight Width | 8 字宽度 |
| Bypass | 旁通 |
| Motion Loop | 循环 |
| Reverse Motion | 反向 |
| Custom Path | 自定义轨迹 |
| Smooth Path | 有界平滑 |
| Mono Monitor | 单声道监听 |
| Pause Internal Motion | 暂停 |
| Auto Gain | 自动增益 |
| Internal Motion Enabled | 启用运动 |
| Motion | 基础运动 |
| Input Rendering | 输入渲染 |
| Orbit Center | 环绕中心 |
| Position Control | 定位控制 |
| Motion Model Compatibility | 运动模型兼容 |
| Extended Motion | 扩展运动 |
| Motion Playback | 播放模式 |
| Motion Easing | 缓动 |
| HRTF Profile | HRTF 配置 |
| Motion Sync | 节拍同步 |

### 枚举选项的中文（从 UI 文案推断）

| 枚举 | 英文选项 | 中文 |
|---|---|---|
| `motion` | Static / Linear / Orbit / Flyby / Oscillation | 静止 / 直线 / 环绕 / 掠过 / 摇摆 |
| `sourceMode` | Source / Stereo Preserve | 单声源 / 保留立体声 |
| `orbitCenter` | Listener / Custom | 以听者为中心 / 自定义 |
| `controlSource` | Manual / Internal Motion / Host Automation | 手动 / 内部运动 / 宿主自动化 |
| `motionModel` | Legacy / Spatial Precision | 旧版 / 空间精度 |
| `motionShape` | Legacy / Spiral / Helix / Sweep / Figure Eight | 旧版 / 螺旋 / 螺旋上升 / 扇形扫掠 / 8 字运动 |
| `motionPlayback` | Legacy / Once / Loop / Ping Pong | 旧版 / 一次 / 循环 / 往返 |
| `motionEasing` | Linear / Ease In / Ease Out / Ease In Out | 线性 / 渐入 / 渐出 / 渐入渐出 |
| `hrtfProfile` | CIPIC 124 / SADIE D1 / SADIE H12 | （保持英文） |
| `motionSync` | Free / 1/4 / 1/2 / 1 bar / 2 bars / 4 bars | 自由 / 1/4 / 1/2 / 1 小节 / 2 小节 / 4 小节 |

### 坐标轴标注（原版用词）

```
前方 −Z    后方 +Z
上方 +Y    下方 −Y
左 −X      右 +X
```

**注意用 U+2212（`−`）不是 ASCII `-`。**

### 其它常用文案

```
空间引擎就绪 · HRTF 已载入
拖圆心移动轨迹 · 拖球定位 · 左拖空白旋转 · F 适配视图
空间 0% · 保留位置 / 20% / 45% / 70% / 90%
基础位置 / 基础运动 / 位置与空间 / 空间与输入
定位预设 / 我的预设 / 精选轨迹
```

---

## 6. UI 与 DSP 的接口

### 6.1 读参数

```cpp
auto* p = processor.apvts.getRawParameterValue ("wet");
float v = p->load (std::memory_order_relaxed);
```

### 6.2 写参数

```cpp
auto* param = processor.apvts.getParameter ("wet");
param->setValueNotifyingHost (param->convertTo0to1 (newValue));
```

### 6.3 需要 UI 驱动的引擎状态

这些值**引擎不会自动算**，需要 UI 写进去：

| 字段 | 含义 | 来源 |
|---|---|---|
| `engine.spacePresetAmount` | 空间量（0..1） | UI 的空间预设选择 |
| `engine.motionScale` | 轨迹缩放 | `crossaxisMotionScale` |
| `engine.clipOffset[3]` | 轨迹偏移 | `crossaxisClipOffsetX/Y/Z` |
| `engine.motionEdit[3]` | 编辑位置 | `motionEditX/Y/Z` |
| `engine.motionRef[3]` | 参考点 | `motionReferenceX/Y/Z` |
| `engine.editorLanguage` | 语言（0=中文, 1=英文） | UI 语言切换 |

**空间预设 → 空间量**（原版 5 档）：

| 预设 | 空间量 |
|---|---|
| Intimate | 0.00 |
| Near | 0.20 |
| Room | 0.45 |
| Hall | 0.70 |
| Distant | 0.90 |

### 6.4 引擎暴露给 UI 的值（原子变量）

| 偏移 | 含义 |
|---|---|
| `engine.sourcePos` | 当前声源位置（平滑后） |
| `a1+41396` | 输出增益（dB） |
| `a1+44080` | 当前距离 |
| `a1+44084` | motionPhase |
| `a1+6280` | 方位角（平滑后） |
| `a1+6284` | extent |

---

## 7. 当前实现状态

### 已实现（可直接用）
- ✅ 45 个参数（ID / 范围 / 默认值 / 顺序）
- ✅ ParamID 哈希（与原版一致）
- ✅ 状态保存/恢复（含迁移）
- ✅ phonon 动态加载 + HRTF
- ✅ 距离律 + 空气吸收
- ✅ 空间宏（梳状滤波，7 处修正后）
- ✅ 8 种运动轨迹
- ✅ 运动状态推进（部分）
- ✅ 单声道空间化链路

### 待实现（DSP 部分）
- ❌ 配置变化检测与状态重置（`PROCESSBLOCK_FULL.md` §1）
- ❌ HRTF profile 切换（3 套 effect）
- ❌ 静音检测
- ❌ 响度补偿 `powf(d, 0.18) * 2.8`
- ❌ autoGain 750ms 平滑
- ❌ 干湿混合（4 组缓冲布局）
- ❌ 立体声 Stereo Preserve（±8° 展开）
- ❌ 节拍同步的三条路径（`MOTION_ADVANCE_FULL.md` §5.4）
- ❌ 球坐标转换（`SPHERICAL_TO_CARTESIAN.md`）

### 详细差距清单

见 `PROCESSBLOCK_FULL.md` §10 和 `MOTION_ADVANCE_FULL.md` §7。
