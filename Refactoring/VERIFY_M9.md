# M9 卡顿修复验证报告

**时间**：2026-12-16
**目标**：修掉用户确认的「界面发涩 + 整体不流畅」，不改 DSP 公式、不改 45 参数 ID/顺序、不改 APVTS 根节点 `WONDRIFT`、不改状态格式。
**结论**：A–D + F 全部落地，主测试 11/11 + 新增处理器测试 27/27 通过，VST3 重编译并同步 `dist/`。

---

## 一、改动清单

| 项 | 文件 | 改动 |
|---|---|---|
| A 参数真实值 | `src/shell/PluginProcessor.cpp` | `param()` 从 `getParameter(id)->getValue()`（归一化 0..1）改为 `getRawParameterValue(id)->load(relaxed)`（反归一化真实工程值） |
| B 实时零分配 | `src/shell/PluginProcessor.h/.cpp` | 新增成员 `wetL_`/`wetR_`；`prepareToPlay` 预分配 `max(samplesPerBlock, 4096)`；`processBlock` 去掉每块 `juce::AudioBuffer<float> wet(2, n)` 堆分配；去掉 `tmpL/tmpR` 的无用清零 |
| C UI 跟手 | `src/shell/PluginEditor.cpp` | `setFromMouse`/`mouseWheelMove` 写回前做阈值去抖（az 0.01° / dist 0.001m / el 0.01°）；去掉写回后的重复 `refreshFromParams()`，改为直接更新缓存 + 一次 `repaint()` |
| D profile 切换 | `src/phonon/Phonon.h/.cpp`、`src/phonon/BinauralRenderer.cpp` | `Session` 从 1 个反射 Binaural 改为 3 槽 `reflection_[3]`，init 时为每个已加载 profile 各建一次；`setProfile` 只切 `profile_`，不再 Create/Release；无效 profile 保持旧值；立体声渲染改用 `reflectionBinauralFor(profile_)` |
| F 测试 | `tests/test_binaural.cpp` | 新增第 5 组：profile 0/1/2 切换、越界 clamp、profile 1 渲染非静音且左右有差异 |
| F 测试 | `tests/test_processor_params.cpp`（新增） | 27 项：默认真实值、写真实值读回、bool 映射、空缓冲、冲激、超长块 |
| F 构建 | `plugin/CMakeLists.txt` | 新增 `test_processor_params` 目标（链接 `ANCHOR` + JUCE），挂到 ctest |

---

## 二、参数语义修正（核心 bug）

旧实现：`AudioProcessorParameter::getValue()` 在 JUCE 中返回 **0..1 归一化值**
（`AudioParameterFloat::getValue()` = `convertTo0to1(value)`，choice 同理）。
导致 `HostParams` 中 azimuth 被当成 0..1 度、sourceDistance 被当成 0..1 米、output dB 被当成 0..1、choice 索引被压成 0/0.5/1。

修正后实测（`test_processor_params`）：

| 参数 | 默认读回 | 写入真实值 | 读回 |
|---|---|---|---|
| sourceDistance | 1.0（旧 ≈0.09） | 10.0 | 10.0 |
| azimuth | 0.0 | 90.0 | 90.0 |
| elevation | 0.0 | 30.0 | 30.0 |
| output | 0.0 | -6.0 | -6.0 |
| radius | 3.0（旧 ≈0.05） | 12.5 | 12.5 |
| duration | 8.0 | 2.5 | 2.5 |
| hrtfProfile (choice) | 0.0 | 2.0 | 2.0 |
| motion (choice) | 0.0 | 1.0 | 1.0 |
| bypass (bool) | 0.0 | 1.0 | 1.0 |

---

## 三、验证结果（亲自跑）

```
ctest --test-dir Refactoring/build          → 11/11 全过
ctest --test-dir Refactoring/plugin/build   → 1/1 (processor_params 27 项) 全过
test_binaural                               → 18 通过 · 0 失败
  profile1 peakL=0.003853 peakR=0.200064 |L-R|=0.649998
```

构建产物：

```
dist/ANCHOR.vst3/Contents/x86_64-linux/ANCHOR.so
  size 7180024
  md5  55ca79000b92baaedbbd5a7ee8f1256d
Refactoring/plugin/build/ANCHOR_artefacts/Release/VST3/.../ANCHOR.so
  md5  55ca79000b92baaedbbd5a7ee8f1256d   （与 dist 一致）
ldd → 无 libphonon 链接依赖（dlopen 保持）
nm -D → GetPluginFactory 导出存在
```

---

## 四、约束核对

- 未改 DSP 公式/常量位模式；未改 `kParamNames[0..44]` 顺序；未改 APVTS 根 `WONDRIFT`；未改状态格式
- 未加 `-ffast-math`，保持 `-fno-fast-math -ffp-contract=off`
- 未链接 `-lphonon`
- 临时文件未用 `/tmp`

---

## 五、未做 / 后续

1. **E 打开阶段预加载异步化**：`prepareToPlay` 仍同步读取 3 个 SOFA（约 47MB）并建 3 套 HRTF；按计划 E 为可选项，本次未做。若用户反馈“打开工程卡几秒”，下一轮再做异步预加载（注意音频线程不做文件 IO）。
2. **未在真实 DAW 中带 GUI 实测手感**：本机无宿主 GUI 会话，只做了进程内测试 + 编译产物验证；需用户打开宿主确认“发涩/卡”是否消失。
3. 新增的 6 个未提交改动 + 1 个新测试文件保持未 commit 状态（按约定不主动 commit/push）。
