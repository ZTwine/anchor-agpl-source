# M7 验证报告 · 真实 phonon binaural 接入 M6

**时间**：2026-12-13
**目标**：把真实 Steam Audio phonon binaural 渲染接进 M6，替换 `makeWetFallback` 假湿声。
**结论**：编译通过、单测 9/9（真实 SOFA 生效）、VST3 产物生成。`makeWetFallback` 保留为 phonon 不可用时的 fallback。

---

## 一、新增/修改文件

| 文件 | 状态 | 说明 |
|---|---|---|
| `src/phonon/BinauralRenderer.h/.cpp` | 新增 | 独立类，不依赖 JUCE；真实 phonon 立体声/单声道 binaural 渲染 |
| `src/shell/PluginProcessor.h/.cpp` | 修改 | dlopen 定位 + prepareToPlay 初始化 + processBlock 分块渲染 + profile 切换 |
| `plugin/CMakeLists.txt` | 修改 | 加入 BinauralRenderer.cpp（仍不链接 -lphonon） |
| `CMakeLists.txt` | 修改 | 新增 anchor_binaural 静态库 |
| `tests/CMakeLists.txt` | 修改 | 新增 test_binaural |
| `tests/test_binaural.cpp` | 新增 | 真实 phonon 单测（含 skip 逻辑） |
| `VERIFY_M7.md` | 新增 | 本报告 |

---

## 二、BinauralRenderer 实现要点（对齐 IDA 规格）

1. **deinterleaved buffer**：所有 IPLAudioBuffer 用栈上 `float[128]` + `float*` 指针数组，frameSize 固定 128（phonon.h:1275）。
2. **SOFA 加载**：3 个 profile 分别从 sofaDir 读 `cipic_124.sofa`/`sadie_d1.sofa`/`sadie_h12.sofa`，`session.load_hrtf(slot, data, size)`；失败回退 `load_builtin_hrtf`（volume=1.0 已在 Session 处理）。SOFA 字节常驻成员，避免指针悬空。
3. **DirectEffectParams**：`spatial::build_direct_params` 结果逐字段拷进 `IPLDirectEffectParams`（flags=3、距离律、空气吸收 3 波段）。
4. **IPLBinauralEffectParams**：复用一个 `bparams_`，只改 `direction`/`hrtf`/`spatialBlend`；interpolation=1(BILINEAR)、peakDelays=nullptr。
5. **立体声 4 步**：
   - Direct(2ch, numChannels=2) → dirL/dirR
   - 主 Binaural(dirL, rot(-θ), 1ch→2ch) → mainL/mainR
   - 反射 Binaural(dirR, rot(+θ), 1ch→2ch) → reflL/reflR
   - wetL=(reflL+mainL)*0.25, wetR=(reflR+mainR)*0.25
6. **yaw 旋转**：θ=((azSmooth*40)+8)*π/180；`rot(±θ): x'=x*cos(±θ)-z*sin(±θ), y=y, z'=z*cos(±θ)+x*sin(±θ)`。
7. **单声道**：Direct(1ch, numChannels=1) → 主 Binaural(无旋转, direction=(X,Y,Z), 1ch→2ch) → 各 ×0.5，无反射。
8. **profile 切换**：`setProfile` 重建反射 Binaural（复用当前 profile HRTF）。

> 独立 Direct effect：`stereoDirect_`/`monoDirect_` 显式设置 numChannels=2/1，不复用 Session 里默认 numChannels=0 的 directs_[slot]。

---

## 三、PluginProcessor 集成

- **`prepareToPlay`**：`dladdr` 定位插件 .so 目录 → 向上 16 级找 `build-phonon/src/core/libphonon.so`（dlopen）与 `steam-audio-4.8.1/core/data/hrtf`（SOFA）；找不到则用工作目录绝对路径 fallback。渲染器初始化失败 → reset，走 fallback。全程 try/catch 保护音频线程。
- **`processBlock`**：
  - hrtfProfile 变化 → `renderer_->setProfile`（跨块持久 lastProfile_）。
  - 源方向归一化：srcX/Y/Z ÷ distance。
  - azimuthSmooth：M6 无平滑状态，固定 0（复刻原版常见 v61=0 → θ≈8° 路径）。
  - 按 128 样本分块：整块直接渲染，尾块补零。
  - `renderer_->ready()` 为真走 phonon，否则 `makeWetFallback`（保留）。
- **`#if ANCHOR_ENABLE_PHONON`**（默认 1）：设为 0 可整体关闭，隔离任何 JUCE/phonon.h 冲突，退化回 M6 行为。

---

## 四、实测结果

### 单测 `test_binaural`（工作目录 ANCHOR.vst3/）
```
【1 · dlopen + init】 frameSize=128 profile=0 builtinFallback=0
【2 · renderStereo 冲激】 peakL=0.057418 peakR=0.147144 |L-R|=2.215111  ✓
【3 · renderMono 冲激】   peakL=0.066001 peakR=0.376635 |L-R|=3.159013  ✓
【4 · 旋转 az 0 vs 0.75】 sum|a-b|=1.280293  ✓
══════════════════════════════════ 通过 9 · 失败 0
```
- `builtinFallback=0` ⇒ 真实 SOFA（cipic_124.sofa）加载成功，HRTF 生效（左右差异显著）。
- 冲激响应左右峰值差异明显，证明 HRTF 双耳渲染生效（非静音、非相同）。

### VST3 编译
```
cmake -S plugin -B plugin/build -DCMAKE_BUILD_TYPE=Release
cmake --build plugin/build -j$(nproc)
→ Built target ANCHOR_VST3 [100%]
产物: plugin/build/ANCHOR_artefacts/Release/VST3/ANCHOR.vst3/Contents/x86_64-linux/ANCHOR.so (6.98 MB)
```
- `readelf -d` 无 `DT_NEEDED libphonon` ⇒ 保持 dlopen，未链接 -lphonon（与原版一致）。
- 运行时路径验证：从插件深层目录向上 9 级可达 ANCHOR.vst3 根（libphonon.so/SOFA 所在），16 级上限充足。

---

## 五、已知限制

1. **azimuthSmooth 未接入平滑状态**：M6 无 v61 等价状态，固定 0 → θ≈8°。原版动态 8°~48° 的方位角平滑路径未在 M7 复刻（需 M8 补 HostParams 平滑状态）。
2. **反射路径为同 HRTF 的双耳渲染**：原版反射 Binaural 复用 profile HRTF，M7 一致；但真实房间反射（early reflections/reverb）未接入，25% 混合仅为两路 binaural。
3. **frameSize 固定 128**：宿主 block 非 128 时逐 128 分块，尾块补零，会有极短边界不连续（可接受）。
4. **volume=1.0**：已在 M1 Session 处理，M7 未改动。
5. **运行期 dlopen 依赖部署**：正式分发需把 libphonon.so 与 hrtfs/ 放到插件目录或其上级；开发期靠绝对路径 fallback。单测环境两者齐备，故无 skip。
