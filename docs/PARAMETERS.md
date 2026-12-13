# 45 个宿主参数完整定义（重建参考）

> **来源**：`linux/src/Parameters.{h,cpp}`（已用 `verify_paramids` 验证：45 个 ParamID 与原版完全一致，顺序 0 误差）
> **本文件是逆向成果的提炼**，`linux/` 的 C++ 实现已从仓库剔除（架构有误，按 JUCE/C++17 重建，见 `Refactoring/README.md`）。
> 原始伪代码：`docs/pseudocode/meta/00000001801AA310_setupParameters.md`

---

## 1. 枚举选项（顺序必须与原版一致）

| 变量 | 选项 |
|---|---|
| `kMotionChoices` | `Static` / `Linear` / `Orbit` / `Flyby` / `Oscillation` |
| `kSourceModeChoices` | `Source` / `Stereo Preserve` |
| `kOrbitCenterChoices` | `Listener` / `Custom` |
| `kControlSourceChoices` | `Manual` / `Internal Motion` / `Host Automation` |
| `kMotionModelChoices` | `Legacy` / `Spatial Precision` |
| `kMotionShapeChoices` | `Legacy` / `Spiral` / `Helix` / `Sweep` / `Figure Eight` |
| `kMotionPlaybackChoices` | `Legacy` / `Once` / `Loop` / `Ping Pong` |
| `kMotionEasingChoices` | `Linear` / `Ease In` / `Ease Out` / `Ease In Out` |
| `kHrtfProfileChoices` | `CIPIC 124` / `SADIE D1` / `SADIE H12` |
| `kMotionSyncChoices` | `Free` / `1/4` / `1/2` / `1 bar` / `2 bars` / `4 bars` |

---

## 2. 参数注册顺序与定义

**⚠️ 注册顺序必须与原版一致** —— 影响宿主自动化映射和预设兼容。

| # | ID | 显示名 | 构造 | 参数 |
|---|---|---|---|---|
| 0 | `wet` | Mix | `makeFloat` | `, 0.0f, 1.0f, 0.001f, 1.0f, 1.0f` |
| 1 | `bypass` | Bypass | `makeBool` | `, false` |
| 2 | `output` | Output | `makeFloat` | `, -24.0f, 12.0f, 0.1f, 0.0f, 1.0f` |
| 3 | `azimuth` | Azimuth | `makeFloat` | `, -180.0f, 180.0f, 1e-4f, 0.0f, 1.0f` |
| 4 | `elevation` | Elevation | `makeFloat` | `, -90.0f, 90.0f, 1e-4f, 0.0f, 1.0f` |
| 5 | `sourceDistance` | Distance (m) | `makeFloat` | `, 0.0f, 86.61f, 1e-6f, 1.0f, 0.35f` |
| 6 | `motion` | Motion | `makeChoice` | `, kMotionChoices, 0` |
| 7 | `duration` | Motion Seconds | `makeFloat` | `, 0.125f, 120.0f, 0.001f, 8.0f, 0.35f` |
| 8 | `motionLoop` | Motion Loop | `makeBool` | `, false` |
| 9 | `radius` | Orbit Radius | `makeFloat` | `, 0.35f, 50.0f, 0.01f, 3.0f, 0.4f` |
| 10 | `motionHeight` | Orbit Height | `makeFloat` | `, -30.0f, 30.0f, 0.01f, 0.0f, 1.0f` |
| 11 | `heading` | Motion Heading | `makeFloat` | `, -180.0f, 180.0f, 0.1f, 0.0f, 1.0f` |
| 12 | `reverse` | Reverse Motion | `makeBool` | `, false` |
| 13 | `closest` | Flyby Miss Distance | `makeFloat` | `, 0.35f, 10.0f, 0.01f, 1.0f, 1.0f` |
| 14 | `sourceMode` | Input Rendering | `makeChoice` | `, kSourceModeChoices, 1` |
| 15 | `pathMode` | Custom Path | `makeBool` | `, false` |
| 16 | `pathSmooth` | Smooth Path | `makeBool` | `, false` |
| 17 | `orbitCenter` | Orbit Center | `makeChoice` | `, kOrbitCenterChoices, 0` |
| 18 | `orbitStart` | Orbit Start | `makeFloat` | `, -180.0f, 180.0f, 0.1f, 0.0f, 1.0f` |
| 19 | `orbitTilt` | Orbit Plane | `makeFloat` | `, -90.0f, 90.0f, 0.1f, 0.0f, 1.0f` |
| 20 | `monoMonitor` | Mono Monitor (affects output) | `makeBool` | `, false` |
| 21 | `controlSource` | Position Control | `makeChoice` | `, kControlSourceChoices, 0` |
| 22 | `motionPaused` | Pause Internal Motion | `makeBool` | `, false` |
| 23 | `autoGain` | Auto Gain | `makeBool` | `, true` |
| 24 | `motionEnabled` | Internal Motion Enabled | `makeBool` | `, true` |
| 25 | `motionModel` | Motion Model Compatibility | `makeChoice` | `, kMotionModelChoices, 1` |
| 26 | `motionShape` | Extended Motion | `makeChoice` | `, kMotionShapeChoices, 0` |
| 27 | `motionPlayback` | Motion Playback | `makeChoice` | `, kMotionPlaybackChoices, 1` |
| 28 | `motionEasing` | Motion Easing | `makeChoice` | `, kMotionEasingChoices, 0` |
| 29 | `radiusEnd` | End Radius | `makeFloat` | `, 0.35f, 50.0f, 0.01f, 1.0f, 0.4f` |
| 30 | `heightEnd` | End Height | `makeFloat` | `, -50.0f, 50.0f, 0.01f, 5.0f, 1.0f` |
| 31 | `turns` | Motion Turns | `makeFloat` | `, 0.125f, 8.0f, 0.001f, 1.0f, 1.0f` |
| 32 | `sweepEnd` | Sweep End Angle | `makeFloat` | `, -180.0f, 180.0f, 0.1f, 90.0f, 1.0f` |
| 33 | `figureWidth` | Figure Eight Width | `makeFloat` | `, 0.35f, 50.0f, 0.01f, 2.0f, 0.4f` |
| 34 | `hrtfProfile` | HRTF Profile | `makeChoice` | `, kHrtfProfileChoices, 0` |
| 35 | `motionSync` | Motion Sync | `makeChoice` | `, kMotionSyncChoices, 0` |

**循环生成的两组位置参数**（原版用循环注册）：

- 索引 14–19：`startX`, `startY`, `startZ`, `endX`, `endY`, `endZ`（`sub_1801AA310` 行 268）
  - 默认值：X=0，**Y=0.3**（`1050253722`），**Z start=-20**（`-1046478848`）/ **Z end=+20**
- 索引 35–37：`centerX`, `centerY`, `centerZ`（`sub_1801AA310` 行 409）

---

## 3. ParamID 计算

```cpp
// VST3 ParamID = JUCE String::hashCode() & 0x7FFFFFFF
// hashCode: result = 31 * result + char （uint32 回绕）
// 汇编证据：sub_180041340 的 imul edi, 1Fh
```

**验证结果**：`verify_paramids` → 45 个 ParamID 全部匹配，顺序 0 误差。

---

## 4. 内部位置参数（不在 45 个宿主参数里）

| ID | 含义 | 同步 |
|---|---|---|
| `posX` / `posY` / `posZ` | 直角坐标位置 | 与 `azimuth`/`elevation`/`sourceDistance` 双向同步 |

详见 `docs/pseudocode/PARAM_SET_VALUE.md`。

---

## 5. 重建注意

1. **ParamID 必须逐位一致** —— 用 JUCE 的 hashCode 算法（`31*result + char`，uint32 回绕）再 `& 0x7FFFFFFF`
2. **注册顺序按上表** —— 不能按类型分组
3. **skew 语义**：`skew=1` 线性，`<1` 前段压缩，`>1` 前段拉伸
4. **`bypass` 是普通参数**（索引 1），不是 JUCE 特殊 bypass
5. **`sourceDistance` 上限 86.61，但实际有效范围是 [0, 50]**（`sub_18034C1B0` 的 scale 固定 50.0）
