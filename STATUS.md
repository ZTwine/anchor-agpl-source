# ANCHOR 逆向项目 — 状态快照

**最后更新**：2026-12-13 18:15（M7 收官）
**工作目录**：`.`

---

## ⭐⭐⭐ 最新状态（2026-12-13）—— 逆向 + 重建全部收官

### 一句话

ANCHOR 1.0.0 **逆向 100% 完成**（759 函数 / 489,649 字节 / 68 公式），
并按逆向结果**重建出可编译的 Linux VST3**（M0–M7 八模块），
接有**真实 Steam Audio HRTF 双耳渲染**。

### 重构成果（`Refactoring/`）

| 模块 | 内容 | 验证 |
|---|---|---|
| M0 dsp | 距离律/空气吸收/软削波/坐标/梳状/biquad | 118 项 |
| M1 phonon | dlopen 13 函数 + Context/HRTF/Effect | 59 项 |
| M2 snapshot | 350-float 快照 + init 25 项 | 91 项 |
| M3 motion | 9 轨迹 + 相位推进 + 录制 + DP 简化 | 128 项 |
| M4 spatial | DirectEffect 44B + 立体声旋转 + 25% 混合 | 34 项 |
| M5 engine | 输出链（交叉淡入/软削波/RMS/ducking/mono）| 38 项 |
| M6 shell | JUCE 插件壳 + 45 参数 + WONDRIFT 状态 | 190 项 |
| M7 phonon 接线 | 真实 SOFA HRTF + 主/反射双 Binaural | 9 项 |
| M8 全中文 UI | 45 参数全绑定 + 俯视图 + 10 中文页签 | 静态核对 |

**合计 667 项测试，`ctest` 11/11 全过。M8 UI：45 参数全绑定，0 遗漏/0 重复。**

### 可编译产物

```
Refactoring/plugin/build/ANCHOR_artefacts/Release/VST3/ANCHOR.vst3/
  Contents/x86_64-linux/ANCHOR.so  6.7MB
  moduleinfo: ANCHOR / 1.0.0 / CROSSAXIS / Fx|Fx Spatial / VST3.8.0
  DT_NEEDED 无 libphonon（保持 dlopen，与原版一致）
```

真实 HRTF 生效：`test_binaural` 冲激 peakL=0.057 / peakR=0.147，builtinFallback=0。

### 剩余（非逆向轮）

1. ~~UI~~ ✅ 已完成全中文 UI（M8，见 `Refactoring/VERIFY_M8.md`）
2. **音频对拍** —— Wine 跑原版拿基准逐样本对比（终验，尚未做）
3. 可选：`azimuthSmooth` 动态化（当前固定 θ≈8°，原版 8°~48°）

### 关键记录

- 累计修正 45 个逆向发现（D-001~D-045），见 `docs/FINDINGS.md`
- 每轮验证报告 `Refactoring/VERIFY_M0.md` ~ `VERIFY_M7.md`
- 原版违反 AGPL 的事实 + 本仓库正当性见 `WHY_THIS_REPO.md`

---

## 一句话总结

CROSSAXIS ANCHOR 1.0.0（VST3 空间定位插件，JUCE 9.0.4 + Steam Audio 4.8.1）
**逆向已完成 DSP 全链路 + UI 三维几何**，Linux 原生 **phonon 已编译成功并通过冒烟测试**。

---

## 现在有什么

### 可直接用

| 东西 | 位置 | 说明 |
|---|---|---|
| **逆向交接文档** | `agent.md` | 3016 行 / 15 章，全部结论有二进制或源码依据 |
| **⭐ 伪代码资料库** | `docs/` | **68 个函数伪代码 + 13 个反汇编 + 5 份深度解析**（2 MB） |
| **⭐ Linux VST3 插件** | `linux/build/ANCHOR_artefacts/Release/VST3/ANCHOR.vst3` | **6.8 MB ELF，45 参数全验证，phonon 动态加载通过** |
| **Linux phonon** | `build-phonon/src/core/libphonon.so` | 6.9 MB，216 个 IPL 符号导出 |
| **冒烟测试** | `test-phonon-smoke.cpp` | `./build-phonon/test-phonon-smoke` → ALL PASS |
| **依赖布局** | `steam-audio-4.8.1/core/deps/` | flatbuffers / mysofa / pffft / zlib 全就位 |
| **HRTF 数据** | `steam-audio-4.8.1/core/data/hrtf/` | 与原版二进制**字节级一致** |

### 逆向完成度

| 模块 | 完成度 | 章节 |
|---|---|---|
| 插件身份 / 元数据 / JUCE 桥接 | 100% | §0 §13 |
| 38 个宿主参数（ID/范围/默认值） | 100% | §4 |
| VST3 ParamID 算法 | 100% | §13.3 |
| 距离律 / 空气吸收 / 双耳渲染 | 100% | §3.4 |
| 空间宏（3 频段 × 3 条梳状早期反射） | 100% | §3.5 |
| 8 种运动轨迹数学 | 100%（汇编级验证） | §3.7 |
| 立体声处理（±8° / 等权合并 / monoMonitor） | 100% | §3.9 |
| **参数快照链** | **33 项确认 + 参数指针表全齐** | docs/SNAPSHOT_BYTE_MAP.md |
| **距离律 + 空气吸收** | **100%（实测验证）** | docs/DIRECT_EFFECT_PARAMS.md |
| **立体声路径** | **100%** | docs/STEREO_PATH_FULL.md |
| **声源位置更新链** | **100%** | docs/SOURCE_POSITION.md |
| ~~Linux VST3 骨架~~ | **已剔除**（架构有误，改用 Rust 重构） | — |
| 预设文件格式（JSON+Base64+XML） | 100% | §5.2 |
| **UI 三维几何**（投影/相机/拾取/旋转缩放） | **100%** | §7.0 |
| AGPL 违规证据链 | 6 条硬证据 | §9.2 |

---

## 今天最大的两个突破

### 1. Linux 原生 phonon 编译成功

`libphonon.so` 6.9 MB，216 个符号，ANCHOR 需要的 13 个 API 全部齐全。
冒烟测试验证：3 个 SOFA 从内存加载、双耳渲染、空气吸收数值与理论公式**精确吻合**。

### 2. UI 三维视图完整还原

```c
tanHalfFov = tanf(0.48f);              // 垂直 FOV ≈ 55°
focal = (H/2) / tanHalfFov;
scale = focal * zoom / (dist - dFwd);

forward = (cosEl*sinAz,  sinEl,  cosEl*cosAz);
up      = (-sinEl*sinAz, cosEl, -sinEl*cosAz);
right   = (cosAz,       0,      -sinAz);
```

相机 76 字节结构体、默认 az=30°/el=30°/dist=10/zoom=1、
正交视图 pxPerUnit 公式、屏幕距离拾取（9px / 10px / 16px）、
旋转灵敏度（0.008 / 0.006 rad/px）、滚轮指数缩放 —— **全部有数**。

---

## 明天从哪开始

### 1. 恢复环境（30 秒）

```bash
cd .
./build-phonon/test-phonon-smoke      # 应输出 ALL PASS
```

### 2. IDA 数据库

关机会话失效，重开：

```
mcp__ida__open_database  path=Contents/x86_64-win/ANCHOR.vst3
```

IDB 在 IDA 侧有缓存，重开会自动复用（17238 个函数已分析完）。

### 3. 优先级任务

| # | 任务 | 卡在哪 | 预计 |
|---|---|---|---|
| 1 | **建 JUCE Linux 工程骨架** + 38 参数 1:1 移植 | 无阻塞 | 1 天 |
| 2 | DSP 实现（距离律 → 空间宏 → 运动模型 → 立体声） | 依赖 1 | 3 天 |
| 3 | **Wine 跑原版 + 逐样本对拍** | 依赖 2 | 2 天 |
| 4 | 补参数快照剩余 290 项 | 无 | 1 天 |
| 5 | UI 实现（3D 视图 + 轨迹编辑 + 预设浏览器） | §7.0 已够 | 5 天 |
| 6 | 打包 + AGPL 合规发布 | 全部 | 1 天 |

---

## 踩坑备忘（省时间）

```bash
# GitHub 不通 → Gitee 镜像
git clone --depth 1 --branch v24.3.25 https://gitee.com/mirrors/flatbuffers.git

# phonon 编译：AVX 必须关（-fabi-version=6 + constexpr std::future 在 GCC 13 炸）
cmake -S steam-audio-4.8.1/core -B build-phonon -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON \
  -DSTEAMAUDIO_ENABLE_AVX=OFF \
  -DSTEAMAUDIO_ENABLE_EMBREE=OFF -DSTEAMAUDIO_ENABLE_RADEONRAYS=OFF \
  -DSTEAMAUDIO_ENABLE_TRUEAUDIONEXT=OFF -DSTEAMAUDIO_ENABLE_IPP=OFF \
  -DSTEAMAUDIO_ENABLE_FFTS=OFF \
  -DSTEAMAUDIO_BUILD_TESTS=OFF -DSTEAMAUDIO_BUILD_BENCHMARKS=OFF \
  -DSTEAMAUDIO_BUILD_SAMPLES=OFF -DSTEAMAUDIO_BUILD_ITESTS=OFF -DSTEAMAUDIO_BUILD_DOCS=OFF
cmake --build build-phonon -j$(nproc)

# 静态库必须 PIC
cmake -S libmysofa -B build-pic -DCMAKE_C_FLAGS="-fPIC" -DCMAKE_CXX_FLAGS="-fPIC" ...
cmake -S pffft    -B build-pic -DCMAKE_C_FLAGS="-fPIC" -DCMAKE_CXX_FLAGS="-fPIC" ...
```

JUCE Linux 还需要：`apt install libasound2-dev libfreetype6-dev libgl1-mesa-dev`

**Steam Audio API 备忘**（4.8.1，与旧文档有出入）：

```c
iplContextCreate(IPLContextSettings*, IPLContext*)     // 结构体形式
  ctxSettings.version = STEAMAUDIO_VERSION;
  ctxSettings.simdLevel = IPL_SIMDLEVEL_AVX2;
iplHRTFCreate(ctx, IPLAudioSettings*, IPLHRTFSettings*, IPLHRTF*)
  audioSettings.samplingRate = 48000;   // ← samplingRate
IPLAudioBuffer 是结构体 {numChannels, numSamples, float** data}
  iplAudioBufferAllocate(ctx, ch, samples, &buf)
  iplAudioBufferFree(ctx, &buf)
iplBinauralEffectApply 返回"是否有尾音"，比 IPL_AUDIOEFFECTSTATE_TAILCOMPLETE
IPLVector3 是结构体 {x,y,z}
BinauralEffect 输出 2 声道（双耳），输入可 1 声道
```

---

## 今天（12-04）的新发现

### 1. `docs/` 资料库建好了

| 内容 | 数量 |
|---|---|
| 伪代码（按模块分 6 个目录） | **68 个** |
| 反汇编（核心函数） | **13 个** |
| 手写深度解析 | **5 份**（940 行） |
| 导出脚本 | 1 个（可重复运行） |

### 2. 三个重大修正

| 项 | 之前 | 现在 |
|---|---|---|
| `sub_1801A8B30` | 以为是"球坐标→直角坐标" | **实为 `clamp3(x,-50,50)` + NaN→-50** |
| `v44/v45/v46` | 以为是 X/Y/Z | **实为 Z/Y/X**（编号与分量顺序相反） |
| `v153[13..15]` | 以为是"方向向量" | **是源位置的直角坐标 XYZ 输入** |

### 3. 空气吸收的 `log1p×6` 技巧已实测验证

```c
fakeDist = log1pf(fmaxf(d - 1.0f, 0.0f)) * 6.0f;
```

| d | fakeDist | band2（高频） |
|---|---|---|
| 5 | 9.657 | **0.838827** |
| 10 | 13.816 | **0.777678** |
| 100 | 27.631 | **0.604784** |

与文档预测**完全吻合**。

### 4. 逐函数核对结果

| 函数 | 结果 |
|---|---|
| `easing`（4 种模式） | ✅ |
| `beatsPerCycle`（两段分支） | ✅ |
| `spaceMacro_to_9params`（12 个公式） | ✅ |
| 距离律（两段式） | ✅ |
| 空气吸收（log1p×6） | ✅ |

---

## 12-04 深夜 23:15：⭐ 发现输出链路搞错了

### 最重要的发现

**`sub_180409310`（processBlock）不写宿主输出！**

```
sub_180403C10（逐样本循环，真正的输出链路）
  ├─ 写 a1+46252 / a1+46764（输入环形缓冲）
  ├─ 每 128 样本调 sub_180409100 → sub_180409310
  │     └─ 只填 a1+45228 / a1+45740（湿信号）
  └─ 行 379-383 读 45228/45740 湿信号，与干信号混合 → 写回宿主输出
```

**我上一轮按 `sub_180409310` 行 636-776 实现的 autoGain/干湿混合，大部分是死代码**：

| 索引 | 我以为 | 实际 |
|---|---|---|
| `v153[316]` | extent | **恒为 0**（行 389 覆盖） |
| `v153[319]` | extent | **恒为 0**（行 390） |
| `v153[322]` | wet 干湿比 | **恒为 1.0f** → `if (< 1.0)` 恒假 |

### 本轮纠正的错误

| # | 项 | 之前理解 | 实际 |
|---|---|---|---|
| 1 | 展开角 | 固定 ±8° | **8° + 40°×归一化方位角**（8~48°） |
| 2 | 行 541-578 | 双抽头 IIR 平滑 | **25% 交叉混合**（反射→湿信号） |
| 3 | `a1+45228` | 干声直达矩阵 | **湿信号**（Binaural 输出） |
| 4 | 反射 HRTF | 8 组 | **1 组**（`a1+6344`） |
| 5 | autoGain | 响度补偿 `powf(d,0.18)*2.8` | **`sqrt(outRMS/inRMS)`** |
| 6 | 干湿混合位置 | `sub_180409310` 行 730 | **`sub_180403C10` 行 471** |

### 真正的 autoGain 算法（`sub_180403C10` 行 443-470）

```c
目标 = sqrt(输出功率 / 输入功率)        // 每 128 采样
钳位 = clamp(目标, 0.001, 32.0)
遗忘 = -expm1(-128 / (0.2 * sr))
wet += (目标 - wet) * 遗忘              // 写入 a1+44112
```

### 新发现的 DSP 环节

| 环节 | 位置 | 参数 |
|---|---|---|
| **软削波** | 行 396-420 | tanh，阈值 0.95，宽度 0.05 |
| **ducking ×2** | 行 473-518 | 速率默认 0.001 |
| **monoMonitor 混合** | 行 519-539 | `(L+R)/2`，20ms 平滑 |
| **增益交叉淡入** | 行 376-395 | wet 系数 a1+47524 |
| **输出增益包络** | 行 392-395 | a1+43896，20ms |
| **autoGain 斜坡** | 行 345-375 | 步长 `1/(sr*0.02)`，armed 机制 |
| **遥测统计** | 行 540-543 | `sub_180404A40`（峰值）+ `sub_180404D50`（频谱） |

### ⭐⭐ 关键架构发现（必须记住）

**processBlock 不写宿主输出！**

```
sub_180403C10（宿主线程，逐样本，真正的输出链路）
  ├─ 写 a1+46252 / a1+46764（输入环形缓冲，128 帧）
  ├─ 每 128 样本调 sub_180409100 → sub_180409310
  │     └─ 只填 a1+45228 / a1+45740（湿信号）
  └─ 行 379-383 读 45228/45740 湿信号，与干信号混合 → 写回宿主输出
```

**`a1+45228` / `a1+45740` 的 5 次写入**：
1. Binaural 输出（行 512 立体声 / 589 单声道）
2. 25% 交叉混合（行 541-578，仅立体声）—— 反射 HRTF 混入
3. ×0.5（行 594-611，仅单声道）
4. autoGain 逐样本乘增益（行 640-729）
5. 干湿混合（行 736-774）：`45228[i] = w*45228[i] + (1-w)*46252[i]`

**`a1+45228` 的 2 次读取**：
1. 空间宏（行 613）：早期反射加回
2. 宿主线程（`sub_180403C10` 行 379-383）：作为湿信号输出

### ⭐⭐⭐ 指令级验证的 4 个关键发现

**1. `extent` 是死参数 —— Stereo Preserve 恒定 ±8°**

`sub_1801ABC20` 行 217 写入 extent，行 390 **无条件清零**。
指令级验证：`0x1801abfb6` → `0x1801ac5ee` 之间无任何前向跳转能跳过清零点。

| 索引 | 语义 | 实际值 |
|---|---|---|
| `v153[316]` | extent | **恒 0** |
| `v153[318]` | 从未被写 | **恒 0** |
| `v153[319]` | 被行 391 清零 | **恒 0** |
| `v153[321]` | 从未被写 | **恒 0** |
| `v153[322]` | effectStrength | 被行 389 覆写为 **1.0f** |

⇒ 行 489 旋转角**恒为 8°**；行 493-505 / 519-531 的 extent Y 展开**是死代码**。

**2. sourceMode 换路有「一拍延迟」**

行 160 `BYTE1(v153[12]) = v5`（v5 = **上一块**的 sourceMode），
而行 471 选路读的正是这个被覆写的值 ⇒ **本块改 sourceMode，下一块才换路**。

**3. `a1+47544` 只在 armed 时才衰减**

`a1+47560`（armed）只在行 168（HRTF profile 变更）置 257。
行 366-375 的衰减量被 `if (v67 != 0)` 门控 ⇒ **未 armed 时完全不衰减**。
这是「HRTF 切换后的湿声淡出」，不是常驻自动增益。

真正的常驻 autoGain 在行 443-470：`sqrt(outRMS/inRMS)` → 写 `a1+44112`。

**4. 快照内嵌时间累加器**

`sub_180403C10` 行 562 每 128 帧往**快照字节 1336 的 double** 累加采样计数（换算成秒）。
开关是字节 1329（tempo 有效）。

### 三个 BinauralEffect 的角色

| 句柄 | 角色 |
|---|---|
| `a1+44056` | HRTF 数据集（不是效果） |
| `a1+44064` | 主 Binaural（立体声左耳 / 单声道） |
| `a1+6344` | 第二 Binaural（立体声右耳，8 槽池的第 0 槽，stride 34968） |
| `a1+44072` | 单声道 DirectEffect |
| `a1+42472` | 立体声 DirectEffect |

**`a1+47556` = 未使用的 8 字节保留槽**（全 `.text` 只有 1 处初始化引用）。

### 本轮新增文档（3012 + 698 = 3710 行）

| 文件 | 行数 | 内容 |
|---|---|---|
| `AUDIOCALLBACK_FULL.md` | 461 | ⭐ `sub_180403C10` 完整链路 |
| `STEREO_PATH_FULL.md` | 297 | ⭐ 立体声路径完整（修正 6 处） |
| `PROCESSBLOCK_FULL.md` | 535 | `sub_180409310` 数据流 |
| `MOTION_ADVANCE_FULL.md` | 288 | `sub_1804072E0` 7 参数 + 节拍同步 |
| `HOST_PROCESS.md` | 265 | `sub_1801ABC20` 快照构造 |
| `SNAPSHOT_BYTE_MAP.md` | 195 | ⭐ 字节级精确映射 |
| `SPHERICAL_TO_CARTESIAN.md` | 174 | ⭐ 真正的球坐标转换 |
| `UI_INTERFACE.md` | 383 | UI 开发接口（你要自己画 UI） |
| `ENGINE_OFFSETS.md` | 219 | ⭐ 引擎对象偏移完整表（120+ 项） |
| `THREE_BINAURAL_ROLES.md` | 199 | ⭐ 三个 Binaural 角色 + 六缓冲数据流 |
| `AUDIOCALLBACK_FULL.md` | 511 | ⭐ `sub_180403C10` 完整链路（含修正） |
| `STEREO_PATH_FULL.md` | 353 | ⭐ 立体声路径（指令级修正） |

---

## 12-13（上午）：选型定案 JUCE/C++17 + D-024 响度补偿翻案

**选型**：~~Rust~~ → **JUCE 9.0.4 / C++17**（`Refactoring/README.md`，未开工）。
理由：ParamID / ValueTree 状态 / 预设三样逐位兼容只有 JUCE 白送；
伪代码是 C++ 形态，写 C++ 是翻译不是重写。

**⭐ D-024：响度补偿是活代码（推翻"死代码"判定）**

`powf(d, 0.18000001)×2.8 clamp 4.0`（`a1+47476`）—— 门控 = autoGain 参数（快照字节 50），
**默认 true**（`sub_1801AA310` 行 348）。距离 1m 补偿 ×2.8，10m 封顶 ×4。
证据链 6 环全汇编核对，见 `FINDINGS.md` D-024。

**D-025：两套 autoGain 机制** —— 距离补偿（参数门控，乘湿声）vs
RMS 跟踪（恒活，`sqrt(outRMS/inRMS)`，减干声匹配用）。

**边写边验第一轮就兑现**：按旧文档跳过响度补偿 = 丢一个默认激活的 ×4 增益。

---

## 12-12（验证轮）：全部工作独立复核 + 推翻一处误判

**报告**：`docs/VERIFICATION_ROUND2.md`（157 行）

### 验证通过（9 项）

| # | 声明 | 结果 |
|---|---|---|
| 1 | 索引完整性 759↔759 | ✅ 0 缺失 0 孤儿 |
| 2 | 743/743 = 100% 覆盖 | ✅ 独立重跑调用图确认 |
| 3 | 16 个额外文件身份 | ✅ 早期手工补充，合理 |
| 4 | 混响 FDN 布局疑问 | ✅ 解掉（我算错：42 double = 336 B = 3×112 B） |
| 5 | `v153[339..348]` 死字段 | ✅ 零访问，成立 |
| 6 | 45 参数 + 顺序 | ✅ 45/45 逐位一致 |
| 7 | 反汇编 31 个 | ✅ |
| 8 | 环境 | ✅ ALL PASS |
| 9 | 深度解析计数 | ⚠️ 27→26（已修正） |

### ⭐⭐⭐ 推翻一处误判：`sub_180404D50` 不是混响

**判定演变**：频谱分析（错）→ 混响（错）→ ⭐ **三通道响度/电平表**

**决定性证据**：
1. init 无延迟缓冲分配（混响需 ~115 KB，不存在）
2. `10·log10(x) − 0.691` = **BS.1770 LUFS 标准偏置**
3. 30 槽 × 24 B RMS 滑动历史
4. −100 dB 无信号地板 + `20·log10` 峰值 dB

**结构**：3 输入 × 2 级联 biquad（K-weighting 同构）+ 100ms RMS + 插值峰值检测

**已修正**：`REVERB_INIT.md`（加 §8 更正）、`levelMeter.md`（重命名）、
`INDEX/ENGINE_OFFSETS/AUDIOCALLBACK` 标注。

**教训**：单看"像什么"连错两次；**必须找反证**（无延迟缓冲 ⇒ 不可能是混响）。

### 累计 9 次误判全部修正

clamp3 / 频谱→混响→计量（×2）/ v153[318] / 常量地址 / bandAtten /
v11+=42 / 8 槽池 / 预设表基址

### 唯一剩余开放项

**音频对拍**（需 Wine 跑原版拿基准输出，运行时验证）

---

## 12-12（补）：⭐ phonon.dll 缺口已关闭 —— 空气吸收完整解

**phonon.dll = Steam Audio 4.8.1（Apache 2.0 开源），源码在工作区，不用逆。**

三重交叉验证（`docs/pseudocode/AIR_ABSORPTION.md`）：
1. **源码**：`kDefaultCoefficients = {0.0002, 0.0017, 0.0182}`（`air_absorption.cpp:41`）
2. **原版 dll**：50.5 MB 扫 12 字节序列 → 1 处命中 `0x2BF3270` ✅
   （octave-band 版不存在 → 原版就是 3 带构建，与我们一致）
3. **实跑**：ANCHOR 真实调用方式（全零 DEFAULT 模型 + 假距离 `6·ln(d)`），
   7 个距离全部与闭式解一致 ✅

**⭐ 闭式解**（比原调用链更简洁，重实现可直接用）：
```
absorption[b] = d^(-6·c[b])    （d ≥ 1）
absorption[b] = 1.0            （d < 1，1 米内无吸收）
c = {0.0002, 0.0017, 0.0182}   → d^(-0.0012), d^(-0.0102), d^(-0.1092)
```

**位模式**：`0x3951B717` / `0x3ADED289` / `0x3C95182B`

---

## 12-12 深夜（暴力挖）：⭐ ANCHOR 私有代码 100% 覆盖

### 覆盖结果

| 指标 | 数值 |
|---|---|
| **ANCHOR 私有可达函数** | **743 个** |
| **已导出伪代码** | **743 / 743（100.0%）** |
| **覆盖机器码** | **489,649 / 489,649 字节（100.0%）** |
| **伪代码总行数** | **101,164 行** |
| **伪代码文件** | **763 个**（743 + 16 补充 + 4 归档） |
| **深度解析** | **26 个** |
| **反汇编** | **31 个** |

**方法**：从 74 个核心种子出发做完整调用图 BFS，
覆盖 ANCHOR 私有区间（`0x180190000-0x1801C0000` + `0x180300000-0x180420000`）
的全部可达函数 —— **待挖 0 个**。

### ⭐⭐⭐ 本轮发现的 5 个全新功能

**1. 混响系统（之前完全没发现）**

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_1804027E0` | 1659 B | 混响初始化（6 条 FDN + 4 相位 FIR 表） |
| `sub_180404D50` | 2287 B | ⭐ 混响处理（**之前误标为"频谱分析"**） |

架构：6 线 FDN（112 字节/条）+ 4 相位 × 16 抽头窗函数 sinc 插值
- 延迟线长度 = `lround(sr * 0.1)`
- 高频 shelving：`tan(5284.078578647628/sr)`，Q = 0.7071752369554196
- 低频 shelving：`tan(119.8061151453059/sr)`，Q = 0.5003270373238773
- FIR：Hann 窗 sinc，4 组偏移 0/0.25/0.5/0.75，归一化

**2. 轨迹录制系统（之前完全没发现）**

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_18034E420` | 3099 B | 录制主逻辑 |
| `sub_18034D790` | 2042 B | 位置写入 + 采样策略 |
| `sub_180406AA0` | 1691 B | Douglas-Peucker 简化 |
| `sub_180406150` | 1343 B | 偏离度计算 |

关键参数：
- 24 字节/样本，上限 4096，时间上限 120 秒
- **采样策略**：时间 ≥10 ms **或** 移动 >0.15 → 追加；否则 `last += (cur-last)*0.38` 平滑
- 简化：时间参数化 Douglas-Peucker，上限 64 节点

**3. 预设表（23 项完整数据）**

表基址 `0x180448610`，每项 64 字节：
- **18 个定位预设**（`position.*`，ID 0-31）：正前方/正左侧/正右侧/正后方/正上方/正下方 + 12 个 45° 组合
- **5 个空间预设**（`space.*`，ID 40-44）：贴耳/近场/房间/大厅/远方

**4. 隐藏参数 `posX` / `posY` / `posZ`**

不在 45 个宿主参数里 —— 内部直角坐标参数，
与 `azimuth`/`elevation`/`sourceDistance` **双向同步**。

**5. 直角 → 球坐标逆函数**

`sub_1801B07A0`（518 B）：
```c
az = atan2f(x, -z) * 57.29578f;      // ⭐ -z
el = atan2f(y, hypotf(x,z)) * 57.29578f;
r  = hypotf(hypotf(x,z), y);
```
与 18 个定位预设完全自洽 ✅

### 修正的 3 处错误

| # | 项 | 之前 | 实际 |
|---|---|---|---|
| 1 | `sub_180404D50` | 频谱/相关性分析器 | ⭐ **混响处理器** |
| 2 | `a1+8..680` | 每-source 空间化状态（112×11） | ⭐ **混响 FDN 延迟线**（112×6） |
| 3 | 空间预设表基址 | `0x180448A98`（"无代码引用"） | ⭐ `0x180448610`（被 `sub_18034B090` 引用） |

### 新增深度解析（6 个，1,398 行）

| 文件 | 行 | 内容 |
|---|---|---|
| `REVERB_INIT.md` | 369 | ⭐⭐ 混响初始化 + 处理 |
| `RECORDING.md` | 342 | ⭐⭐ 轨迹录制 + 采样策略 |
| `PATH_SIMPLIFY.md` | 202 | ⭐ Douglas-Peucker |
| `PARAM_SET_VALUE.md` | 191 | ⭐ posX/Y/Z + 参数写入 |
| `PRESET_TABLES.md` | 147 | ⭐ 23 项预设表 |
| `CARTESIAN_TO_SPHERICAL.md` | 147 | ⭐ 直角→球坐标 |

### 新增报告

| 文件 | 行 | 内容 |
|---|---|---|
| `docs/COVERAGE.md` | 210 | ⭐ 100% 覆盖报告 |
| `docs/pseudocode/INDEX.md` | 779 | 759 个函数索引 |

---

## 12-12 深夜（续）：验证覆盖 17/23 + 发现字段复用

### 新增验证（8 个函数）

| 函数 | 验证内容 | 结论 |
|---|---|---|
| `sub_1801A8C70` | 球坐标转换（145 行） | ✅ 公式正确 |
| `sub_1801A8B30` | clamp3（67 行） | ✅ ±50，NaN→-50 |
| `sub_18034C1B0` | 声源位置（27 行） | ⚠️ **发现 scale = 50.0 固定值** |
| `sub_180407E30` | 轨迹 case 3-9 | ✅ 全部公式正确 |
| `sub_1804072E0` | 运动状态机（435 行） | ⚠️ **发现字段复用** |

### ⭐⭐ 两个重要发现

**1. `sourceDistance` 的实际有效范围是 [0, 50]，不是 [0, 86.61]**

`sub_18034C1B0` 反汇编行 4：
```asm
movss xmm2, cs:dword_180449CAC   ; ⭐ scale = 50.0（固定常量！）
call  sub_1801A8C70
```
```c
maxDist = min(scale / unitLen, 86.61) = min(50.0/1.0, 86.61) = 50.0
r = clamp(sourceDistance, 0, maxDist)   // ⭐ 被限制到 50.0
```

**⇒ UI 滑块显示到 86.61，但超过 50.0 的值不产生额外效果。**

**2. 字节 1336 的双重语义（原版混淆设计）**

```
① sub_1801ABC20 行 562:  写入 tempo（BPM）
② sub_180403C10 行 561:  在 tempo 上累加采样秒数
③ sub_1804072E0 行 133:  当作 ppqPos 与 ppqRef 比较
```

**⇒ `hostTiming+0x28` = `tempo + 累计秒数`，被当相位参考值。**

**重实现建议**：先复现原版行为保证兼容性，但明确注释这个怪异点。

### 补充发现（文档未提的细节）

| 项 | 内容 |
|---|---|
| Linear reverse | `u = reverse ? 1.0 - t : t`（行 44-45） |
| Orbit z 取负 | 用 `xmmword_18042F5A0` = `(0.0,-0.0,0.0,-0.0)` 掩码 `xorps` |
| FigureEight | ⭐ 算出 `(x0,z0)` 后做**绕 Y 轴旋转**（行 277-284） |
| 立体声展开角 | 用 `× π ÷ 180`（两步），不是 `× 0.017453292` —— 差 1 ulp |
| 节拍同步容差 | `ppqRef - 0.001`（行 146），`blockSeconds*4` 且 `max(.,0.1)`（行 151-152） |
| 通用常量复用 | `0.45`/`0.25`/`8.0` 各被 20 个函数引用 |
| `v153[339..348]` | DSP 里无引用 —— 快照尾部未用区域 |

### `a2` 偏移 → 快照字节（17 项全部核对一致）

`sub_180407E30` 的 `a2` = `&v153[16]` = 快照字节 64：

| `a2+off` | 快照字节 | `v153` | 参数 |
|---|---|---|---|
| `+0x20` | 96 | `[24]` | radius |
| `+0x24` | 100 | `[25]` | motionHeight |
| `+0x2C` | 108 | `[27]` | closest |
| `+0x30` | 112 | `[28]` | startX |
| `+0x34` | 116 | `[29]` | startY（8 字节读高位） |
| `+0x38` | 120 | `[30]` | startZ |
| `+0x3C` | 124 | `[31]` | endX |
| `+0x40` | 128 | `[32]` | endY |
| `+0x44` | 132 | `[33]` | endZ |
| `+0x4C` | 140 | `[35]` | orbitStart |
| `+0x58` | 152 | `[38]` | 节点数 |
| `+0x84` | 196 | `[49]` | sweepEnd |
| `+0x88` | 200 | `[50]` | figureWidth |
| `+0x9C` | 220 | `[55]` | dirPhase |
| `+0xA4` | 228 | `[57]` | 节点数组 |

---

## 12-12 深夜：核心逆向结论独立验证

### 方法（3 层，不信任之前的推导）

| 层 | 方法 | 用途 |
|---|---|---|
| L1 | `ida_bytes.get_bytes()` 原始字节 | 常量位模式（绕开十进制近似） |
| L2 | `get_disassembly()` 逐指令 | 公式与运算顺序（绕开伪代码优化） |
| L3 | `FlowChart()` + BFS 可达性 | 控制流必经性（验证"恒为 X"） |

### ⭐ 验证发现的 4 处错误（已全部修正）

| # | 项 | 之前 | 实际 | 影响 |
|---|---|---|---|---|
| 1 | `v153[318]`（字节1272） | "从未被写，恒 0" | **恒 1.0f** | 轨迹缩放（若为 0 则轨迹全清零） |
| 2 | 空间宏 0.16 / 0.10 | 地址对调 | `0x180496C40`=0.16 / `0x180439B54`=0.10 | 标注错误（公式对） |
| 3 | 空间宏 `a1+32..40` | `bandAtten[3]` | **延迟值平滑状态** | 状态结构 |
| 4 | `initSnapshot` 行 64 | 漏读 8 字节写 | `*(u64*)(a1+1272) = 1.0f` | 导致错误 1 |

### CFG 验证的控制流结论

**`extent` 恒为 0** —— 图分析确认：
- 写入块 #33（距离 8）→ 清零块 #65（距离 19），清零在后
- 写入块**不经清零块无法到达出口** ✅
- 清零块的两个后继**不能回到清零块**（非循环）✅

**`v153[322]` 恒为 1.0f** —— 图分析 + 链路追踪：
```
sub_1801ABC20 Src(字节1288=1.0f)
  → sub_180403C10 Src参数（只读）
    → memcpy v139
      → sub_180409100 a2（只写 a2[36]）
        → a1+42480
          → sub_180409310 读 v153[322] = 1.0f
```

### 复核的核心函数（9 个，42 条公式全部正确）

| 函数 | 验证内容 |
|---|---|
| `sub_1801ABC20` | 快照构造 + 恒定值写入 |
| `sub_1801A6350` | 快照初值（发现 8 字节写） |
| `sub_1804025E0` | 空间宏 12 参数（76 行完整反汇编） |
| `sub_180408B30` | 梳状滤波主循环（行 200-287） |
| `sub_180407DA0` | easing 4 种模式 |
| `sub_180408A30` | beatsPerCycle 两段分支 |
| `sub_180407E30` | Linear / Orbit 公式 |
| `sub_180409310` | 立体声展开角 |
| `sub_180403C10` | 软削波 + autoGain |

### ⭐ 补充 47 个常量的精确位模式

**Hex-Rays 的十进制是近似值，bit-exact 重实现必须用位模式。**

例：
| 常量 | 文档旧值 | 精确位模式 | 实际值 |
|---|---|---|---|
| 软削波阈值 | `0.94999999` | `0x3F733333` | `0.949999988079071` |
| 软削波宽度 | `0.050000001` | `0x3D4CCCCD` | `0.05000000074505806` |
| autoGain 下限 | `0.001` | `0x3A83126F` | `0.0010000000474974513` |

完整表见 `docs/pseudocode/DSP_CONSTANT_AUDIT.md` 末尾。

### 新增文档

| 文件 | 行 | 内容 |
|---|---|---|
| `docs/VERIFICATION.md` | 506 | ⭐ 验证报告（方法 + 4 处错误 + 42 条公式） |

### 关键补充发现

1. **Linear 的 reverse 处理**：`u = reverse ? 1.0 - t : t`（之前文档未明确）
2. **Orbit 的 z 取负**：用 `xmmword_18042F5A0` = `(0.0,-0.0,0.0,-0.0)` 掩码 `xorps`
3. **立体声展开角用两步运算**：`× π ÷ 180`（不是 `× 0.017453292`）—— 差 1 ulp
4. **通用常量复用**：`0.45` / `0.25` / `8.0` 各被 20 个函数引用（空间宏与立体声共用）
5. **`v153[339..348]` 在 DSP 里无引用** —— 快照尾部未用区域

---

## 12-12：补齐 21 个遗漏函数 + 攻克 5 个未确认项

### 伪代码覆盖：67 → 88 个函数

补齐了文档引用过但没存伪代码的 21 个关键函数：

| 模块 | 新增 |
|---|---|
| engine | `engineInit` `initSnapshot` `resetToDefaults` `diagLog` `hrtfTeardown` `rebuildSpatialContext` |
| dsp | `spherical_to_cartesian` `getSourcePos` `softClipHelper` `peakStats` `spectrumAnalysis` |
| preset | `setStateInformation` `write_MOTION_PATH` `write_POSITION_AB` `spatialV4_migrator` |
| ui | `layoutThreeViews` `minSize` `registerControl` `createGroup` `drawTextLabel` |

**反汇编**：13 → **31 个**（补齐 18 个核心函数）

### ⭐ 核心 DSP 链路覆盖度 23/23

```
host_process → audioCallback → snapshot_commit → processBlock
  → motion_advance → trajectory_eval → compose3D → customPath_eval
  → spaceMacro_comb → spaceMacro_12params
  → easing / beatsPerCycle / spherical_to_cart / clamp3 / getSourcePos
  → softClipHelper / peakStats
  → audioEngineInit / engineInit / prepare / spaceStateInit
  → rebuildSpatialContext / hrtfTeardown
```

### 攻克 5 个未确认项

| # | 项 | 结论 |
|---|---|---|
| 1 | `out[9..11]`（12000/8000/5000）用途 | ⭐ **右声道延迟的 expm1 系数**（频率 → 低通系数），不是滤波频率 |
| 2 | `a1+39720` 下游消费者 | ⭐ **死缓冲**（只有 1 处 init + 1 处写，无读取） |
| 3 | `spacePreset → spaceAmount` 映射 | ⭐ 5 档数据表在 `0x180448A98`，但**全库无代码引用**（运行时构建） |
| 4 | `v29` 平滑系数来源 | ⭐ `clamp(v153[321], 0, 1)`，NaN → 0 |
| 5 | `v153[321]` 是否恒 0 | ⭐ **初值 1.0f**（`initSnapshot:66`）→ 第一段位置平滑是**死代码** |

### 修正 2 处误读

| 项 | 之前 | 实际 |
|---|---|---|
| 反射 HRTF | 8 槽池 | **只有 1 个槽**（`6344 + 34968 = 41312` 循环只迭代 1 次） |
| `a1+41312` | 池槽 1 | **运动 DSP 状态块** |

### 新增文档（5 个，970 行）

| 文件 | 行 | 内容 |
|---|---|---|
| `CUSTOM_PATH.md` | 228 | ⭐ 自定义路径插值（末段 15% 闭环 smoothstep） |
| `TELEMETRY_AND_LAYOUT.md` | 220 | 遥测统计 + 三视图排版 |
| `SPACE_PRESET.md` | 152 | 5 档空间预设数据表 |
| `SNAPSHOT_BYTE_MAP.md` | 235 | 字节级精确映射（扩充） |
| `SOURCE_POSITION.md` | 267 | 位置更新链（扩充） |

### 文档整理

- 4 个旧版文档归档到 `_superseded/`（加显著警告）
- 修正 16 个文件的旧版引用
- 重写 `pseudocode/README.md`（131 行，含关键结论速查）

### 磁盘清理

清理可重建的构建产物（pffft/libmysofa/linux/juce），释放 **1 GB**。

---

## 12-04 深夜：参数/状态/空间宏全部对齐

### 三个关键验证通过

| 项 | 结果 |
|---|---|
| **ParamID** | 45 个**全部匹配**（原版汇编 `imul edi, 1Fh` = ×31 确认） |
| **参数顺序** | **0 错误 / 45**（按原版注册顺序重排后） |
| **参数总数** | 45（二进制 `sub_1801AA310` 逐行数出，与我实现一致） |

### VST3 SDK 归属确认

原版用的是 **JUCE 9.0.4 自带的 VST3 SDK**（`kVstVersionString = "VST 3.8.0"`），
不是独立 SDK 3.8.1。证据：二进制 metadata 精确是 `"VST 3.8.0"`。

### 空间宏重写（D-010）

`sub_180408B30`（203 行）远比我第一版复杂：

| 项 | 我的初版 | 原版 |
|---|---|---|
| 延迟线 | 3（单声道） | **3 左 + 3 右** |
| 延迟读取 | 整数索引 | **分数延迟 + 线性插值** |
| 延迟平滑 | 无 | **一阶低通（25 ms）** |
| 滤波器 | 无 | **一阶全通** |
| denormal 保护 | 无 | **有（<1e-20 置零）** |
| 干声 | `input * bandAtten[0]` | **直接加原始 input** |

**已按汇编级精度重写**：`SpaceMacro.cpp`（早期 C++ 实现，已剔除）

### 状态格式完整还原

```
[magic 0x21324356][len = total-9][XML][\0]
```

- `getStateInformation` = `sub_1801A9800`（21 个键）
- `setStateInformation` = `0x1801AD7D0`（60+ 个键，含多版本迁移）
- `sub_18034F200` → `MOTION_PATH`
- `sub_180357820` → `POSITION_AB`

**已实现**：`PluginProcessor.cpp`（早期 C++ 实现，已剔除） 的 `getStateInformation` / `setStateInformation`

### 文档产出

| 文件 | 内容 |
|---|---|
| `docs/FINDINGS.md` | ⭐ **发现日志** —— 记录每条结论的证据等级 + 7 条被推翻的假设 |
| `docs/pseudocode/SPACE_MACRO_DSP.md` | 空间宏完整实现（306 行，汇编级） |
| `docs/pseudocode/STATE_FORMAT_FINAL.md` | 状态格式（387 行） |
| `docs/pseudocode/PARAM_ORDER.md` | 原版参数注册顺序 |
| `docs/pseudocode/SNAPSHOT_BYTE_MAP.md` | 参数快照 350-float 映射 |
| `docs/pseudocode/DIRECT_EFFECT_PARAMS.md` | IPLDirectEffectParams 44 字节 |
| `docs/pseudocode/STEREO_PATH_FULL.md` | 立体声路径 |
| `docs/pseudocode/SOURCE_POSITION.md` | 声源位置链 |

---

## 12-04 晚：Linux VST3 工程已跑通

### 成果

```
linux/build/ANCHOR_artefacts/Release/VST3/ANCHOR.vst3/
├── Contents/x86_64-linux/
│   ├── ANCHOR.so          6.8 MB  ELF，GetPluginFactory 正常导出
│   ├── libphonon.so       6.9 MB  动态加载验证通过
│   └── hrtf/              3 个 SOFA（46 MB）
└── Contents/Resources/moduleinfo.json
```

### 验证结果

| 项 | 结果 |
|---|---|
| VST3 metadata | `ANCHOR` / `CROSSAXIS` / `1.0.0` / `Fx\|Spatial` / `VST 3.8.0` — **与原版完全一致** |
| 参数总数 | **45**（26 float + 9 bool + 10 choice） |
| 参数 ID 缺失 | **0 / 45** |
| 参数重名 | **0** |
| dlopen libphonon | `iplContextCreate` / `iplBinauralEffectApply` / `iplAirAbsorptionCalculate` 全部 OK |
| ldd 检查 | **无 libphonon 静态依赖**（符合 dlopen 设计） |

### 已实现的 DSP

| 模块 | 文件 | 依据 |
|---|---|---|
| 距离律 + 空气吸收 | `src/dsp/DistanceModel.cpp` | docs/DIRECT_EFFECT_PARAMS.md |
| 空间宏（梳状） | `src/dsp/SpaceMacro.cpp` | docs/pseudocode/dsp/ |
| 8 种轨迹 + 缓动 + 节拍 | `src/motion/MotionModels.cpp` | docs/asm/trajectory_eval.asm |
| MotionState 打包 | `src/motion/MotionState.cpp` | docs/SNAPSHOT_BYTE_MAP.md |
| phonon 动态加载 | `src/phonon/PhononLoader.cpp` | 原版 GetProcAddress 模式 |

### 编译踩坑

| 坑 | 解法 |
|---|---|
| `deriveMotionType` 不能用于 `static_assert` | 加 `constexpr` |
| `sofaData` 是 `const IPLuint8*` 不是 `void*` | `static_cast<const IPLuint8*>` |
| 系统缺 `libasound2-dev` / `libcurl4-openssl-dev` | CMake 里设 `NEEDS_CURL=FALSE` / `JUCE_ALSA=0` |

### 待实现

1. **Stereo Preserve 立体声路径** —— 单声道已通，立体声要按 `docs/pseudocode/STEREO_PATH_FULL.md` 补
2. **三维视图 UI** —— 几何参数全在 `agent.md` §7.0，投影公式可直接用
3. **自定义路径插值** —— `sub_180406690` 的完整算法
4. **Wine 对拍** —— 拿原版 Windows 版逐样本比对

---

## 硬性约束（不要破坏）

1. **参数 ID 必须与原版完全一致** —— 用 `agent.md` §13.3 的 ParamID 表核对。
2. **状态键名必须一致** —— §5.1。
3. **预设格式必须一致** —— §5.2（Linux 版要能读 Windows 版预设）。
4. **HRTF 数据直接用 Steam Audio 的** —— 已验证字节一致。
5. **坐标系**：X 右 / Y 上 / **−Z 前** —— §7.0.1。
6. **磁盘只剩 27G** —— 不要 `strings` 全量落盘，不要拉 Embree/ISPC。

---

## 技术选型（已定）

- Steam Audio **动态加载** `libphonon.so`（与原版一致，便于对拍排查）
- HRTF 直接用 Steam Audio 源码树
- UI 后期再改，**交互不是现阶段核心**
- 最终发布 **AGPL-3.0 + 完整源码**

---

## 目标

把一个标注 AGPL-3.0 却**不提供 Corresponding Source** 的软件，
逆向 + 重新实现 + **以 AGPL-3.0 公开完整源码** 发布 Linux 原生版。

证据链见 `agent.md` §9.2（6 条可复现）。
