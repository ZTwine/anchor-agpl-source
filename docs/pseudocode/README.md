# pseudocode/ — 伪代码与深度解析

## 目录结构

```
pseudocode/
├── INDEX.md                    ← 88 个函数的自动索引
├── README.md                   ← 本文件
├── _superseded/                ← 已被取代的旧版（仅存档）
│   ├── STATE_FORMAT.md
│   ├── STATE_FORMAT_VERIFIED.md
│   ├── STEREO_PATH.md
│   └── SNAPSHOT_MAP.md
├── meta/      (12)             ← 插件入口、元数据、参数注册、状态保存
├── engine/    (13)             ← DSP 引擎、音频回调、processBlock、初始化
├── dsp/       (9)              ← 空间宏、球坐标、软削波、遥测
├── motion/    (7)              ← 运动状态、8 种轨迹、缓动、节拍、自定义路径
├── preset/    (11)             ← 预设读写、Base64、JSON、状态树、迁移
└── ui/        (36)             ← 编辑器、投影、交互、预设浏览器
```

**88 个函数的 Hex-Rays 伪代码** + **31 个核心函数的反汇编**（`../asm/`）

---

## 现行深度解析文档（21 个，10001 行含总览）

### ⭐ 核心链路（按数据流顺序）

| 文档 | 行 | 覆盖 |
|---|---|---|
| **`HOST_PROCESS.md`** | 265 | `sub_1801ABC20` 宿主 process，快照构造，宿主时序提取 |
| **`SNAPSHOT_BYTE_MAP.md`** | 235 | ⭐ 350-float 快照的**字节级**精确映射 |
| **`AUDIOCALLBACK_FULL.md`** | 511 | ⭐ `sub_180403C10` **真正的输出链路**（16 阶段） |
| **`PROCESSBLOCK_FULL.md`** | 535 | ⭐ `sub_180409310` 湿信号生成（13 阶段） |
| **`STEREO_PATH_FULL.md`** | 353 | ⭐ 立体声路径（指令级验证） |
| **`THREE_BINAURAL_ROLES.md`** | 321 | ⭐ 三个 Binaural 角色 + 六缓冲数据流 |
| **`ENGINE_OFFSETS.md`** | 219 | ⭐ 引擎对象 120+ 项偏移完整表 |

### DSP 数学

| 文档 | 行 | 覆盖 |
|---|---|---|
| **`SPACE_MACRO_DSP.md`** | 361 | 空间宏梳状滤波（含 `out[9..11]` 用途） |
| **`MOTION_ADVANCE_FULL.md`** | 288 | 运动状态机（7 参数 + 节拍同步三路径） |
| **`CUSTOM_PATH.md`** | 228 | ⭐ 自定义路径插值（末段 15% 闭环） |
| **`SPHERICAL_TO_CARTESIAN.md`** | 174 | ⭐ 真正的球坐标转换 |
| **`SOURCE_POSITION.md`** | 267 | 声源位置更新链（含死代码分析） |
| **`DIRECT_EFFECT_PARAMS.md`** | 167 | `IPLDirectEffectParams` 44 字节 |
| **`DSP_CONSTANT_AUDIT.md`** | 216 | 逐常量汇编级审计 |

### 状态与参数

| 文档 | 行 | 覆盖 |
|---|---|---|
| **`STATE_FORMAT_FINAL.md`** | 418 | ⭐ 状态格式（三轮汇编验证） |
| **`PARAM_ORDER.md`** | 68 | 原版 45 参数注册顺序 |
| **`SPACE_PRESET.md`** | 152 | 5 档空间预设数据表 |

### 其它

| 文档 | 行 | 覆盖 |
|---|---|---|
| **`TELEMETRY_AND_LAYOUT.md`** | 220 | 遥测统计 + 三视图排版 |
| **`PHONON_VOLUME_BUG.md`** | 160 | ⚠️ `volume` 必须 1.0 的陷阱 |

---

## 关键结论速查

### 1. ⭐ processBlock 不写宿主输出

```
sub_180403C10（宿主线程，逐样本，真正的输出链路）
  ├─ 写 a1+46252 / a1+46764（输入环形缓冲，128 帧）
  ├─ 每 128 样本调 sub_180409100 → sub_180409310
  │     └─ 只填 a1+45228 / a1+45740（湿信号）
  └─ 行 379-383 读湿信号 + 干信号混合 → 写回宿主输出
```

### 2. ⭐ autoGain 的真实算法

```c
目标 = clamp(sqrt(输出功率 / 输入功率), 0.001, 32.0)   // 每 128 采样
遗忘 = -expm1(-128 / (0.2 * sr))
wet += (目标 - wet) * 遗忘                              // 写入 a1+44112
```

### 3. ⭐ 死代码（重实现可忽略）

| 项 | 位置 | 原因 |
|---|---|---|
| `v153[321]` 位置平滑第一段 | `sub_180409310` 行 282-310 | 初值 1.0f → `>= 1.0` 恒真 |
| extent Y 展开 | 行 493-505 / 519-531 | `v153[319]` 恒 0 |
| 干湿混合 | 行 736-774 | `v153[322]` 恒 1.0f |
| `a1+39720` 历史缓冲 | 行 517 | 写入但无消费者 |

### 4. ⚠️ Steam Audio `volume` 陷阱

```cpp
IPLHrtfSettings hs {};
hs.volume = 1.0f;   // ⭐ 必须！0.0 会被当成 -90 dB → HRTF 全零 → 静音
```

### 5. 展开角恒为 8°

```c
v63 = ((v61 * 40.0f) + 8.0f) * π/180;   // 但 v61 恒 0（extent 是死参数）
```

---

## 重新导出

```python
mcp__ida__open_database(path=".../Contents/x86_64-win/ANCHOR.vst3")
exec(open('docs/export_pseudocode.py').read())
run(db)                      # 全部 88 个
run(db, only=['dsp'])        # 只导某模块
```

---

## 阅读顺序建议

1. `HOST_PROCESS.md` → 快照怎么来的
2. `SNAPSHOT_BYTE_MAP.md` → 快照每个字节是什么
3. `AUDIOCALLBACK_FULL.md` → **真正的输出链路**
4. `PROCESSBLOCK_FULL.md` → 湿信号怎么生成
5. `ENGINE_OFFSETS.md` → 查偏移
6. 需要指令级确认时看 `../asm/`
