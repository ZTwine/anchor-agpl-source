# 第三方组件清单

本仓库包含以下第三方组件，各自许可证独立于本仓库的 AGPL-3.0。

## 1. ANCHOR 原版（CROSSAXIS）

| 项 | 内容 |
|---|---|
| 版本 | 1.0.0 |
| 许可证 | AGPL-3.0（原版声明） |
| 文件 | `Contents/x86_64-win/ANCHOR.vst3`、`Contents/x86_64-win/phonon.dll` |
| 许可证全文 | `ORIGINAL-1.0.0/Contents/Resources/licenses/AGPL-3.0.md` |
| NOTICE | `ORIGINAL-1.0.0/Contents/Resources/NOTICE` |
| 修改 | **无**（原始文件，未改动） |

原版 `NOTICE` 原文：
> Project source: GNU Affero General Public License version3; full text in LICENSE.
> Source availability: this repository and the source archive accompanying the delivery.
> A public source repository URL has not been supplied; none is invented here.

## 2. JUCE

| 项 | 内容 |
|---|---|
| 版本 | 9.0.4 |
| 许可证 | AGPLv3 / JUCE 商业许可（双许可） |
| 文件 | `JUCE-9.0.4/` |
| 许可证 | `ORIGINAL-1.0.0/Contents/Resources/licenses/JUCE-LICENSE.md` |

> 采用 AGPLv3 分支。若本仓库代码链接 JUCE，整体须以 AGPLv3 分发。

## 3. Steam Audio

| 项 | 内容 |
|---|---|
| 版本 | 4.8.1 |
| 版权 | Valve Corporation |
| 许可证 | Apache-2.0 + 运行时依赖单独许可 |
| 文件 | `steam-audio-4.8.1/` |
| 许可证 | `ORIGINAL-1.0.0/Contents/Resources/licenses/SteamAudio-LICENSE.md` |
| 第三方 | `ORIGINAL-1.0.0/Contents/Resources/licenses/SteamAudio-THIRDPARTY.md` |
| 运行时第三方 | `ORIGINAL-1.0.0/Contents/Resources/licenses/SteamAudio-runtime-package-THIRDPARTY.md` |

**本仓库对 Steam Audio 的修改**（构建必需，见 `steam-audio-4.8.1/core/CMakeLists.txt`）：

| 行 | 修改 | 原因 |
|---|---|---|
| 163 | `-march=native` → `-march=haswell` | Ice Lake 生成 AVX512，Steam Audio `float8` 仅实现 AVX2 |
| 171 | 注释掉 `-fabi-version=6` | GCC 13 + `constexpr std::future` 编译失败 |

### Intel IPP

原版运行时包含 Intel IPP（Intel Simplified Software License）。
本仓库构建的 `libphonon.so` 使用 `-DSTEAMAUDIO_ENABLE_IPP=OFF`，**未包含 IPP**。

## 4. VST3 SDK

| 项 | 内容 |
|---|---|
| 版本 | 3.8.0（由 JUCE 9.0.4 捆绑） |
| 许可证 | Steinberg VST3 许可 |
| 文件 | 由 JUCE 内部提供 |
| 许可证 | `ORIGINAL-1.0.0/Contents/Resources/licenses/VST3-SDK-LICENSE.txt` |

## 5. HRTF 数据

| 数据 | 版权 | 位置 |
|---|---|---|
| CIPIC 124 | © 2001 The Regents of the University of California | `steam-audio-4.8.1/core/data/hrtf/cipic_124.sofa` |
| SADIE D1 | SADIE（University of York） | `steam-audio-4.8.1/core/data/hrtf/sadie_d1.sofa` |
| SADIE H12 | SADIE（University of York） | `steam-audio-4.8.1/core/data/hrtf/sadie_h12.sofa` |

> **CIPIC 要求署名**。使用或再分发时须保留
> `SteamAudio-THIRDPARTY.md` 中的 CIPIC 章节。

## 6. 字体

| 字体 | 许可证 | 位置 |
|---|---|---|
| Noto Sans SC | SIL OFL 1.1 | 原版内嵌；`ORIGINAL-1.0.0/Contents/Resources/licenses/NotoSansSC-OFL.txt` |
| Inter | SIL OFL 1.1 | 原版内嵌；`ORIGINAL-1.0.0/Contents/Resources/licenses/Inter-OFL.txt` |

## 7. 分析工具

| 工具 | 用途 | 产物 |
|---|---|---|
| IDA Pro 9.4 | 反汇编 / 反编译 | `Contents/x86_64-win/*.i64`、`*.id0`、`*.id1` |
| Hex-Rays Decompiler | 伪代码生成 | `docs/pseudocode/` |

> IDA Pro 数据库是分析工具的中间产物，仅供复核逆向结论使用。
