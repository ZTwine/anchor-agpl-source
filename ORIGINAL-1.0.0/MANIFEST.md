# 原版 1.0.0 文件清单

本目录存放原版 **CROSSAXIS ANCHOR 1.0.0** 的许可证、NOTICE 与内置预设（原始文件，未改动）。

## 二进制文件位置

为避免仓库内重复存储，二进制本体存放在 `../Contents/`：

| 文件 | 大小 | MD5 | 位置 |
|---|---|---|---|
| `ANCHOR.vst3` | 56 MB | `33fa075fa66c64e96f9bfdc9b1f37842` | `../Contents/x86_64-win/ANCHOR.vst3` |
| `phonon.dll` | 51 MB | `ca119a6afd64bbe881612ee2d57c106c` | `../Contents/x86_64-win/phonon.dll` |

> 原始安装包 `ANCHOR-1.0.0-Setup.exe`（39 MB，MD5 `cdc4571361cabd28201b15de6dc36be7`）
> 未纳入仓库 —— 它是上述两个文件的安装器封装，内容已完整包含在 `Contents/` 中。
> 如需原安装包可从 CROSSAXIS 官方渠道获取。

## 校验

```bash
cd ..
md5sum Contents/x86_64-win/ANCHOR.vst3 Contents/x86_64-win/phonon.dll
# 预期：
# 33fa075fa66c64e96f9bfdc9b1f37842  Contents/x86_64-win/ANCHOR.vst3
# ca119a6afd64bbe881612ee2d57c106c  Contents/x86_64-win/phonon.dll
```

## 本目录内容

```
Contents/Resources/
├── LICENSE                      AGPL-3.0 全文
├── NOTICE                       第三方声明（含"未提供源码仓库地址"原文）
├── CROSSAXIS-installation.xml   安装元数据
├── ANCHOR-Uninstall.exe         卸载程序
├── licenses/                    9 个第三方许可证
│   ├── AGPL-3.0.md
│   ├── JUCE-LICENSE.md
│   ├── SteamAudio-LICENSE.md
│   ├── SteamAudio-THIRDPARTY.md
│   ├── SteamAudio-runtime-package-THIRDPARTY.md
│   ├── VST3-SDK-LICENSE.txt
│   ├── NotoSansSC-OFL.txt
│   └── Inter-OFL.txt
└── presets/motion/              12 个内置运动预设（.crossaxismotion，JSON）
    ├── 00-still / 01-line / 02-orbit / 03-flyby / 04-sway
    ├── 05-spiral / 06-ascend / 07-sweep / 08-figure8
    └── 09-overhead / 10-approach / 11-throw
```

## 关于 `NOTICE` 中的关键声明

原版 `NOTICE` 原文：

> Project source: GNU Affero General Public License version3; full text in LICENSE.
> Source availability: this repository and the source archive accompanying the delivery.
> **A public source repository URL has not been supplied; none is invented here.**

即：原版声明 AGPL-3.0，但**未提供公开源码仓库地址**。
本仓库的逆向成果即针对这一声明的源码重建。
