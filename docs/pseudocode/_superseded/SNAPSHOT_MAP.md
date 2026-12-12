> ⚠️ **本文档已被取代，仅作推导过程存档。**
>
> 请看现行版本：
> | 旧版 | 现行版 |
> |---|---|
> | `STATE_FORMAT_FINAL.md` | **`STATE_FORMAT_FINAL.md`** |
> | `STATE_FORMAT_FINAL.md` | **`STATE_FORMAT_FINAL.md`** |
> | `STEREO_PATH_FULL.md` | **`STEREO_PATH_FULL.md`** |
> | `SNAPSHOT_BYTE_MAP.md` | **`SNAPSHOT_BYTE_MAP.md`** |
>
> 现行版经过指令级验证，修正了本文档的多处错误。

---

# 参数快照 350-float 完整映射表

**来源**：`sub_1801ABC20`（`WondriftProcessor::process`）逐行解析
**快照结构**：栈上 `_QWORD Src[176]` = 0x578 字节 = **350 个 float**
**传参链**：`sub_1801ABC20` → `sub_180403C10` → `sub_180409100` → `sub_180409310`

> **字节偏移 = Src 索引 × 8 + bit/8**。同一 `Src[k]` 内用 bit 位区分多个字段。

---

## 1. 参数指针表（从构造函数 `sub_1801A6DE0` 提取）

### 1.1 `off_180448010` —— 14 个 motion 参数（`a1+4592 + n*8`）

| 指针 | n | 参数名 |
|---|---|---|
| `a1+4592` | 0 | `motionEnabled` |
| `a1+4600` | 1 | `motionModel` |
| `a1+4608` | 2 | `motionShape` |
| `a1+4616` | 3 | `motionPlayback` |
| `a1+4624` | 4 | `motionEasing` |
| `a1+4632` | 5 | `centerX` |
| `a1+4640` | 6 | `centerY` |
| `a1+4648` | 7 | `centerZ` |
| `a1+4656` | 8 | `radiusEnd` |
| `a1+4664` | 9 | `heightEnd` |
| `a1+4672` | 10 | `turns` |
| `a1+4680` | 11 | `sweepEnd` |
| `a1+4688` | 12 | `figureWidth` |
| `a1+4696` | 13 | `motionPaused` |

### 1.2 `off_180448080` —— 24 个参数（`a1+54448 + n*8`）

| 指针 | n | 参数名 |
|---|---|---|
| `a1+54448` | 0 | `posX` |
| `a1+54456` | 1 | `posY` |
| `a1+54464` | 2 | `posZ` |
| `a1+54472` | 3 | `motion` |
| `a1+54480` | 4 | `duration` |
| `a1+54488` | 5 | `motionLoop` |
| `a1+54496` | 6 | `sync` |
| `a1+54504` | 7 | `division` |
| `a1+54512` | 8 | `radius` |
| `a1+54520` | 9 | `motionHeight` |
| `a1+54528` | 10 | `heading` |
| `a1+54536` | 11 | `reverse` |
| `a1+54544` | 12 | `closest` |
| `a1+54552` | 13 | `startX` |
| `a1+54560` | 14 | `startY` |
| `a1+54568` | 15 | `startZ` |
| `a1+54576` | 16 | `endX` |
| `a1+54584` | 17 | `endY` |
| `a1+54592` | 18 | `endZ` |
| `a1+54600` | 19 | `sourceMode` |
| `a1+54608` | 20 | `extent` |
| `a1+54616` | 21 | `environmentSize` |
| `a1+54624` | 22 | `autoGain` |
| `a1+54632` | 23 | `outputBoost` |

### 1.3 单独命名的参数指针

| 指针 | 参数名 |
|---|---|
| `a1+4776` | `depth` |
| `a1+4784` | `motionSync` |
| `a1+4792` | `hrtfProfile` |
| `a1+4800` | `azimuth` |
| `a1+4808` | `elevation` |
| `a1+4816` | `sourceDistance` |
| `a1+600` | `controlSource` |
| `a1+54392` | `wet` |
| `a1+54400` | `bypass` |
| `a1+54424` | `output` |

---

## 2. 快照字段映射（已确认 33 项）

| 字节偏移 | float# | Src | 位 | 来源 | 参数名 |
|---|---|---|---|---|---|
| 0 | 0 | `Src[0]` | LODWORD | `a1+4776` | **`depth`** |
| 4 | 1 | `Src[0]` | HIDWORD | `a1+4792` | **`hrtfProfile`** |
| 20 | 5 | `Src[2]` | HIDWORD | `a1+54392` | **`wet`** |
| 28 | 7 | `Src[3]` | HIDWORD | `a1+54424` | **`output`** |
| 36 | 9 | `Src[4]` | HIDWORD | `a1+54400` | **`bypass`** |
| 50 | 12 | `Src[6]` | BYTE2 | `a1+54624` | **`autoGain`** |
| 64 | 16 | `Src[8]` | LODWORD | `a1+4608` | **`motionShape`**（+5 变体见下） |
| 68 | 17 | `Src[8]` | HIDWORD | `a1+4784` | **`motionSync`**（+1） |
| 72 | 18 | `Src[9]` | LOBYTE | `a1+54488` | **`motionLoop`** |
| 73 | 18 | `Src[9]` | BYTE1 | `a1+4784` | **`motionSync`**（>0.5） |
| 74 | 18 | `Src[9]` | BYTE2 | `a1+54536` | **`reverse`** |
| 92 | 23 | `Src[11]` | HIDWORD | `a1+54480` | **`duration`** |
| 96 | 24 | `Src[12]` | LODWORD | `a1+54512` | **`radius`** |
| 100 | 25 | `Src[12]` | HIDWORD | `a1+54520` | **`motionHeight`** |
| 104 | 26 | `Src[13]` | LODWORD | `a1+54528` | **`heading`** |
| 108 | 27 | `Src[13]` | HIDWORD | `a1+54544` | **`closest`** |
| 112 | 28 | `Src[14]` | LODWORD | `a1+54552` | **`startX`** |
| 116 | 29 | `Src[14]` | HIDWORD | `a1+54560` | **`startY`** |
| 120 | 30 | `Src[15]` | LODWORD | `a1+54568` | **`startZ`** |
| 124 | 31 | `Src[15]` | HIDWORD | `a1+54576` | **`endX`** |
| 128 | 32 | `Src[16]` | LODWORD | `a1+54584` | **`endY`** |
| 132 | 33 | `Src[16]` | HIDWORD | `a1+54592` | **`endZ`** |
| 148 | 37 | `Src[18]` | BYTE4 | `a1+4600` | **`motionModel`**（>0.5） |
| 152 | 38 | `Src[19]` | LODWORD | `a1+4616` | **`motionPlayback`** |
| 156 | 39 | `Src[19]` | HIDWORD | `a1+4624` | **`motionEasing`** |
| 172 | 43 | `Src[21]` | HIDWORD | `a1+4632` | **`centerX`** |
| 176 | 44 | `Src[22]` | LODWORD | `a1+4640` | **`centerY`** |
| 180 | 45 | `Src[22]` | HIDWORD | `a1+4648` | **`centerZ`** |
| 184 | 46 | `Src[23]` | LODWORD | `a1+4656` | **`radiusEnd`** |
| 188 | 47 | `Src[23]` | HIDWORD | `a1+4664` | **`heightEnd`** |
| 192 | 48 | `Src[24]` | LODWORD | `a1+4672` | **`turns`** |
| 196 | 49 | `Src[24]` | HIDWORD | `a1+4680` | **`sweepEnd`** |
| 200 | 50 | `Src[25]` | LODWORD | `a1+4688` | **`figureWidth`** |
| 1264 | 158 | `Src[158]` | LODWORD | `a1+54608` | **`extent`** |
| 1268 | 158 | `Src[158]` | HIDWORD | `a1+54616` | **`environmentSize`** |

---

## 3. 特殊字段（非宿主参数，引擎内部生成）

| 字节 | 内容 | 说明 |
|---|---|---|
| 16–19 | `v115`（4 字节） | 某个缓存的 float，`Src[1]`/`Src[2]` 多处复用 |
| 24 | `a1+54384` | `v30 = a1+54372`，指向内部状态 |
| 32 | `a1+54408` | `v30` 的副本 |
| 40 | `a1+54432` | `v30` 的副本 |
| 48 | `a1+54440` | `>0.5` 判 bool |
| 49 | `a1+54361` | sticky byte |
| 51 | `a1+54364` | sticky byte |
| 60 | `v16` | 引擎内部指纹（写进 `Src[6].BYTE1`） |
| 84–95 | `v15` 的 12 字节 | 某个 12 字节结构拷贝 |
| 152–155 | `v20` / `v17`,`v18` | `a1+54280` / `a1+54284` |
| 160 | `a1+54300` | 内部状态 |
| 1264+ | `a1+54608` / `a1+54616` | `extent` / `environmentSize` |
| 1272 | `a1+54792` | `>0.5` 判 bool → `Src[157].LOBYTE` |
| 1276 | `a1+54784` | 与 `Src[156].HIDWORD` 比较 |
| 1296 | `v115` | `Src[168]` 起点 |
| 1300 | `a1+54760` | `Src[169].HIDWORD` |
| 1304 | `a1+54768` | `Src[170].LODWORD` = trailTime |
| 1305 | `a1+54776` | `Src[170].BYTE4` = onsetTrigger |
| 1288 | `a1+54880` | `Src[161]` = effectStrength |
| 1372 | `a1+54888` | `Src[172]` = colossusScale |
| 36 | `a1+54896` | `Src[4].HIBYTE` = **`monoMonitor`** |
| 144 | `a1+4600` | `Src[18].BYTE4` = motionModel 的 bool 形式 |
| 160–163 | `a1+54336/54340/54344` | `Src[20]` = 轨道锚点 XYZ |
| 216 | `a1+54308` | `Src[27]` = dirPhase（8 字节） |
| 208 | `a1+54320` | `Src[26]` = initPhaseOff（8 字节） |
| 224 | `a1+54316` | `Src[28].LODWORD` |
| 224 | `v95 + 1` | `Src[28].LODWORD` 的另一条路径（shapeId+1） |

---

## 4. `motionShape` 的 +5 变体（重要）

```c
// 原始：Src[8].LODWORD = motionShape
// 但有三条覆盖路径：
LODWORD(Src[8]) = (int)motionShape + 5;    // 路径 A：shape 存在时
LODWORD(Src[8]) = 5;                        // 路径 B：pathMode 覆盖
LODWORD(Src[8]) = 0;                        // 路径 C：无运动
```

> 这解释了 `agent.md` §3.7.2 里 `type` 的 0/4/5/6/7/8/9 编码：
> **内部 type = 外部 shape + 5**（shape 1..4 → type 6..9），
> 而 `type 5` 是 pathMode（自定义路径）专用，`type 0` 是无运动。
>
> 对照 §4.3 的映射表：
> `motionShape` 枚举 `Legacy/Spiral/Helix/Sweep/Figure Eight`（0..4）
> → 内部 type `0 / 6 / 7 / 8 / 9`

---

## 5. 未确认部分（约 290 项）

350 个 float 中，只有 33 项确认了宿主参数来源，其余是：
- 引擎内部状态（平滑器、计数器、缓存）
- 未命名/隐藏参数（`a1+54276`、`a1+54280`、`a1+54284`、`a1+54300`、`a1+54336/40/44`、`a1+57076`、`a1+58228` 等）
- 宿主时序结构（`Src[162..167]`，见 `agent.md` §3.7.7）
- padding / 保留

> **重实现时的判断标准**：凡是能对上宿主参数名的，必须 1:1 复现；
> 其余按 `agent.md` §3 的行为描述实现，不追求字节级一致。
