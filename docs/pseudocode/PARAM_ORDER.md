# 原版参数注册顺序（从 `sub_1801AA310` 逐行提取）

**这是宿主的参数索引顺序**，影响自动化映射和预设兼容。

## 完整顺序（45 个）

| # | 类型 | ID | 名称 | 伪代码行 |
|---|---|---|---|---|
| 0 | Float | `wet` | Mix | 123 |
| 1 | Bool | `bypass` | Bypass | 132 |
| 2 | Float | `output` | Output | 133 |
| 3 | Float | `azimuth` | Azimuth | 142 |
| 4 | Float | `elevation` | Elevation | 151 |
| 5 | Float | `sourceDistance` | Distance (m) | 160 |
| 6 | Choice | `motion` | Motion | 177 |
| 7 | Float | `duration` | Motion Seconds | 178 |
| 8 | Bool | `motionLoop` | Motion Loop | 187 |
| 9 | Float | `radius` | Orbit Radius | 188 |
| 10 | Float | `motionHeight` | Orbit Height | 197 |
| 11 | Float | `heading` | Motion Heading | 206 |
| 12 | Bool | `reverse` | Reverse Motion | 215 |
| 13 | Float | `closest` | Flyby Miss Distance | 216 |
| **14–19** | **Float** | **`startX` `startY` `startZ` `endX` `endY` `endZ`** | **循环生成（6 个）** | **268** |
| 20 | Choice | `sourceMode` | Input Rendering | 297 |
| 21 | Bool | `pathMode` | Custom Path | 303 |
| 22 | Bool | `pathSmooth` | Smooth Path | 304 |
| 23 | Choice | `orbitCenter` | Orbit Center | 310 |
| 24 | Float | `orbitStart` | Orbit Start | 316 |
| 25 | Float | `orbitTilt` | Orbit Plane | 325 |
| 26 | Bool | `monoMonitor` | Mono Monitor (affects output) | 334 |
| 27 | Choice | `controlSource` | Position Control | 341 |
| 28 | Bool | `motionPaused` | Pause Internal Motion | 347 |
| 29 | Bool | `autoGain` | Auto Gain | 349 |
| 30 | Bool | `motionEnabled` | Internal Motion Enabled | 351 |
| 31 | Choice | `motionModel` | Motion Model Compatibility | 357 |
| 32 | Choice | `motionShape` | Extended Motion | 371 |
| 33 | Choice | `motionPlayback` | Motion Playback | 384 |
| 34 | Choice | `motionEasing` | Motion Easing | 397 |
| **35–37** | **Float** | **`centerX` `centerY` `centerZ`** | **循环生成（3 个）** | **409** |
| 38 | Float | `radiusEnd` | End Radius | 421 |
| 39 | Float | `heightEnd` | End Height | 430 |
| 40 | Float | `turns` | Motion Turns | 439 |
| 41 | Float | `sweepEnd` | Sweep End Angle | 448 |
| 42 | Float | `figureWidth` | Figure Eight Width | 457 |
| 43 | Choice | `hrtfProfile` | HRTF Profile | 472 |
| 44 | Choice | `motionSync` | Motion Sync | 487 |

## 关键发现

1. **`bypass` 是第 2 个参数**（索引 1），不是最后 —— 这是普通参数，不是 JUCE 的特殊 bypass。
2. **位置参数分两批**：`start/end`（索引 14–19）在 `closest` 之后，`center`（索引 35–37）在 `motionEasing` 之后。
3. **总共 45 个**，与我的实现一致。
4. **`depth`（行 530）不是宿主参数** —— 它在 `setupParameters` 之后，属于内部状态。

## 我的实现 vs 原版

| 项 | 原版 | 我的实现 | 状态 |
|---|---|---|---|
| 参数总数 | 45 | 45 | ✅ |
| 参数 ID | 45 个 | 45 个完全相同 | ✅ |
| ParamID 算法 | `hashCode() & 0x7FFFFFFF` | 同 | ✅ 45 个全部验证 |
| **参数顺序** | **见上表** | **17 float → 9 位置 → 9 bool → 10 choice** | ❌ **顺序不同** |

## 需要修正

当前 `createLayout()` 按"类型分组"添加，应改为**按原版顺序**逐个添加。

这样宿主保存的自动化数据、预设文件里的索引引用才能对齐。
