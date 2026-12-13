# ANCHOR（内部代号 WONDRIFT）— 逆向工程与 AGPLv3 源码重建

> **CROSSAXIS ANCHOR 1.0.0** 是一个 VST3 空间音频插件（`Fx|Spatial`）。
> 它以 **AGPL-3.0** 声明授权，但**从未公开源码** —— 原版自带的 `NOTICE` 明确写着
> “A public source repository URL has not been supplied”。
>
> 本仓库依据 AGPL-3.0 **第 6 条**（Conveying Non-Source Forms — 分发目标码须同时提供对应源码），
> 提供完整的逆向分析结果与可构建的源码重建。
>
> **详见 [`WHY_THIS_REPO.md`](WHY_THIS_REPO.md)** —— 原版的问题与本仓库的正当性依据。

---

## 目录

| 路径 | 内容 |
|---|---|
| `ORIGINAL-1.0.0/` | 原版 1.0.0 的**许可证、NOTICE、12 个内置运动预设**（原始文件，未改动） |
| `Contents/` | 原版插件本体 `ANCHOR.vst3`（56 MB PE）+ `phonon.dll` |
| `release/` | IDA Pro 数据库归档的 SHA256 校验（归档本体走 GitHub Release） |
| `docs/` | 逆向文档：**759 个函数伪代码**（109,624 行）+ 26 个深度解析 + 31 个反汇编 |
| `WHY_THIS_REPO.md` | ⭐ **原版违反 AGPL 的事实与本仓库的正当性依据** |
| `CREDITS.md` | ⭐ **贡献者与 AI 模型致谢**（含各模型的具体贡献分工） |
| `Refactoring/` | ⭐ **重建规划**（选型 JUCE 9.0.4 / C++17 + 8 轮开工顺序，尚未开工） |
| `dist/ANCHOR.vst3` | 可部署 VST3 包（ANCHOR.so + 3 SOFA + libphonon.so） |
| `docs/PARAMETERS.md` | ⭐ **45 个参数完整定义**（ID/范围/默认值/skew/顺序）—— 重建直接可用 |
| `JUCE-9.0.4/` | JUCE 框架（AGPLv3 分支，原版所用版本） |
| `steam-audio-4.8.1/` | Steam Audio（原版动态加载的 `phonon` 库源码） |
| `agent.md` | 逆向过程总文档（3,016 行） |
| `STATUS.md` | 进度快照 |
| `test-phonon-smoke.cpp` | phonon 冒烟测试 |

---

## 逆向成果

| 指标 | 数值 |
|---|---|
| ANCHOR 私有函数覆盖 | **743 / 743（100.0%）** |
| 覆盖机器码 | **489,649 / 489,649 字节（100.0%）** |
| 伪代码 | **759 个文件 / 109,624 行** |
| 深度解析文档 | 26 个 |
| 反汇编 | 31 个核心函数 |
| 公式验证 | 68 条经反汇编逐指令核对 |
| 常量位模式 | 47 个精确值 |

**方法**：从 74 个核心函数出发做完整调用图 BFS，覆盖 ANCHOR 私有区间
（`0x180190000-0x1801C0000` + `0x180300000-0x180420000`）的全部可达函数。

### 核心发现

- **参数**：45 个宿主参数 + 3 个内部位置参数（`posX`/`posY`/`posZ`），注册顺序已逐位还原
- **状态格式**：JUCE ValueTree，`WONDRIFT` 根节点，magic `0x21324356`
- **坐标系**：X 右 / Y 上 / **−Z 前**
- **音频链路**：`sub_180403C10`（逐样本 + 128 帧环形缓冲）→ `sub_180409310`（湿信号生成）
- **空间化**：Steam Audio `iplDirectEffect` + `iplBinauralEffect`（3 套 HRTF profile）
- **空间宏**：3 抽头梳状滤波（16384 槽环形延迟 + 分数延迟插值）
- **运动**：8 种基础轨迹 + 5 种扩展形状 + 自定义路径（64 节点）
- **录制**：24 B/样本、4096 上限、120 s 上限、时间参数化 Douglas-Peucker 简化
- **计量**：三通道响度/电平表（BS.1770 式 `10·log10−0.691` + 100 ms RMS + 插值峰值）
- **autoGain**：`clamp(sqrt(outRMS/inRMS), 0.001, 32)`，128 采样窗口，指数遗忘

完整清单见 [`docs/COVERAGE.md`](docs/COVERAGE.md)，
验证报告见 [`docs/VERIFICATION.md`](docs/VERIFICATION.md) 与
[`docs/VERIFICATION_ROUND2.md`](docs/VERIFICATION_ROUND2.md)。

---

## 构建：仅 Steam Audio（libphonon.so）

> **本仓库不含插件实现**。早期 C++ 实现（`linux/`）因架构有误已剔除，
> 后续按 **JUCE 9.0.4 / C++17** 重建（规划见 [`Refactoring/README.md`](Refactoring/README.md)）。逆向成果（`docs/`）是本仓库的核心内容。

目前可构建的只有 Steam Audio 运行时（供后续实现调用）：

```bash
cmake -S steam-audio-4.8.1/core -B build-phonon -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON \
  -DSTEAMAUDIO_ENABLE_AVX=ON -DSTEAMAUDIO_ENABLE_EMBREE=OFF \
  -DSTEAMAUDIO_ENABLE_RADEONRAYS=OFF -DSTEAMAUDIO_ENABLE_TRUEAUDIONEXT=OFF \
  -DSTEAMAUDIO_ENABLE_IPP=OFF -DSTEAMAUDIO_ENABLE_FFTS=OFF \
  -DSTEAMAUDIO_BUILD_TESTS=OFF -DSTEAMAUDIO_BUILD_BENCHMARKS=OFF \
  -DSTEAMAUDIO_BUILD_SAMPLES=OFF -DSTEAMAUDIO_BUILD_ITESTS=OFF \
  -DSTEAMAUDIO_BUILD_DOCS=OFF
cmake --build build-phonon -j"$(nproc)"

# 冒烟测试
g++ -std=gnu++17 -O2 test-phonon-smoke.cpp -o build-phonon/test-phonon-smoke \
  -Isteam-audio-4.8.1/fmod/include -Lbuild-phonon/src/core -lphonon \
  -Wl,-rpath,"$PWD/build-phonon/src/core"
./build-phonon/test-phonon-smoke      # → ALL PASS
```

### Steam Audio 补丁（必须，否则编译失败）

`steam-audio-4.8.1/core/CMakeLists.txt` 已做两处修改，见文件内注释：

| 位置 | 修改 | 原因 |
|---|---|---|
| 行 163 | `-march=native` → `-march=haswell` | Ice Lake 生成 AVX512，但 Steam Audio 的 `float8` 只实现 AVX2 |
| 行 171 | 注释掉 `-fabi-version=6` | GCC 13 + `constexpr std::future` 导致 `__uniq_ptr_data` 匹配失败 |

> **注意**：`-DSTEAMAUDIO_ENABLE_AVX=ON` 必须保留 —— 关闭会跳过 `-DIPL_ENABLE_FLOAT8`，
> 而 `-march=haswell` 仍会生成 AVX 指令，导致未定义行为。

---

## IDA Pro 数据库（走 GitHub Release）

逆向分析使用的 IDA Pro 9.4 数据库体积 **1074 MB**，超出 GitHub LFS 免费额度，
因此**不纳入 git**，改为在 **GitHub Release** 中提供：

| 项 | 值 |
|---|---|
| 归档 | `ANCHOR-1.0.0-IDA-database.tar.gz` |
| 大小 | **211 MB**（原始 1074 MB，压缩率 80%） |
| SHA256 | `5f1094d2b5325f62a3ad06c35fa75e23eebf56f2d0a6763b777074eed6b64ecf` |
| 校验清单 | [`release/SHA256SUMS`](release/SHA256SUMS) |

### 内容（7 个文件，MD5 已逐一核对与原件一致）

| 文件 | 大小 | 用途 |
|---|---|---|
| `ANCHOR.vst3.i64` | 337 MB | 完整打包库（2026-12-04） |
| `ANCHOR.vst3.$$$` | 363 MB | IDA 自动备份（2026-12-05） |
| `ANCHOR.vst3.id0` | 154 MB | 拆分库 · 标志/名称（当前会话） |
| `ANCHOR.vst3.id1` | 220 MB | 拆分库 · 主体数据（当前会话） |
| `ANCHOR.vst3.id2` | 35 KB | 拆分库 · 索引 |
| `ANCHOR.vst3.nam` | 104 KB | 符号名表 |
| `ANCHOR.vst3.til` | 15 KB | 类型库 |

### 使用

```bash
# 1) 下载（从 GitHub Release 页面）
wget https://github.com/ZTwine/anchor-agpl-source/releases/download/v1.0.0/ANCHOR-1.0.0-IDA-database.tar.gz

# 2) 校验
sha256sum -c SHA256SUMS

# 3) 解压到原版插件同目录
tar -xzf ANCHOR-1.0.0-IDA-database.tar.gz -C Contents/x86_64-win/

# 4) 用 IDA Pro 9.4 打开
#    File → Open → Contents/x86_64-win/ANCHOR.vst3.i64
```

> 数据库内含全部逆向标注（函数重命名、注释、类型定义）。
> 打开后可直接复核 `docs/pseudocode/` 中每条结论对应的地址。

---

## 贡献者与致谢

逆向分析由 **ZTwine** 发起与整理，过程中由 **MiniMax**、**GLM**、**DeepSeek** 三个模型
实质参与（伪代码阅读、公式核对、结构推断、文档撰写）。
**感谢人工智能技术的发展，让我如愿以偿的当上了计算机民科。**

各模型的具体贡献分工见 [`CREDITS.md`](CREDITS.md)。

> **关于 GitHub Contributors 图谱**：本仓库的提交历史只记录人类作者 `ZTwine`。
> AI 模型没有 GitHub 账号，无法作为 commit author 进入图谱 ——
> 通过改写提交作者来"制造"贡献者等同于伪造账户归属，因此本仓库不做此操作，
> 改以 `CREDITS.md` 与 `agent.md` 留痕。

---

## 第三方组件与许可证

| 组件 | 版本 | 许可证 | 位置 |
|---|---|---|---|
| **本仓库逆向成果** | — | **AGPL-3.0** | `docs/`、`agent.md`、`README.md` |
| ANCHOR 原版二进制 | 1.0.0 | AGPL-3.0（声明） | `Contents/`、`ORIGINAL-1.0.0/` |
| JUCE | 9.0.4 | AGPLv3 / JUCE 商业双许可 | `JUCE-9.0.4/` |
| Steam Audio | 4.8.1 | Apache-2.0 + 运行时依赖单独许可 | `steam-audio-4.8.1/` |
| VST3 SDK | 3.8.0 | Steinberg VST3 许可 | 由 JUCE 捆绑 |
| CIPIC / SADIE HRTF | — | 学术许可（见 THIRDPARTY） | `steam-audio-4.8.1/core/data/hrtf/` |
| Noto Sans SC / Inter 字体 | — | SIL OFL 1.1 | 原版内嵌 |

**原版完整第三方声明**：`ORIGINAL-1.0.0/Contents/Resources/licenses/`（9 个文件）

### ⚠️ 许可证注意事项

1. **JUCE 是双许可**：AGPLv3 分支可免费用于 AGPLv3 项目。若本仓库代码与 JUCE 链接，
   整体须以 AGPLv3 分发（与原版声明一致）。
2. **Intel IPP**：原版 `NOTICE` 指出其运行时包含 Intel IPP（Intel Simplified Software License），
   不可用项目许可证替代。我们构建的 `libphonon.so` 已用 `-DSTEAMAUDIO_ENABLE_IPP=OFF` 排除。
3. **HRTF 数据**：CIPIC 数据库要求署名，使用时须保留
   `SteamAudio-THIRDPARTY.md` 中的 CIPIC 章节。

---

## 状态与已知缺口

**已完成**：100% 函数覆盖、68 条公式验证、45 参数 + 状态格式、Linux 版可构建（phonon ALL PASS）。

**待完成**（重建时，见 `Refactoring/README.md`）：
- 音频链路：按 128 帧分块架构实现（`docs/pseudocode/AUDIOCALLBACK_FULL.md` 16 阶段）
- 立体声 Stereo Preserve 路径（`docs/pseudocode/STEREO_PATH_FULL.md`）
- 软削波 / ducking / RMS autoGain（公式与位模式均已验证）
- 响度/电平表（`docs/pseudocode/REVERB_INIT.md` §8 更正）
- UI（接口见 `docs/UI_INTERFACE.md`）
- **未与原版做音频对拍**（原版可在 Wine 运行，尚未执行）

**重建规划**：[`Refactoring/README.md`](Refactoring/README.md)（选型 JUCE 9.0.4 / C++17，
8 轮开工顺序）。参数表起点：[`docs/PARAMETERS.md`](docs/PARAMETERS.md)，全部经 `verify_paramids` 验证。

**仓库体积**：LFS 152.6 MB（免费额度 1024 MB 内）+ 普通文件 130.8 MB = **283 MB**。

详见 [`docs/VERIFICATION_ROUND2.md`](docs/VERIFICATION_ROUND2.md) §6。

---

## 声明

本仓库的逆向分析仅包含对**声明为 AGPL-3.0 的软件**的源码重建工作，
依据 AGPL-3.0 第 6 条（分发目标码须同时提供对应源码）。原始二进制与许可证文件未作任何修改。
IDA Pro 数据库通过 GitHub Release 分发，为分析工具产物，仅供复核使用。

**原版的问题与本仓库的正当性依据，见 [`WHY_THIS_REPO.md`](WHY_THIS_REPO.md)。**
