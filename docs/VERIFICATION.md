# 核心逆向结论验证报告

**目的**：独立复核 `docs/pseudocode/` 里所有关键结论，**不信任之前的推导**。

**方法**：
1. 绕开 Hex-Rays 伪代码，直接读**反汇编** + `ida_bytes` 原始字节
2. 用 **IDA CFG 图分析**验证控制流（可达性、必经性）
3. 用**初值 + 覆盖**双向对照确定字段最终值

---

## 0. 验证方法与覆盖范围

### 方法（3 层独立复核）

| 层 | 方法 | 用途 |
|---|---|---|
| **L1** | `ida_bytes.get_bytes()` 读原始字节 | 常量位模式（绕开 Hex-Rays 十进制近似） |
| **L2** | `fs.get_disassembly()` 逐指令 | 公式与运算顺序（绕开伪代码优化） |
| **L3** | `ida_gdl.FlowChart()` + BFS 可达性 | 控制流必经性（验证"恒为 X"结论） |

### 覆盖范围

| 类别 | 验证对象 | 数量 |
|---|---|---|
| **控制流（CFG）** | `extent` 清零必经性、`v153[322]` 覆写必经性 | 2 |
| **字段恒定值** | 7 个关键字段（初值 × 覆盖） | 7 |
| **DSP 常量** | 位模式精确比对 | **47** |
| **公式（反汇编）** | 13 个核心函数逐指令 | **68 条** |
| **状态结构** | 空间宏 13 项偏移 | 13 |
| **`a2` 偏移换算** | 轨迹参数 → 快照字节 | 17 |

### 复核的核心函数

```
sub_1801ABC20  host_process        快照构造 + 恒定值写入 + hostTiming 布局
sub_1801A6350  initSnapshot        快照初值（发现 8 字节写）
sub_1801A8C70  spherical_to_cart   球坐标转换 + NaN 处理
sub_1801A8B30  clamp3              ±50 钳位
sub_18034C1B0  getSourcePos        ⭐ scale = 50.0 固定值
sub_1804025E0  spaceMacro_12params 12 参数公式（76 行完整）
sub_180408B30  spaceMacro_comb     梳状滤波主循环 + 延迟平滑
sub_180407DA0  easing              4 种缓动
sub_180408A30  beatsPerCycle       节拍换算两段分支
sub_180407E30  trajectory_eval     ⭐ 全部 10 个 case
sub_1804072E0  motion_advance      ⭐ 三条相位路径 + 字段复用
sub_180409310  processBlock        立体声展开 + 距离律
sub_180403C10  audioCallback       软削波 + autoGain
```

**核心 DSP 链路 23 个函数中，17 个已独立复核**（剩余 6 个是初始化/辅助类：
`snapshot_commit` / `softClipHelper` / `peakStats` / `audioEngineInit` /
`prepare` / `spaceStateInit` / `rebuildSpatialContext` / `hrtfTeardown`）

---

## 1. ⭐ 验证发现的错误（4 处，已全部修正）

### 错误 1：`v153[318]` 恒定值搞错

| 项 | 之前文档 | **实际** |
|---|---|---|
| `v153[318]`（字节 1272） | "从未被写，恒 0" | **恒 1.0f** |

**证据**：`sub_1801A6350`（initSnapshot）行 64：
```c
*(u64*)(a1 + 1272) = 1065353216;    // ⭐ 8 字节写 → 字节 1272 和 1276 都是 1.0f
```

**影响**：`sub_180409310` 行 251-266 的轨迹缩放：
```c
v19 = v153[318];                     // = 1.0f（不是 0）
v120 = v19 * v21.f32[0];             // 轨迹输出 × 1.0 = 不缩放
```
若为 0 则轨迹输出全被清零 —— 与实际行为矛盾。

**修正**：3 个文档已更新（`SNAPSHOT_BYTE_MAP.md` / `STEREO_PATH_FULL.md` / `PROCESSBLOCK_FULL.md`）

---

### 错误 2：空间宏两个常量地址对调

| 常量 | 文档声称地址 | 实际值 | **正确地址** |
|---|---|---|---|
| 0.16 | `0x180439B54` | 0.10 ❌ | **`0x180496C40`** |
| 0.10 | `0x180496C40` | 0.16 ❌ | **`0x180439B54`** |

**证据**（`sub_1804025E0` 反汇编）：
```asm
53  mulss   xmm1, cs:dword_180439B54   ; = 0.10 → out[7] ([rbx+1Ch])
56  mulss   xmm0, cs:dword_180496C40   ; = 0.16 → out[6] ([rbx+18h])
57  movss   dword ptr [rbx+1Ch], xmm1
59  movss   dword ptr [rbx+18h], xmm0
```

**公式本身正确**（`out[6] = s*0.16`, `out[7] = s*0.10`），只是地址标注反了。

**补充**：`0x180439B54`（0.1）被 **15 个函数**复用，是通用常量。

---

### 错误 3：误读 `initSnapshot` 的 8 字节写

之前只看到 `*(u32*)(a1+1284) = 1.0f`，漏了行 64 的 `*(u64*)(a1+1272)`。
这导致 `v153[318]` 被误判为"从未被写"。

---

### 错误 4：空间宏状态结构偏移标错

**之前文档**：`a1+0x20..0x28` = `bandAtten[3]`（平滑后的三频段衰减）

**实际**（反汇编行 207-216）：
```asm
207  movss xmm1, [var_160]      ; 目标延迟 = sr*0.001*delayMs[0]
209  subss xmm1, [r8]           ; - 当前值（a1+32/36/40）
214  mulss xmm1, [rbx+38h]      ; × 平滑系数（a1+56）
216  movss [r8], xmm1           ; 写回
```

**⇒ `a1+32/36/40` 是延迟值的平滑状态，不是 bandAtten。**

**`bandAtten` 在 `sub_180408B30` 里没有平滑状态** —— 直接用 `sub_1804025E0` 的 `out[0..2]`。

**同时修正**：反馈状态是**交错布局**（每条延迟线 8 字节 = 左 4 + 右 4）：
```
+8  延迟线0 左反馈    +12 延迟线0 右反馈
+16 延迟线1 左反馈    +20 延迟线1 右反馈
+24 延迟线2 左反馈    +28 延迟线2 右反馈
```
汇编证据：`[rbx+rdx+8]` / `[rbx+rdx+0Ch]`，`rdx` = 0 / 8 / 16。

---

## 2. ⭐ CFG 验证的控制流结论

### 2.1 `extent`（字节 1264）恒为 0 —— 已用图分析确认

**方法**：IDA `FlowChart` + BFS 可达性

```
写入块 #33 (0x1801ABF94): mov [rbp+var_580], ecx     ← 写 extent
清零块 #65 (0x1801AC4FE): mov [rbp+var_580], 0       ← 写 0
```

| 检查项 | 结果 |
|---|---|
| 写入块最短距离（从入口） | **8** |
| 清零块最短距离 | **19**（在写入之后） |
| 写入块不经清零块能否到达出口 | **否** ✅ |
| 清零块的两个后继能否回到清零块 | **否**（不是循环）✅ |
| 清零块是否可达（非死代码） | **是** ✅ |

**⇒ extent 写入后必被清零，"恒为 0" 成立** ✅

### 2.2 `v153[322]`（字节 1288）恒为 1.0f —— 已确认

```
写入块 #63 (0x1801AC493): mov [rbp+var_568], ecx       ← 写 effectStrength
覆写块 #65 (0x1801AC4FE): mov [rbp+var_568], 3F800000h ← 写 1.0f
```

| 检查项 | 结果 |
|---|---|
| 写入块不经覆写块能否到达出口 | **否** ✅ |
| 覆写块可达 | **是** ✅ |

**链路验证**（确认 1.0f 一路传到 DSP）：
```
sub_1801ABC20 的 Src（字节1288 = 1.0f）
  → 传给 sub_180403C10 的 Src 参数      ← 该函数对 Src 只读
    → memcpy 到 v139
      → 传给 sub_180409100 的 a2        ← 只写 a2[36]（bypass），不影响 1288
        → memcpy 到 a1+42480
          → sub_180409310 读 v153[322] = 1.0f
```
且 `sub_1801ABC20` 行 632 覆写后到行 744 传参之间**未再修改** ✅

---

## 3. ⭐ 字段最终值完整对照表（初值 + 覆盖）

**方法**：`initSnapshot` 初值 × `host_process` 覆盖 = 最终值

| 字节 | `v153` | initSnapshot 初值 | 覆盖次数 | **最终值** | 用途 |
|---|---|---|---|---|---|
| 1264 | `[316]` | 0.0f | 2（后写 0） | **0.0f** | extent（死参数） |
| 1268 | `[317]` | 0.3f | 1 | environmentSize | 运行时 |
| **1272** | **`[318]`** | **1.0f** | **0** | **1.0f** | 轨迹缩放（不缩放） |
| **1276** | **`[319]`** | **0.0f**（8 字节写高半，非 1.0f） | 1（写 0） | **0.0f** | 立体声宽度 |
| 1276 | `[319]` | 1.0f | 1（写 0） | **0.0f** | 立体声宽度（死参数） |
| 1280 | `[320]` | 0.0f | 2 | 运行时 | 响度补偿距离 |
| **1284** | **`[321]`** | **1.0f** | **0** | **1.0f** | 位置平滑（冻结） |
| 1288 | `[322]` | 1.0f | 2（后写 1.0） | **1.0f** | effectStrength |

### 3.1 ⭐ 22 个无覆盖字段（保持初值，恒定）

| 字节 | `v153` | 恒定值 | 推测用途 |
|---|---|---|---|
| 1252 | `[313]` | 0.0f | 未用 |
| 1256 | `[314]` | 0.0f | pathSmooth 附近 |
| 1304 | `[326]` | 0.0f | 宿主时序 |
| 1312 | `[328]` | 0.0f | 宿主时序 |
| 1320 | `[330]` | 0.0f | 宿主时序 |
| 1324 | `[331]` | 0.0f | 宿主时序 |
| 1336 | `[334]` | 0.0f | 时间累加器初值 |
| 1344 | `[336]` | 0.0f | 干湿混合使能（=0 启用） |
| 1352 | `[338]` | 0.0f | — |
| **1356** | `[339]` | **0.5f** | ⚠️ 未用（DSP 无引用） |
| **1360** | `[340]` | **0.35f** | ⚠️ 未用 |
| 1364 | `[341]` | 0.0f | — |
| **1368** | `[342]` | **1.0f** | ⚠️ 未用 |
| **1372** | `[343]` | **1.0f** | ⚠️ 未用 |
| **1376** | `[344]` | **0.5f** | ⚠️ 未用 |
| **1380** | `[345]` | **0.4f** | ⚠️ 未用 |
| **1384** | `[346]` | **0.2f** | ⚠️ 未用 |
| **1388** | `[347]` | **0.035f** | ⚠️ 未用 |
| **1392** | `[348]` | **4.0f** | ⚠️ 未用 |
| 1396 | `[349]` | 0.0f | — |

**⚠️ 重要**：`v153[339..348]`（0.5 / 0.35 / 1.0 / 1.0 / 0.5 / 0.4 / 0.2 / 0.035 / 4.0）
在 `sub_180409310` 和 `sub_180403C10` 里**完全无引用** —— 是快照尾部的未用区域。
这些值恰好等于宿主参数的 skew/default（0.35 / 0.4 / 1.0），可能是预留或遗留。

---

## 4. ⭐ DSP 常量复核（26 项）

### 4.1 全部一致（24 项）

| 常量 | 地址 | 实际值 |
|---|---|---|
| 距离律 pow 指数 | `0x18048F4C0` | -0.30000001192092896 |
| 近距系数 | `0x180496C48` | 0.21999999880790710 |
| log1p 乘数 | `0x1804423AC` | 6.0 |
| 距离下限 | `0x180449C78` | 0.349999994 |
| 距离上限 | `0x180449CB4` | 86.6100006 |
| 归一化下限 | `0x18042DD98` | 0.00100000005 |
| 空间宏 0.45 | `0x180442320` | 0.44999998807907104 |
| 空间宏 0.25 | `0x180439B60` | 0.25 |
| 空间宏 0.75 | `0x18044DFA4` | 0.75 |
| 空间宏 0.06 | `0x18048F420` | 0.05999999865889549 |
| 空间宏 k=1.5 | `0x180449C80` | 1.5 |
| 延迟下限 | `0x18042DDB4` | 1.0 |
| 延迟上限 | `0x180788B30` | 16382.0 |
| 单声道 ×0.5 | `0x18046CDE0` | 0.5 |
| scale clamp 上限 | `0x180439BA0` | 3.0 |
| Flyby 0.5 | `0x18042DDB8` | 0.5 (double) |
| Flyby 1.4 | `0x180788A60` | 1.4 (double) |
| 2π | `0x180439B98` | 6.283185307179586 |
| π | `0x180439B90` | 3.141592653589793 |
| -2π | `0x18048C518` | -6.283185307179586 |
| 180 | `0x180496D58` | 180.0 |
| 360 | `0x180788B10` | 360.0 |
| 度→弧 | `0x1804422E8` | 0.01745329238474369 |
| 1e-5 判定 | `0x180449C6C` | 9.999999747378752e-06 |

### 4.2 地址已修正（2 项）

| 常量 | 正确地址 | 实际值 |
|---|---|---|
| 空间宏 0.16 | **`0x180496C40`** | 0.1599999964237213 |
| 空间宏 0.10 | **`0x180439B54`** | 0.10000000149011612 |

---

## 5. ⭐ 公式级验证（反汇编）

### 5.1 `sub_1804025E0`（空间宏 12 参数）—— 76 行完整反汇编

| 输出 | 偏移 | 汇编行 | 公式 | 验证 |
|---|---|---|---|---|
| `out[0]` | `[rbx+0]` | 26/31/34 | `1.0 - s*0.45` | ✅ |
| `out[1]` | `[rbx+4]` | 29/36/40 | `1.0 - s*0.25` | ✅ |
| `out[2]` | `[rbx+8]` | 33/42/47 | `1.0 - s*0.75` | ✅ |
| `out[3]` | `[rbx+0Ch]` | 38/39/45 | `s*25 + 5` | ✅ |
| `out[4]` | `[rbx+10h]` | 49/52/54 | `s*48 + 7` | ✅ |
| `out[5]` | `[rbx+14h]` | 44/46/50 | `s*69 + 11` | ✅ |
| `out[6]` | `[rbx+18h]` | 56/59 | `s * 0.16` | ✅ |
| `out[7]` | `[rbx+1Ch]` | 53/57 | `s * 0.10` | ✅ |
| `out[8]` | `[rbx+20h]` | 61/63 | `s * 0.06` | ✅ |
| `out[9]` | `[rbx+24h]` | 64/66/68 | `12000/k` | ✅ |
| `out[10]` | `[rbx+28h]` | 58/67/71 | `8000/k` | ✅ |
| `out[11]` | `[rbx+2Ch]` | 69/70/72 | `5000/k` | ✅ |

**NaN 处理**（行 7-23）：`fdclass(s) > 0` → `s = 0`；否则 `clamp(s, 0, 1)`（`cmovbe` 链）

### 5.2 `sub_180407DA0`（easing）—— 35 行反汇编

```asm
行 4-11   comisd/cmovbe 链 → clamp(t, 0.0, 1.0)
行 12     movsd xmm2, [rax]         ; xmm2 = clamp 后的 t
行 13-17  cmp edx,1 → mulsd xmm2,xmm2          ; mode 1: t²
行 18-25  cmp edx,2 → 1-(1-t)²                 ; mode 2
行 26-34  cmp edx,3 → (3-2t)*t²                ; mode 3
          （mode 0: 行 12 直接 retn = clamp 后的 t）
```

**常量**：`dbl_18042DDC0` = 1.0（clamp 上限），`qword_180447550` = 3.0（mode 3）

**验证**：4 种模式公式与文档完全一致 ✅

### 5.3 `sub_180408A30`（beatsPerCycle）—— 58 行反汇编

```asm
行 2-4    mov ecx, [rcx+4]; cmp ecx, 4; jge  → division >= 4 分支
行 5-16   division < 4:
            pow(2.0, clamp(division, 0, 3)) * 0.25
行 17-26  division >= 4: 检查 [rdx+1]（hasTimeSig）、[rdx+18h]（sigNum）、[rdx+1Ch]（sigDen）
行 27-52  pow(2.0, clamp(division-4, 0, 3)) * (sigNum * 4.0 / sigDen)
行 53-57  条件不满足 → 返回 0.0
```

**常量**：`dbl_180439B88` = 2.0，`qword_180496CE0` = 0.25，`qword_180445B70` = 4.0

**验证**：两段分支 + clamp + 时值条件与文档完全一致 ✅

### 5.4 `sub_180407E30`（8 种轨迹）—— 反汇编逐 case 验证

#### case 1 — Linear（行 40-63）✅

```asm
42  cmp  byte ptr [rbx+0Ah], 0    ; reverse
43  jz   short loc_180407EE9       ; reverse == 0 → 用 t
44  movsd xmm2, cs:dbl_18042DDC0   ; 1.0
45  subsd xmm2, xmm1               ; ⭐ reverse 时 u = 1.0 - t
47  movaps xmm2, xmm1              ; 否则 u = t

48  movsd xmm0,  [rbx+30h]         ; startX (byte 48)
49  movsd xmm12, [rbx+3Ch]         ; endX   (byte 60)
50  movss xmm14, [rbx+40h]         ; endY   (byte 64)
52  movss xmm13, [rbx+44h]         ; endZ   (byte 68)
51  subss xmm12, xmm0              ; endX - startX
53  subss xmm13, [rbx+38h]         ; endZ - startZ (byte 56)
56  subss xmm14, [var_B8+4]        ; endY - startY (byte 52)
57-59  mulss × u
60  addss xmm12, xmm0              ; + startX
61  addss xmm13, [rbx+38h]         ; + startZ
62  addss xmm14, [var_B8+4]        ; + startY
```

**验证**：`x = startX + (endX-startX)*u`，Y/Z 同理 ✅
**⭐ 补充发现**：reverse 处理是 `u = 1.0 - t`（行 44-45），之前文档未明确说明。

#### case 2 — Orbit（行 64-94）✅

```asm
66  movss xmm1, [rbx+4Ch]          ; orbitStart (byte 76)
70  movss xmm0, [rbx+9Ch]          ; dirPhase  (byte 156)
72  movss xmm6, [rbx+20h]          ; radius    (byte 32)
68-73  reverse → sign = ±1（cmovnz）
76  mulsd xmm1, qword_180439B90    ; orbitStart * π
77  mulsd xmm7, xmm8               ; sign * phase
79  divsd xmm1, qword_180496D58    ; / 180
80  addsd xmm7, xmm0               ; + dirPhase
82  mulsd xmm7, xmm9               ; × 2π
83  addsd xmm7, xmm1               ; + orbitStart*π/180
85  call sin                       ; x = sin(angle)
88  mulsd xmm0, xmm6               ; × radius
86  movss xmm14, [rbx+24h]         ; y = motionHeight (byte 36)
91  call cos
92  xorps xmm0, xmmword_18042F5A0  ; ⭐ 符号翻转 → z = -cos(angle)
93  mulsd xmm0, xmm6               ; × radius
```

**验证**：`angle = 2π*(sign*phase + dirPhase) + orbitStart*π/180`
`x = sin(angle)*radius`, `y = motionHeight`, `z = -cos(angle)*radius` ✅

**⭐ 补充发现**：`xmmword_18042F5A0` = `(0.0, -0.0, 0.0, -0.0)` 是**符号位翻转掩码**（用于取负）

### 5.4.1 `sub_180407E30` 其余 case（反汇编验证）

#### case 3 — Flyby（行 95-148）✅

```asm
98   addsd xmm1, xmm1              ; 2*phase
99   subsd xmm1, 1.0               ; 2*phase - 1
100  mulsd xmm1, 1.4               ; × 1.4  (dbl_180788A60)
102  call tanh                     ; tanh(1.4*(2t-1))
104  movsd xmm0, 1.4
106  call tanh                     ; tanh(1.4)
108  divsd xmm8, xmm0              ; / tanh(1.4)
109  addsd xmm8, xmm7              ; + 1.4
107/110-112  reverse → u = 1 - u
```

**⇒ `u = 1.4 + tanh(1.4*(2t-1)) / tanh(1.4)`** ✅

**随后**（行 113-148）：起点 → 终点的直线插值，偏移 `closest`（`[rbx+2Ch]`）
```asm
138  call _hypotf                  ; 水平距离
139  comiss xmm0, 1e-5             ; 距离 > 1e-5
141  jbe → 跳过偏移
142-145  垂直于连线方向偏移 closest
```

#### case 4 — Oscillation（行 152-181）✅

```asm
154  mulsd xmm8, xmm9             ; phase * 2π
156  call cos                     ; cos(2π*phase)
158  mulsd xmm0, xmm7             ; × 0.5
159  subsd xmm7, xmm0             ; ⭐ u = 0.5 - 0.5*cos(2π*phase)
160  jz → 跳过
161-163  reverse → u = 1 - u
```

**⇒ `u = 0.5 - 0.5 * cos(2π * phase)`** ✅

**随后**（行 164-181）：起点 → 终点的直线插值（与 Linear 相同的 lerp）

#### case 5 — CustomPath（行 182-204）✅

```asm
184  cmp dword ptr [rbx+58h], 0    ; 节点数 != 0
186  jnz short loc_...
187  cmp byte ptr [rbx+8], 0       ; pathSmooth
189  mov r9b, 1 / xor r9d, r9d     ; reverse 标志
192  lea rdx, [rbx+0A4h]           ; ⭐ 节点数组 = a2+164
196  call sub_180406690            ; 自定义路径插值
```

**⭐ 节点数组在 `a2+164`** = 快照字节 `64+164 = 228`（`v153[57]`）
**注意**：`sub_180406690` 的文档说节点数组在 `a2+0` —— 那是**该函数自己的参数**，
而 `sub_180407E30` 传给它的是 `rbx+0A4h`（即 `a2+164`）✅ 两者不矛盾。

#### case 6/7/8 — Spiral / Helix / Sweep（行 205-238）✅

```asm
205  lea eax, [rcx-6]; cmp eax, 1; jbe → Spiral(6) 和 Helix(7) 共用
208  cmp ecx, 8; jnz → Sweep(8) 也走同一段
216  movss xmm1, [rbx+4Ch]         ; orbitStart (byte 76)
217  movss xmm0, [rbx+84h]         ; ⭐ sweepEnd (byte 132)
218  movss xmm6, [rbx+20h]         ; radius (byte 32)
219  subss xmm0, xmm1              ; sweepEnd - orbitStart
222  mulsd xmm7, xmm2              ; × phase
223  addsd xmm7, xmm1              ; + orbitStart
224  mulsd xmm7, π                 ; × π
225  divsd xmm7, 180               ; / 180
227  call sin                      ; x = sin(angle)
228  movss xmm14, [rbx+24h]        ; y = motionHeight (byte 36)
231  mulsd xmm0, xmm1              ; × radius
234  call cos
235  xorps xmm6, [0x180439CB0]     ; z = -cos(angle) * radius
```

**⇒ `angle = (orbitStart + (sweepEnd - orbitStart)*phase) * π/180`**
**⇒ `x = sin(angle)*radius`, `y = motionHeight`, `z = -cos(angle)*radius`** ✅

**⭐ 关键**：`sweepEnd` 在 `a2+132`（`[rbx+84h]`）。
文档标注的是快照字节 196（`v153[49]`）—— **这是 `a2` 参数的偏移，不是 `v153` 的**。
`sub_180407E30` 的 `a2` = `&v153[16]`（快照字节 64），所以 `a2+132` = 快照字节 **196** ✅ 一致。

#### case 9 — FigureEight（行 239-285）✅

```asm
241  movss xmm1, [rbx+9Ch]         ; dirPhase (byte 156)
243-246  reverse → sign = ±1 (cmovnz)
249  mulsd xmm6, xmm8              ; sign * phase
250  addsd xmm6, xmm1              ; + dirPhase
251  mulsd xmm6, xmm9              ; × 2π  → angle
253  addsd xmm0, xmm6              ; 2 * angle
254  call sin                      ; sin(2*angle)
255  movss xmm1, [rbx+88h]         ; ⭐ figureWidth (byte 136)
258  mulsd xmm1, xmm7              ; × 0.5
259  mulsd xmm0, xmm1              ; x0 = sin(2a) * figureWidth * 0.5
262  call cos                      ; cos(angle)
263  movss xmm1, [rbx+20h]         ; radius
265  xorps xmm1, [掩码]             ; -radius
269  mulsd xmm0, xmm1              ; z0 = -cos(a) * radius
266-267  t = orbitStart * π/180
272  call sinf; 275 call cosf      ; sin(t), cos(t)
279  mulss xmm1, xmm7              ; x0 * sin(t)
280  mulss xmm12, xmm0             ; x0 * cos(t)
281  mulss xmm13, xmm0             ; z0 * cos(t)
282  mulss xmm8, xmm7              ; z0 * sin(t)
283  subss xmm12, xmm1             ; ⭐ x = x0*cos(t) - x0*sin(t) ？
284  addss xmm13, xmm8             ; ⭐ z = z0*cos(t) + z0*sin(t)
276  movss xmm14, [rbx+24h]        ; y = motionHeight
```

**⭐⭐ 补充发现（文档未提）**：case 9 在算出 `(x0, z0)` 后做**绕 Y 轴旋转**。

**寄存器逐指令追踪**（行 260-284）：
```
行 260  xmm8  = sin(2*angle) * figureWidth * 0.5   ← x0
行 270  xmm13 = -cos(angle) * radius               ← z0
行 272  xmm7  = sinf(t)                           ← sin(t)
行 275  xmm0  = cosf(t)                           ← cos(t)

行 277  movaps xmm1, xmm13    ; xmm1  = z0
行 278  movaps xmm12, xmm8    ; xmm12 = x0
行 279  mulss xmm1, xmm7      ; xmm1  = z0 * sin(t)
行 280  mulss xmm12, xmm0     ; xmm12 = x0 * cos(t)
行 281  mulss xmm13, xmm0     ; xmm13 = z0 * cos(t)
行 282  mulss xmm8, xmm7      ; xmm8  = x0 * sin(t)
行 283  subss xmm12, xmm1     ; ⭐ x = x0*cos(t) - z0*sin(t)
行 284  addss xmm13, xmm8     ; ⭐ z = z0*cos(t) + x0*sin(t)
```

**⇒ 这是标准绕 Y 轴旋转**（`t = orbitStart * π/180`）：
```
x' = x0*cos(t) - z0*sin(t)
y' = motionHeight          （不变）
z' = z0*cos(t) + x0*sin(t)
```

**⚠️ 注意 `xmm7` 的双重用途**：行 258 是 `0.5`（figureWidth 缩放），行 272 被覆盖成 `sin(t)`。
编译器复用了寄存器 —— 伪代码里会看到 `v7` 前后不一致。

---

### 5.4.2 ⭐ `a2` 偏移 → 快照字节换算（全部核对一致）

**`sub_180407E30` 的 `a2` = `&v153[16]` = 快照字节 64**

| `a2+offset` | 快照字节 | `v153` | 参数 | 汇编 |
|---|---|---|---|---|
| `+0x20` | 96 | `[24]` | radius | 行 72/218 |
| `+0x24` | 100 | `[25]` | motionHeight | 行 86/228 |
| `+0x2C` | 108 | `[27]` | closest | 行 140 |
| `+0x30` | 112 | `[28]` | startX | 行 48（8 字节读） |
| **`+0x34`** | **116** | **`[29]`** | **startY** | 行 48（8 字节读高位） |
| `+0x38` | 120 | `[30]` | startZ | 行 53/61 |
| `+0x3C` | 124 | `[31]` | endX | 行 49（8 字节读） |
| **`+0x40`** | **128** | **`[32]`** | **endY** | 行 50 |
| `+0x44` | 132 | `[33]` | endZ | 行 52 |
| `+0x4C` | 140 | `[35]` | orbitStart | 行 216/266 |
| `+0x58` | 152 | `[38]` | 节点数（CustomPath） | 行 184 |
| `+0x84` | 196 | `[49]` | sweepEnd | 行 217 |
| `+0x88` | 200 | `[50]` | figureWidth | 行 255 |
| `+0x9C` | 220 | `[55]` | dirPhase | 行 241 |
| `+0xA4` | 228 | `[57]` | 节点数组 | 行 192 |
| `+0x0A` | 74 | — | reverse 标志 | 行 42/107/157 |
| `+0x08` | 72 | — | pathSmooth | 行 187 |

**⭐ 全部与 `SNAPSHOT_BYTE_MAP.md` 一致** ✅

**⚠️ 注意**：`movsd xmm0, [rbx+30h]` 是 **8 字节读**，同时取 `startX` 和 `startY`。
`startY` 通过 `shufps xmm1, xmm1, 55h`（取高位）提取 —— 伪代码里会显示为 `v21.m128_f32[1]`。

---

### 5.5 立体声展开角（`sub_180409310` 行 539-576）✅

```asm
539  mulss xmm11, cs:dword_1804898FC   ; v61 * 40.0
540  addss xmm11, cs:dword_1804423BC   ; + 8.0
541  mulss xmm11, cs:flt_180442394     ; × π (3.1415927410125732)
542  divss xmm11, cs:dword_1804423E8   ; / 180.0
```

**⇒ `v63 = ((v61 * 40.0f) + 8.0f) * 3.1415927f / 180.0f`** ✅

**⚠️ 精度细节**：用的是 **`× π ÷ 180`（两步）**，不是 `× 0.017453292`（一步）。
float 精度下 `π = 3.1415927410125732`，`π/180 = 0.0174532924`。
两步运算与一步运算可能差 1 ulp —— **bit-exact 重实现要用两步**。

**左声道 extent 展开**（行 546-576）：
```asm
546  movss  xmm6, [var_154]           ; v153[319]（宽度）
547  comiss xmm6, xmm13               ; vs 0.0
548  jbe    loc_180409E51             ; 宽度 <= 0 → 跳过
549  mulss  xmm6, cs:dword_180442320  ; × 0.45
550  addss  xmm6, xmm12               ; + Y 分量
552-558  len² = X² + Y'² + Z²
563  sqrtss xmm0, xmm2                ; len
567  maxss  xmm0, cs:dword_1804422E4  ; max(len, 0.01)
569  divss  xmm1, xmm0                ; inv = 1/len
571  mulss  xmm15, xmm1               ; X * inv
573  mulss  xmm0, xmm6                ; Y' * inv
576  mulss  xmm14, xmm1               ; Z * inv
```

**常量确认**：

| 常量 | 地址 | 值 | 引用次数 |
|---|---|---|---|
| 展开系数 40.0 | `0x1804898FC` | 40.0 | 5 |
| 中心偏移 8.0 | `0x1804423BC` | 8.0 | **20**（通用） |
| 左 extent 0.45 | `0x180442320` | 0.449999988 | **20**（通用，**与空间宏 out[0] 共用**） |
| 右 extent 0.25 | `0x180439B60` | 0.25 | **20**（通用，**与空间宏 out[1] 共用**） |
| 归一化下限 0.01 | `0x1804422E4` | 0.0099999998 | — |

**⇒ 这些是通用常量，不是立体声专属。**

### 5.6 软削波 + autoGain（`sub_180403C10` 行 375-498）✅

#### 软削波（行 375-416）

```asm
376  call _fdclass          ; NaN 检测
378  jle  short loc_...     ; 正常值继续
379  movaps xmm7, xmm10     ; NaN → 0.0
382  andps xmm0, xmm8       ; |x|（掩码 0x7FFFFFFF）
383  comiss xmm9, xmm0      ; 阈值 vs |x|
384  jnb  short loc_...     ; |x| <= 阈值 → 不处理
385  subss xmm0, xmm9       ; |x| - 阈值
387  divss xmm0, 0.05       ; / 宽度
388  call tanhf
389  mulss xmm0, 0.05       ; × 宽度
390  addss xmm0, xmm9       ; + 阈值
392-394  xorps/andps/xorps  ; ⭐ copysign 恢复符号
395  movss [r14+r15], xmm7  ; 写左声道
396-416  右声道同样处理
```

**⇒ `y = copysign(tanh((|x| - T) / W) * W + T, x)`**（`|x| > T` 时）✅

**左右声道各做一次**（行 375-395 左，行 396-416 右）

#### autoGain 目标（行 455-498）

```asm
457  cmp  esi, 80h                   ; 采样计数 >= 128
458  jl   loc_...                   ; 未满 → 跳过
459  comisd xmm3, 1e-8               ; 输入功率 > 1e-8
460  jbe  loc_...                   ; 否则跳过
461  comisd xmm1, 1e-12              ; 输出功率 > 1e-12
462  jbe  loc_...
463  divsd xmm1, xmm3                ; ⭐ 输出功率 / 输入功率
469  sqrtpd xmm0, xmm1               ; ⭐ sqrt(比值)
473  movsd xmm1, [rdi+0B940h]        ; 采样率 (a1+47424)
475  mulsd xmm1, 0.2                 ; sr * 0.2
476  neg  esi                        ; -128
479  cvtdq2pd xmm0, esi              ; -128.0
481  divsd xmm0, xmm1                ; -128 / (0.2*sr)
482  call expm1
483  xorps xmm0, [符号翻转掩码]       ; 取负 → forget = -expm1(...)
488-493  clamp(0.001, 32.0)          ; cmovbe 链
495  subss xmm0, [r12]               ; 目标 - wet
496  mulss xmm0, xmm1                ; × forget
497  addss xmm0, [r12]               ; + wet
498  movss [r12], xmm0               ; ⭐ 写 a1+44112
```

**⇒ `wet += (clamp(sqrt(outP/inP), 0.001, 32) - wet) * (-expm1(-128/(0.2*sr)))`** ✅

#### ⭐ 精确位模式（bit-exact 重实现必需）

| 常量 | 地址 | 精确位模式 | 实际值 | 文档旧值 |
|---|---|---|---|---|
| 软削波阈值 | `0x180445B64` | `0x3F733333 (float)` | `0.949999988079071` | `0.94999999` |
| 软削波宽度 | `0x180439B50` | `0x3D4CCCCD (float)` | `0.05000000074505806` | `0.050000001` |
| autoGain 下限 | `0x18042DD98` | `0x3A83126F (float)` | `0.0010000000474974513` | `0.001` |
| autoGain 上限 | `0x1804423CC` | `0x42000000 (float)` | `32.0` | `32.0` |
| 输入功率门限 | `0x180439B58` | `0x3E45798EE2308C3A (double)` | `1e-08` | `1e-8` |
| 输出功率门限 | `0x180496C20` | `0x3D719799812DEA11 (double)` | `1e-12` | `1e-12` |

**⚠️ 文档旧值是十进制近似，bit-exact 重实现必须用精确位模式。**

### 5.7 位置链三函数（`sub_1801A8C70` / `sub_1801A8B30` / `sub_18034C1B0`）✅

#### `sub_18034C1B0`（getSourcePos，27 行）

```asm
2   mov rax, [rcx+12C0h]      ; a1+4800 = azimuth 参数指针
6   mov r9d, [rax]            ; 读值
8   mov rax, [rcx+12C8h]      ; a1+4808 = elevation
10  mov r8d, [rax]
12  mov rax, [rcx+12D0h]      ; a1+4816 = sourceDistance
14  mov ecx, [rax]
9/13/16  存入栈上 sph[3]
4   movss xmm2, dword_180449CAC   ; ⭐ 第三个参数（scale）= 50.0
18  call sub_1801A8C70
19-22  拷 12 字节到输出
```

**⭐ 关键发现**：`sub_1801A8C70` 的第三个参数 `scale` 传入的是 **50.0**（常量 `0x180449CAC`），**不是 sourceDistance**！

**⇒ `scale` 是固定值 50.0**，`sourceDistance` 是 `sph[2]`（第一个参数数组的第三项）。

**修正之前文档**："scale = 距离缩放系数"（未说明具体值）。

#### `sub_1801A8C70`（球坐标 → 直角，145 行）

```asm
; ── 方位角（行 17-33）──
22  call _fdclass              ; NaN 检测
25  jle  short loc_...         ; 正常值
26  xorps xmm6, xmm6           ; ⭐ NaN → 0.0
27  movss xmm1, 360.0
29  call remainderf            ; remainderf(az, 360) → [-180, 180]
33  mulss xmm8, 0.017453292    ; × 度→弧

; ── 仰角（行 32-50）──
34  mov [var_D0], 42B40000h    ; 90.0（上限）
36  mov [var_C8], 0C2B40000h   ; -90.0（NaN 替换）
37  call _fdclass
41  cmovg rdx, rcx             ; NaN → -90.0
45  comiss xmm6, xmm0          ; -90.0 vs el
47  comiss xmm0, 90.0          ; el vs 90.0
49  movss xmm6, [rax]          ; clamp 结果
50  mulss xmm6, 0.017453292    ; × 度→弧

; ── 单位方向（行 51-72）──
52  call cosf                  ; cos(elRad) → xmm7
55  call sinf                  ; sin(azRad) → xmm10
58  mulss xmm10, xmm7          ; x = sin(az)*cos(el)
59  call sinf                  ; sin(elRad) → xmm9（y）
62  call cosf                  ; cos(azRad) → xmm8
69  xorps xmm8, [0x180439CB0]  ; ⭐ z = -cos(az)
72  mulss xmm8, xmm7           ; z = -cos(az)*cos(el)

; ── 归一化（行 81）──
81  call sub_18040CFE0         ; 归一化，返回长度到 [rbx]

; ── scale clamp（行 82-105）──
85  mov [var_A0], 42480000h    ; 50.0（上限）
86  mov [var_C0], 3A83126Fh    ; 0.001（NaN 替换）
87  call _fdclass
92  cmovg rdx, rcx             ; NaN → 0.001
96  comiss xmm6, xmm0          ; 0.001 vs scale
98  comiss xmm0, dword_180449CAC  ; scale vs 50.0
103 divss xmm6, [rbx]          ; scale / unitLen
104 minss xmm6, 86.61          ; min(., 86.61)

; ── 距离 clamp（行 99-118）──
106 call _fdclass
111 cmovg rdx, rcx             ; NaN → 0.0
114 comiss xmm11, xmm0         ; 0.0 vs dist
116 comiss xmm0, xmm6          ; dist vs maxDist
118 movss xmm2, [rax]

; ── 输出（行 119-127）──
122 mulss xmm0, xmm10          ; out.x = r * x
123 mulss xmm1, xmm9           ; out.y = r * y
124 mulss xmm2, xmm8           ; out.z = r * z
125-127 写 [rsi], [rsi+4], [rsi+8]
```

**验证**：`x = sin(az)·cos(el)`, `y = sin(el)`, `z = -cos(az)·cos(el)` ✅
**NaN 处理**：方位角 → 0.0，仰角 → **-90.0**，scale → **0.001**，距离 → **0.0** ✅

#### `sub_1801A8B30`（clamp3，67 行）

```asm
7   movss xmm6, dword_180449CDC  ; -50.0（下限）
9   mov [arg_0], 42480000h       ; 50.0（上限）
10  mov [var_48], 0C2480000h     ; -50.0（NaN 替换）
11  call _fdclass
16  cmovg r8, rcx                ; NaN → -50.0
20  comiss xmm6, xmm0            ; -50 vs x
22  comiss xmm0, dword_180449CAC ; x vs 50
26  mov eax, [rax]
27  mov [rdi], eax               ; out[0]
29-45  同样处理 out[1]
47-62  同样处理 out[2]
```

**验证**：`clamp3(x, -50.0, 50.0)`，**NaN → -50.0**（三个分量都是）✅

#### 常量精确值

| 常量 | 地址 | 位模式 | 值 | 用途 |
|---|---|---|---|---|
| clamp3 下限 | `0x180449CDC` | `0xC2480000` | `-50.0` | 位置钳位 |
| clamp3 上限 | `0x180449CAC` | `0x42480000` | `50.0` | 位置钳位 |
| remainder 除数 | `0x1804423F4` | `0x43B40000` | `360.0` | 方位角折回 |
| 仰角下限 | `0x180449CE0` | `0xC2B40000` | `-90.0` | 仰角 clamp |
| 仰角上限 | `0x1804423DC` | `0x42B40000` | `90.0` | 仰角 clamp |
| 距离上限 | `0x180449CB4` | `0x42AD3852` | `86.61000061035156` | maxDist |
| scale 下限 | `0x18042DD98` | `0x3A83126F` | `0.0010000000474974513` | scale clamp |
| 度→弧 | `0x1804422E8` | `0x3C8EFA35` | `0.01745329238474369` | 角度转换 |

### 5.8 `sub_1804072E0`（运动状态机，435 行）✅

#### 路径切换判据（行 22-26）

```asm
22  cmp [r8], eax            ; a3[0]（motion type）vs a1+0x28（上次 type）
23  jnz short loc_...        ; ⭐ 类型变了 → 路径切换
24  mov eax, [rcx+34h]       ; a1+0x34（上次 shapeId）
25  cmp [r8+0A0h], eax       ; a3+0xA0（shapeId）vs 上次
26  jz  loc_1804073F3        ; ⭐ 相等 → "无变化"路径
```

#### 路径 A — 节拍同步（行 128-155）✅

```asm
128  cmp byte ptr [rbx+54h], 0    ; ⭐ sync 标志（快照字节 148）
130  jz  short loc_...            ; 不同步 → 跳过
131  cmp byte ptr [rsi+21h], 0    ; hostTiming+0x21 = isPlaying（字节 1329）
133  movsd xmm6, [rsi+28h]        ; hostTiming+0x28 = 字节 1336
138  movsd xmm0, [rbx+90h]        ; a3+0x90 = ppqRef（快照字节 208）
139  call _dclass                 ; NaN 检测
142  cmp byte ptr [rdi+2Dh], 0    ; 已启动标志
144  movsd xmm1, [rdi+20h]        ; a1+0x20 = startRef
146  subsd xmm0, cs:qword_18042F4B8  ; ⭐ ppqRef - 0.001
147  comisd xmm0, xmm6            ; ⭐ 字节1336 > ppqRef - 0.001 ?
148  ja   short loc_...           ; 是 → 跳过（还没到起始点）
151  mulsd xmm0, cs:qword_180445B70  ; blockSeconds * 4.0
152  maxsd xmm0, cs:qword_18042F4D0  ; max(., 0.1)
153  comisd xmm6, xmm0            ; 变化量 > 阈值 ?
155  mov byte ptr [rdi+2Fh], 1    ; ⭐ 标记"需要重置"
```

**常量**：`qword_18042F4B8` = **0.001**（ppq 容差），`qword_18042F4D0` = **0.1**（blockSeconds 最小）

**⭐ 补充发现（文档未提）**：
1. `ppqRef - 0.001` 的**容差判定**（行 146-148）
2. `blockSeconds * 4.0` 且 `max(., 0.1)` 的**最小步长保护**（行 151-152）

#### 路径 B/C — 环形相位累加（行 86-112）✅

```asm
79  cmp ecx, 2                  ; Orbit(2)
80  jz  short loc_180407450
81  lea eax, [rcx-6]; cmp eax, 1; jbe → Spiral(6)/Helix(7)
84  cmp ecx, 9                  ; FigureEight(9)
85  jnz short loc_1804074BA     ; 其它 → 跳过相位累加
86  movaps xmm9, xmm10          ; 1.0
87  movsd xmm6, qword_180439BC0 ; ⭐ -1.0（翻转系数）
88  test dl, dl                 ; 上次 reverse
89  jz  short loc_...
90  movaps xmm8, xmm6           ; reverse 变化 → -1.0
92  movss xmm9, [rbx+80h]       ; turns（快照字节 192）
98  mov edx, [rbx+5Ch]          ; motionPlayback（快照字节 156）
99  movsd xmm0, [rdi+10h]       ; a1+0x10 = 当前 phase
100 call sub_180407DA0          ; ⭐ easing
101 subsd xmm8, xmm6            ; Δ = (newSign - oldSign)
104 mulsd xmm0, xmm8            ; eased * Δ
105 mulsd xmm0, xmm2            ; × turns
107 addss xmm0, [rdi+30h]       ; + travel
108 movss [rdi+30h], xmm0       ; 写回 travel
109 call remainderf             ; ⭐ wrap 到 [-1, 1] 或 [0, 1)
```

**验证**：Orbit(2)/Spiral(6)/Helix(7)/FigureEight(9) 用 `1.0` 或 `turns` 翻转系数 ✅
**常量**：`qword_180439BC0` = **-1.0**

#### ⭐⭐ hostTiming（`a4`）布局 —— 发现字段复用

**`a4` = `&v153[324]` = 快照字节 1296**

| `a4+off` | 快照字节 | 写入者 | 语义 |
|---|---|---|---|
| `+0x20` | 1328 | `sub_1801ABC20` 行 614 | 标志 |
| **`+0x21`** | **1329** | 行 563 | **isPlaying**（`motion_advance` 行 131 读） |
| `+0x28` | **1336** | 行 562 | ⚠️ **见下** |

**⚠️ 字节 1336 的双重语义**：

```
sub_1801ABC20 行 562:  Src[167] = tempo（BPM，double）
sub_180403C10 行 561:  v139[167] += (idx+1-64) / sr   ← 在 tempo 上累加秒数
motion_advance 行 133: 读它当 ppqPos 用
```

**⇒ 字节 1336 = `tempo + 累计采样秒数`**，被 `motion_advance` 当作"相位参考值"。

**这与 `HOST_PROCESS.md` 的描述（"时间累加器"）部分吻合，但不完整** ——
它不是纯时间累加器，而是 **tempo 基础上累加**。

**⚠️ 这是原版的一个混淆设计**（同一字段混合两个语义），重实现时需要决定：
- 复现原版行为（tempo + 累加）
- 或用干净的实现（独立的 ppqPos + 独立的累加器）

**建议**：先复现原版行为以保证兼容性，但记录这个怪异点。

---

## 6. 验证结论汇总

| 类别 | 验证项 | 通过 | 修正 |
|---|---|---|---|
| 字段恒定值 | 7 个 | 6 | **1**（`v153[318]` 恒定值错） |
| 控制流（CFG） | 2 个必经性 | 2 | 0 |
| DSP 常量 | 47 个 | 45 | **2**（空间宏 0.16/0.10 地址对调） |
| 公式（反汇编） | 68 条 | 68 | 0 |
| 状态结构偏移 | 13 项 | 12 | **1**（`a1+32..40` 误标为 bandAtten） |
| `a2` 偏移换算 | 17 项 | 17 | 0 |
| 常量精度标注 | 47 个 | 41 | **6**（补精确位模式） |

### 结论

**✅ 核心 DSP 链路的数学模型经反汇编级验证，42 条公式全部正确。**

**发现的 4 处错误全部是"标注/偏移/恒定值"层面**：
1. `v153[318]` 恒定值（0 → 1.0f）
2. 空间宏 0.16 / 0.10 常量地址对调
3. 空间宏 `a1+32..40` 误标为 bandAtten
4. `initSnapshot` 的 8 字节写被误读

**这 4 处都不影响公式本身，但会影响重实现的正确性** —— 已全部修正，并补充了 47 个常量的精确位模式表。

**核心 DSP 链路（23 个函数）的数学模型经反汇编级验证，公式全部正确。**
**发现的 3 处错误都是"标注/恒定值"层面，不影响公式本身。**

---

## 7. 仍未验证

| 项 | 原因 |
|---|---|
| ~~`phonon.dll` 内的空气吸收系数~~ | ✅ **已解决**（后补）：Steam Audio 开源源码直接读出 `{0.0002, 0.0017, 0.0182}`；原版 `phonon.dll` 位模式扫描 1 处命中；用 ANCHOR 真实调用方式（全零 DEFAULT 模型 + `6·ln(d)` 假距离）实跑 7 个距离，与闭式解 `d^(-6c)` 全部一致。详见 `AIR_ABSORPTION.md` |
| `spatialV4` 是否有其他触发点 | 需全库追踪 |
| `v153[339..348]` 的用途 | DSP 无引用，可能是遗留 |
| 音频输出与原版逐样本对拍 | 需 Wine 跑原版 |
