# 逆向覆盖度报告

**生成时间**：2026-12-12
**目标**：除 UI 外全部逆向（UI 也已导出备查）

---

## 1. 总体覆盖

### ⭐⭐ ANCHOR 私有代码 100% 覆盖

| 指标 | 数值 |
|---|---|
| **ANCHOR 私有可达函数** | **743 个** |
| **已导出伪代码** | **743 / 743（100.0%）** |
| **覆盖机器码** | **489,649 / 489,649 字节（100.0%）** |
| **伪代码总行数** | **101,164 行**（含 16 个非可达补充） |
| **深度解析文档** | **26 个**（不含 INDEX/README；含 AIR_ABSORPTION/levelMeter 更正） |
| **反汇编** | **31 个**核心函数 |

**验证方法**：从 74 个核心种子函数出发做完整调用图 BFS，
得到 ANCHOR 私有区间（`0x180190000-0x1801C0000` + `0x180300000-0x180420000`）
的全部 743 个可达函数，逐一导出 —— **待挖 0 个**。

---

## 2. 按模块覆盖

| 模块 | 函数数 | 机器码字节 | 伪代码行数 | 完成度 |
|---|---|---|---|---|
| **ui** | 208 | 278,106 | 53,051 | ✅ 100% |
| **preset** | 281 | 116,907 | 25,960 | ✅ 100% |
| **meta** | 98 | 46,265 | 10,433 | ✅ 100% |
| **engine** | 42 | 29,068 | 5,322 | ✅ 100% |
| **dsp** | 123 | 19,596 | 5,134 | ✅ 100% |
| **motion** | 7 | 7,643 | 1,264 | ✅ 100% |
| **合计** | **759** | **497,585** | **101,164** | ✅ |

**注**：759 个文件 = 743 个可达函数 + 16 个手工补充的边界函数。

### 2.1 核心 DSP 链路（23 个函数）—— 100% 覆盖 + 验证

```
host_process → audioCallback → snapshot_commit → processBlock
  → motion_advance → trajectory_eval → compose3D → customPath_eval
  → spaceMacro_comb → spaceMacro_12params
  → easing / beatsPerCycle / spherical_to_cart / clamp3 / getSourcePos
  → softClipHelper / peakStats / reverbProcess
  → audioEngineInit / engineInit / prepare / spaceStateInit
  → rebuildSpatialContext / hrtfTeardown
```

**68 条公式经反汇编逐指令验证**（见 `VERIFICATION.md`）

---

## 3. 本轮（暴力挖）新发现的功能

### 3.1 ⭐⭐⭐ 混响系统（之前完全没发现）

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_1804027E0` | 1659 B | 混响初始化（6 条 FDN + 4 相位 FIR 表） |
| `sub_180404D50` | 2287 B | ⭐ 混响处理（之前误标为"频谱分析"） |

**架构**：6 线 FDN + 4 相位 × 16 抽头窗函数 sinc 插值
**详见**：`pseudocode/REVERB_INIT.md`（369 行）

### 3.2 ⭐⭐ 轨迹录制系统（之前完全没发现）

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_18034E420` | 3099 B | 录制主逻辑（采样 + 关键帧抽取） |
| `sub_18034D790` | 2042 B | 位置写入 + 采样策略 |
| `sub_180406AA0` | 1691 B | Douglas-Peucker 简化 |
| `sub_180406150` | 1343 B | 偏离度计算 |
| `sub_18034BEB0` | 360 B | 缓冲区后处理 |

**关键参数**：
- 24 字节/样本，上限 4096
- 时间上限 120 秒
- 采样：时间 ≥10 ms **或** 移动 >0.15 → 追加；否则 0.38 指数平滑
- 简化：时间参数化 Douglas-Peucker，上限 64 节点

**详见**：`pseudocode/RECORDING.md`（342 行）+ `PATH_SIMPLIFY.md`（202 行）

### 3.3 ⭐⭐ 预设表（23 项完整数据）

**表基址** `0x180448610`，每项 64 字节：
- **18 个定位预设**（`position.*`，ID 0-31）
- **5 个空间预设**（`space.*`，ID 40-44）

**详见**：`pseudocode/PRESET_TABLES.md`（147 行）

### 3.4 ⭐ 隐藏参数 `posX` / `posY` / `posZ`

**不在 45 个宿主参数里** —— 内部直角坐标参数，与 `azimuth`/`elevation`/`sourceDistance` 双向同步。

**详见**：`pseudocode/PARAM_SET_VALUE.md`（191 行）

### 3.5 ⭐ 直角 → 球坐标逆函数

`sub_1801B07A0`（518 B）—— `sub_1801A8C70` 的逆函数。
**公式**：`az = atan2f(x, -z) * 57.29578`, `el = atan2f(y, hypot(x,z)) * 57.29578`, `r = hypot(hypot(x,z), y)`

**详见**：`pseudocode/CARTESIAN_TO_SPHERICAL.md`（147 行）

---

## 4. 修正的错误（本轮）

| # | 项 | 之前 | 实际 |
|---|---|---|---|
| 1 | `sub_180404D50` | 频谱/相关性分析器 | ⭐ **混响处理器** |
| 2 | `a1+8..680` | 每-source 空间化状态（112×11） | ⭐ **混响 FDN 延迟线**（112×6） |
| 3 | 空间预设表基址 | `0x180448A98`（"无代码引用"） | ⭐ `0x180448610`（被 `sub_18034B090` 引用） |

---

## 5. 深度解析文档清单（27 个）

### 核心链路
| 文档 | 行 | 覆盖 |
|---|---|---|
| `HOST_PROCESS.md` | 326 | 宿主 process + hostTiming 布局 |
| `SNAPSHOT_BYTE_MAP.md` | 235 | 350-float 快照字节级映射 |
| `AUDIOCALLBACK_FULL.md` | 511 | ⭐ 真正的输出链路（16 阶段） |
| `PROCESSBLOCK_FULL.md` | 535 | ⭐ 湿信号生成（13 阶段） |
| `STEREO_PATH_FULL.md` | 353 | ⭐ 立体声路径 |
| `THREE_BINAURAL_ROLES.md` | 321 | 三个 Binaural + 六缓冲数据流 |
| `ENGINE_OFFSETS.md` | 219 | 引擎 120+ 项偏移表 |

### 本轮新增
| 文档 | 行 | 覆盖 |
|---|---|---|
| `REVERB_INIT.md` | 369 | ⭐⭐ 混响初始化 + 处理 |
| `RECORDING.md` | 342 | ⭐⭐ 轨迹录制 |
| `PATH_SIMPLIFY.md` | 202 | ⭐ Douglas-Peucker |
| `PARAM_SET_VALUE.md` | 191 | ⭐ posX/Y/Z + 参数写入 |
| `PRESET_TABLES.md` | 147 | ⭐ 23 项预设表 |
| `CARTESIAN_TO_SPHERICAL.md` | 147 | ⭐ 直角→球坐标 |

### DSP 数学
| 文档 | 行 | 覆盖 |
|---|---|---|
| `SPACE_MACRO_DSP.md` | 413 | 空间宏梳状滤波 |
| `MOTION_ADVANCE_FULL.md` | 288 | 运动状态机 |
| `CUSTOM_PATH.md` | 228 | 自定义路径插值 |
| `SPHERICAL_TO_CARTESIAN.md` | 206 | 球坐标转换 |
| `SOURCE_POSITION.md` | 267 | 声源位置链 |
| `DSP_CONSTANT_AUDIT.md` | 294 | ⭐ 47 个常量位模式 |
| `DIRECT_EFFECT_PARAMS.md` | 167 | IPLDirectEffectParams |

### 状态/参数
| 文档 | 行 | 覆盖 |
|---|---|---|
| `STATE_FORMAT_FINAL.md` | 418 | 状态格式 |
| `SPACE_PRESET.md` | 152 | 空间预设 |
| `PARAM_ORDER.md` | 68 | 45 参数顺序 |

### 其它
| 文档 | 行 | 覆盖 |
|---|---|---|
| `TELEMETRY_AND_LAYOUT.md` | 220 | 遥测 + 布局 |
| `PHONON_VOLUME_BUG.md` | 160 | volume 陷阱 |

### 验证
| 文档 | 行 | 覆盖 |
|---|---|---|
| **`VERIFICATION.md`** | **898** | ⭐ 68 条公式验证 + 4 处错误修正 |

---

## 6. 已知缺口

| 项 | 状态 | 说明 |
|---|---|---|
| ~~`phonon.dll` 空气吸收系数~~ | ✅ **已解决** | 开源 Steam Audio 直接读源码：`{0.0002, 0.0017, 0.0182}`，闭式解 `d^(-6c)`，三重验证（见 `AIR_ABSORPTION.md`） |
| `v153[339..348]` 用途 | ⚠️ | DSP 无引用，疑为遗留 |
| 混响 FDN 系数布局 | ⚠️ | `v11 += 42` 与 112 字节/线不一致，需核对 |
| UI 交互状态机 | ⚠️ | 已导出伪代码，未深度解析 |
| 音频对拍 | ❌ | 需 Wine 跑原版 |

---

## 7. 文件结构

```
docs/
├── COVERAGE.md              ← 本文件（100% 覆盖报告）
├── VERIFICATION.md          ← 验证报告（898 行）
├── FINDINGS.md              ← 22 条推翻记录
├── UI_INTERFACE.md          ← UI 开发接口
├── own_functions.json       ← 164 个 DSP 链路函数清单
├── own_functions_annotated.json
├── ui_functions.json        ← 202 个 UI 函数清单
├── export_pseudocode.py     ← 导出脚本
├── asm/                     ← 31 个反汇编
└── pseudocode/
    ├── INDEX.md             ← 388 个函数索引
    ├── README.md
    ├── *.md                 ← 27 个深度解析
    ├── _superseded/         ← 4 个归档旧版
    ├── ui/      (208)
    ├── preset/  (281)
    ├── dsp/     (123)
    ├── meta/     (98)
    ├── engine/   (42)
    └── motion/    (7)
```
