# 发现日志

记录**每个结论是怎么推出来的**，以及**哪些假设被推翻过**。

> 为什么要有这个文件：逆向过程中最大的风险不是"没挖到"，而是**挖错了还自信满满**。
> 今天已经推翻自己 3 次，每次都是靠汇编或实测才发现。记下来，避免重复踩。

---

## 记录格式

每条记录包含：

| 字段 | 说明 |
|---|---|
| **结论** | 最终确认的事实 |
| **证据等级** | ⭐⭐⭐ 汇编/实测 / ⭐⭐ 伪代码+交叉验证 / ⭐ 伪代码单点 |
| **推导过程** | 怎么得到的 |
| **推翻的旧假设** | 之前错在哪（如果有） |

---

## 2026-12-03 ~ 04：整体架构

### D-001 插件身份 ⭐⭐⭐

| 项 | 值 |
|---|---|
| 名称 | ANCHOR |
| 厂商 | CROSSAXIS |
| 版本 | 1.0.0 |
| VST3 SDK | **"VST 3.8.0"** |
| 分类 | `Fx\|Spatial` |
| 内部代号 | `WONDRIFT` |

**推导**：
1. `sub_180019370`（metadata 注册）里的字符串常量
2. 编译产物 `moduleinfo.json` 对比
3. 二进制里 `kVstVersionString` = `"VST 3.8.0"`

**关键判断**：`"VST 3.8.0"` 说明用的是 **JUCE 9.0.4 自带的 VST3 SDK**，
不是独立 SDK 3.8.1（那个会输出 `"VST 3.8.1"`）。

---

### D-002 ParamID 算法 ⭐⭐⭐

**结论**：
```cpp
ParamID = (uint32) String::hashCode() & 0x7FFFFFFF
hashCode: result = 31 * result + charCode   (uint32 回绕)
```

**证据链**：
1. **JUCE 源码**：`convertJuceParameterId()` 里 `hash &= 0x7fffffff`
2. **JUCE 源码**：`HashGenerator<uint32>::multiplier = 31`
3. **原版汇编**：`sub_180041340` 第 13 行 `imul edi, 1Fh` = **×31**
4. **原版汇编**：`sub_18005D1D0` 里 `a2 != 0` 时 `& 0x7FFFFFFF`
5. **实测**：45 个参数全部匹配

**⚠️ 推翻的旧假设**：
- 一开始以为 ParamID 是 `paramIndex`（因为 `getVSTParamIDForIndex` 的字面意思）
- 实际上有 `#if JUCE_FORCE_USE_LEGACY_PARAM_IDS` 分支，默认走 hashCode

**教训**：函数名会骗人，必须看宏定义和实际分支。

---

### D-003 参数表：45 个，顺序交错 ⭐⭐⭐

**结论**：45 个参数，注册顺序**不是按类型分组**，而是按功能交错。

**推导**：
1. 从 `sub_1801AA310` 逐行提取 `sub_1801A7D60`（float）/`81F0`（bool）/`8440`（choice）调用
2. 两个循环点：行 268（`startX/Y/Z`+`endX/Y/Z`，6 个）、行 409（`centerX/Y/Z`，3 个）
3. 38 个静态调用 - 2 个循环点 + 6 + 3 = **45**

**⚠️ 推翻的旧假设**：
- 我的第一版实现按"17 float → 9 位置 → 9 bool → 10 choice"分组
- 实际是 `wet, bypass, output, azimuth, elevation, sourceDistance, motion, ...`
- 修正后实测：**顺序错误 0 / 45**

**为什么重要**：宿主自动化映射、预设文件里的索引引用都依赖顺序。

---

## 2026-12-04：DSP 数学

### D-004 `sub_1801A8B30` 不是球坐标转换 ⭐⭐⭐

**结论**：它是 `clamp3(x, -50, 50)` + NaN 保护（NaN → **-50**，不是 0）。

**证据**：完整反编译只有三段相同的钳位逻辑：
```c
float x = in[i];
if (fdclass(x) > 0) x = -50.0f;       // NaN/Inf → 下限
x = clamp(x, -50.0f, 50.0f);
out[i] = x;
```

**⚠️ 推翻的旧假设**：
- 函数名 / 我最初的命名：`spherical_to_cartesian`
- 如果按"球坐标转换"去实现，**音源定位会完全错**

**教训**：**函数名是我起的，不是原版的**。必须看实现。

---

### D-005 `v44/v45/v46` 是 Z/Y/X，不是 X/Y/Z ⭐⭐⭐

**结论**：
| 变量 | 分量 | 源偏移 |
|---|---|---|
| `v46` | **X** | `a1+41368` |
| `v45` | **Y** | `a1+41372` |
| `v44` | **Z** | `a1+41376` |

**证据**（`sub_180409310` 第 365-369 行）：
```c
v44 = inv * *(float*)(a1 + 41376);   // 最后一个是 Z
v45 = inv * *(float*)(a1 + 41372);   // 中间是 Y
v46 = inv * *(float*)(a1 + 41368);   // 第一个是 X
```

**⚠️ 推翻的旧假设**：
- 直觉认为 `v44` 是第一个分量（X）
- 实际上**变量编号与分量顺序相反**

**教训**：Hex-Rays 的变量编号是按**寄存器分配顺序**，不是语义顺序。

---

### D-006 空气吸收的 `log1p×6` 技巧 ⭐⭐⭐

**结论**：ANCHOR 不传真实距离给 `iplAirAbsorptionCalculate`，而是传：
```c
fakeDist = log1pf(fmaxf(d - 1.0f, 0.0f)) * 6.0f;
```

**推导**：
1. `sub_180409310` 第 387 行：`v48 = log1pf(fmaxf(d - 1.0, 0.0))`
2. 第 394 行：`*(float*)&v117 = -(v48 * 6.0)` —— 构造假听者位置
3. 第 395-400 行：调 `iplAirAbsorptionCalculate(ctx, src, listener, model, out)`

**为什么这么做**：Steam Audio 4.x 公式是 `exp(-coeff * distance)`，
用真实距离高频衰减过猛（d=10 只剩 0.83）。用 `log1p×6` 得到对数衰减。

**实测验证**（`build-phonon/test-phonon-smoke`）：

| d | fakeDist | band2（高频） |
|---|---|---|
| 1 | 0.000 | 1.000000 |
| 5 | 9.657 | 0.838827 |
| 10 | 13.816 | 0.777678 |
| 100 | 27.631 | 0.604784 |

与理论公式 `exp(-0.0182 * fakeDist)` **完全吻合**。

---

### D-007 距离律两段式 ⭐⭐⭐

**结论**：
```c
d >= 1.0f : powf(d, -0.30000001f)
d <  1.0f : (1.0f - d) * 0.22f + 1.0f
```

**证据**：`sub_180409310` 第 383-385 行，常量精确匹配。

---

### D-008 立体声 ±8° 与 extent 不对称 ⭐⭐⭐

**结论**：
```c
v63 = ((azimuth * 40.0f) + 8.0f) * M_PI / 180.0f;
// 左声道：Y += extent * 0.45，旋转 -v63
// 右声道：Y -= extent * 0.25，旋转 +v63
```

**证据**：`sub_180409310` 第 488/494/520 行。

**关键不对称**：`0.45` vs `0.25`，符号相反 —— 故意的，让左右声道不脱节。

---

### D-009 状态格式：JUCE 标准流程 ⭐⭐⭐

**结论**：
```
[magic 0x21324356][len = total-9][XML][\0]
```

**证据**（`sub_18005D410` 汇编）：
```
mov edx, 21324356h  → 写 magic
xor edx, edx        → 写长度占位
call sub_180051DF0  → 写 XML
call sub_180050A90(.., 0) → 写 \0
mov ecx, [rdi+8] / sub ecx, 9 / mov [rax+4], ecx → 回填长度
```

**XML 头**：`<?xml version="1.0" encoding="UTF-8"?> `（**末尾有空格**）

**保存端写 21 个键，读取端读 60+ 个** —— 因为要兼容历史版本。

---

### D-010 ⭐ 空间宏远比我实现的复杂 ⭐⭐⭐

**结论**：`sub_180408B30`（203 行）是一个完整的**分数延迟 + 全通滤波 + 双声道矩阵**，
不是我最初写的"三条梳状延迟简单叠加"。

**完整结构**：

```c
// 环形缓冲：2 × 16384（左 + 右，原版 +0x10000 字节偏移）
// 三条延迟线，每条独立一阶低通平滑
for (每条延迟线 i = 0..2) {
    // ① 延迟值平滑
    delayL[i] = (target[i] - delayL[i]) * smooth + delayL[i];
    delayL[i] = clamp(delayL[i], 1.0f, 16382.0f);

    // ② 分数延迟 + 线性插值
    int d = (writePos - (int)delayL[i]) & 0x3FFF;
    float frac = delayL[i] - (int)delayL[i];
    float interp = frac * ring[(d-1) & 0x3FFF] + (1-frac) * ring[d];

    // ③ 一阶全通
    apStateL[i] = (interp - apStateL[i]) * coeff + apStateL[i];
    if (fabs(apStateL[i]) < 1e-20f) apStateL[i] = 0.0f;   // denormal 保护

    outL += coeff * apStateL[i];
}
// 左右独立两组，共享 writePos
// 输出 = 反射 + 原始输入
```

**⚠️ 推翻的旧假设**（我的第一版实现，6 处错）：

| 项 | 我的实现 | 原版 |
|---|---|---|
| 延迟线数量 | 3（单声道） | **3 左 + 3 右** |
| 延迟读取 | 整数索引 | **分数延迟 + 线性插值** |
| 延迟平滑 | 无 | **一阶低通** |
| 滤波器 | 无 | **一阶全通** |
| 立体声 | 共用 | **左右独立** |
| denormal 保护 | 无 | **有（<1e-20 置零）** |
| 干声 | `input * bandAtten[0]` | **直接加原始 `input`** |

**为什么重要**：这是插件最独特的 DSP，错了整个空间感就不对。

**已修正**：`SpaceMacro.cpp`（早期 C++ 实现，已剔除） 已按原版重写。

---

### D-011 参数快照的 33 项映射 ⭐⭐

**结论**：350 个 float 里，33 项能精确对应到宿主参数。

**推导**：
1. 从 `sub_1801A6DE0`（构造函数）提取三张参数指针表
2. 从 `sub_1801ABC20`（process）提取 138 条 `Src[...] = ...` 写入
3. 交叉匹配

**参数指针表**：
- `off_180448010`（14 个）→ `a1+4592 + n*8`
- `off_180448080`（24 个）→ `a1+54448 + n*8`
- 单独命名 10 个

**详见**：`pseudocode/SNAPSHOT_BYTE_MAP.md`

---

### D-012 ⭐ 距离律缺了钳位（实测发现）⭐⭐⭐

**结论**：原版先把距离钳位到 **[0.35, 86.61]**，再做两段式衰减。

**证据**：汇编 `0x1804098F8`：
```
comiss xmm6, xmm0
cmovbe rcx, rax      ; min(max(d, 0.35), 86.61)
```
常量：`0x180449C78` = 0.349999994，`0x180449CB4` = 86.6100006

**⚠️ 推翻的旧假设**：我的实现直接用原始距离，**没有钳位**。
影响：`d < 0.35` 时会算出 >1.0 的增益（`(1-0.1)*0.22+1 = 1.198`），
原版会钳到 0.35 → `1.143`。

---

### D-013 ⭐ 空气吸收系数不在二进制里 ⭐⭐⭐

**结论**：`0.0002 / 0.0017 / 0.0182` 这三个系数**在 ANCHOR.vst3 里不存在**（全库字节搜索 0 hits）。

**它们在 `phonon.dll` 里**。ANCHOR 只是调用 `iplAirAbsorptionCalculate`，
用 context 默认模型。

**⚠️ 推翻的旧假设**：我写了 `exp(-coeff*fakeDist)` 的 fallback 公式 ——
那是**自造的近似**，不等于原版行为。

**正确做法**：必须走 phonon 的 `iplAirAbsorptionCalculate`，
几何构造 `source={0,0,0}`、`listener={0,-fakeDist,0}`。

---

### D-014 ⭐ 空间宏的 NaN 处理（细节）⭐⭐⭐

**结论**：原版**只对 NaN 置 0**，`±Inf` 走 clamp 分支。

```c
if (std::isnan(s))  s = 0.0f;      // 只有 NaN
else                s = std::clamp(s, 0.0f, 1.0f);   // +Inf → 1.0
```

**⚠️ 推翻的旧假设**：我用 `!std::isfinite()` → 把 `+Inf` 也变成 0，
原版会 clamp 到 **1.0**。

---

### D-015 ⭐ 梳状滤波器 7 处结构错误（最严重）⭐⭐⭐

**结论**：`sub_180408B30` 是一个**双缓冲 + 线性插值 + 一阶反馈 + additive 混合**的结构，
我的第一版有 7 处根本性错误。

| # | 项 | 我的实现 | 原版 |
|---|---|---|---|
| 1 | 延迟读取 | 整点索引 | **线性插值** |
| 2 | 反馈回路 | 无 | **一阶 IIR** |
| 3 | 缓冲 | 单一 ring | **干路 + 湿路两组** |
| 4 | bandAtten 平滑 | 无 | **一阶 IIR** |
| 5 | 混合 | `input*atten + refl` | **`out = in + Σrefl`**（additive） |
| 6 | denormal 保护 | 无 | **`< 9.9999997e-21 → 0`** |
| 7 | 声道 | 每声道独立 | **立体声共享 ring** |

**状态结构**（汇编确认）：
```
a1+0x00  float* ring       16384 × 2 = 128 KB
a1+0x08  float state[6]    左/右 × 3 条延迟线的反馈
a1+0x20  float bandAtten[3] 平滑后
a1+0x2C  int   writePos
a1+0x30  double sampleRate
a1+0x38  float smoothing = 1 - exp(-1/(sr*0.025))
```

**已整体重写**：`SpaceMacro.cpp`（早期 C++ 实现，已剔除）

---

### D-016 ⭐ 运动模型的 float/double 精度差异 ⭐⭐⭐

**结论**：三处精度差异，虽然数值上接近但 bit-exact 不同。

| # | 项 | 我的实现 | 原版 |
|---|---|---|---|
| 1 | `clamp(scale, 0.1, 3.0)` 的 NaN | 返回 NaN | **返回 0.1**（`cmovg`） |
| 2 | Spiral/Helix 角度 | `*2π` | **`*360.0*π/180.0`** |
| 3 | FigureEight 旋转 / tail transform | `std::sin`（double） | **`sinf`（float）** |

**已修正**。

---

### D-017 ⭐ `dspVersion` = int 10（不是 bool）⭐⭐⭐

**结论**：`getStateInformation` 里 `sub_1800324D0(Block, 10)` → 写 **int 10**。

**读取端门控**：`cmp eax, 0Ah / jl` → `<10` 走 legacy，`>=10` 走 modern。

**⚠️ 推翻的旧假设**：我之前以为 `dspVersion` 来自 `a1+54361`（那是 `legacyIntensity`）。

---

### D-018 ⭐ 五个 bool 的真实身份（汇编确认）⭐⭐⭐

| 偏移 | 十进制 | 身份 | 默认 |
|---|---|---|---|
| `0xD459` | 54361 | **`legacyIntensity`** | 0 |
| `0xD45A` | 54362 | **`language`** | 0（=zh） |
| `0xD45B` | 54363 | **`spatialV4`** | 1 |
| `0xD45C` | 54364 | **`spatialV5`** | 1 |
| `0xD45D` | 54365 | **`syncMigrated`** | 0 |

**交叉验证**：`sub_1801A8F00`（resetToDefaults）里
```c
*(u8*)(a1 + 54363) = 1;   // spatialV4
*(u8*)(a1 + 54364) = 1;   // spatialV5
*(u8*)(a1 + 54365) = 0;   // syncMigrated
```

**⚠️ 推翻的旧假设**：`STATE_FORMAT_FINAL.md` 初版把 `dspVersion`/`spatialV5`/`spatialV4`
的偏移全搞错了（因为伪代码把偏移优化掉了，只看伪代码会误判）。

---

### D-019 ⭐⭐⭐ XML 属性名带 `base64:` 前缀

**结论**：`ValueTree → XmlElement` 转换时，**有 binary data 的属性**会被：
1. 值 → Base64 编码
2. **属性名加 `base64:` 前缀**

**证据**（`sub_180037DB0`，142 行，第 43-59 行）：
```c
if (v6 != nullptr) {                          // 有 binary data
    v8  = sub_18004E990(v6, v24);             // Base64 编码
    sub_18002DC60(&v25, "base64:", -1);       // 构造前缀
    v27 = *sub_180034E60(&v25, v3);           // "base64:" + 属性名
    sub_18003F6C0(v11, &v26, &v27);           // 插入有序集
}
sub_18004CC20(a2, &v26, v9);                  // set(newName, base64值)
```

**后果**：XML 里会看到
```xml
<WONDRIFT base64:dspVersion="CgAAAA" base64:motionPhase="...">
```

### ⚠️ 后续澄清（D-019 修正）

**`base64:` 只对 `var(MemoryBlock)` 生效。**

JUCE 源码 `juce_NamedValueSet.cpp:255`：
```cpp
if (auto* mb = i.value.getBinaryData())      // 只有 MemoryBlock
    xml.setAttribute("base64:" + name, mb->toBase64Encoding());
else
    xml.setAttribute(name, value.toString());   // 明文
```

原版汇编 `sub_180037DB0` 第 16 行 `mov rdx, [rax+48h]` = `var::getBinaryData()`。

**ANCHOR 存的都是 int/double/string/bool，没有 MemoryBlock** → **全部明文**。

**实测验证**：我编译的插件 dump 出
```xml
<WONDRIFT dspVersion="10" ...><PARAM id="autoGain" value="1.0"/>...</WONDRIFT>
```
`base64:` 未出现 ✅ 与原版一致。

→ **这条不是风险点，是过度解读。** 保留记录以说明推导过程。

---

### D-020 ⭐⭐⭐ XML 根元素 = `<WONDRIFT>`

**结论**：根节点名是 `WONDRIFT`，不是空串。

**证据链**：
1. `sub_1801A6DE0` 行 `0x1801A6FC4`：`sub_18002FF20(&var, "WONDRIFT")`
2. `sub_1801A2310` 行 102：`ValueTree::createNew("WONDRIFT")`
3. `sub_1801A2310` 行 30-36：APVTS 常量 `"PARAM"` / `"value"` / `"id"`

**这解决了之前的矛盾**（保存端像是空串 vs 读取端要求 `WONDRIFT`）。

---

### D-021 ⭐⭐ get/set 偏移不对称

**结论**：`motionTravel` 和 `motionDirectionPhase` 的 get/set 用**不同偏移**。

| 键 | get 读 | set 写 |
|---|---|---|
| `motionTravel` | `0xBF0C` | `0xD424` |
| `motionDirectionPhase` | `0xBF08` | `0xD428` |
| `motionPhase` | `0xCBDC` | **从不写** |

**镜像代码**（`sub_1801ABC20` 第 642-643 行）：
```c
_InterlockedExchange((int*)(a1 + 0xD424), *(int*)(a1 + 0xBF0C));
_InterlockedExchange((int*)(a1 + 0xD428), *(int*)(a1 + 0xBF08));
```

**后果**：`processBlock` 之后立即 set+get，会**丢一次更新**（1 块延迟）。

**`motionPhase` 的跨键依赖**：它的值被复用为 `motionTravel` 的缺省值（`0x1801AF249`），
再 clamp 到 `[0.0, 2.0]`。

---

### D-022 ⭐⭐⭐ `IPLHrtfSettings.volume` 必须设 1.0（否则完全静音）

**结论**：`IPLHrtfSettings{}` 值初始化会把 `volume` 设成 0.0，
Steam Audio 内部把 volume 当 **dB** 处理 → `dBToGain(-90) = 0` → **HRTF 全零 → 插件静音**。

**证据**（分层诊断）：
```
[DIAG-MHRIR]     mHRIR[0][0] peak = 0.722609   ← SOFAHRTFMap 正常
[DIAG-AVS-IN]    volume = -90.0  peak = 0.722609
[DIAG-AVS-SCALE] gain = 0.000000000e+00         ← ⭐ 乘 0
[DIAG-AVS-OUT]   peak = 0.000000                ← HRTF 清零
```

**为什么隐蔽**：
- `iplHRTFCreate` 返回 `IPL_STATUS_SUCCESS`
- `hrtf` 指针非空
- 文档说 volume 是 "correction factor"，但实现当 dB 用
- **不报任何错误，只是输出 0**

**修法**：`hs.volume = 1.0f;`

**排查耗时**：约 1 小时。**详见** `pseudocode/PHONON_VOLUME_BUG.md`

---

### D-023 分层诊断法（方法论）

**结论**：遇到"输出全零"类问题，用**峰值而非指针**做分层诊断。

**为什么**：`signal ptr=0x7f763707b040` 与 `mHRIR[0][0]` 是同一地址，
但内容已变（0.72 → 0.0）。只看指针会误判"数据没问题"。

**诊断点**（按数据流）：
```
mysofa          → DataIR 峰值
SOFAHRTFMap     → mHRIR[0][0] 峰值
HRTFDatabase    → applyVolumeSettings 前后峰值   ← 本次定位点
decompose       → FFT in/out 峰值
BinauralEffect  → hrtfData 复数峰值
```

**技巧**：在**每个变换函数的前后**都打峰值，能精确定位归零的那一步。

---

## 待验证（下一批）

| 项 | 方法 | 优先级 |
|---|---|---|
| DSP 常量精确位模式 | 子代理 `dsp-verify` | 高 |
| `setStateInformation` 缺键默认值 | 子代理 `state-format` | 高 |
| 梳状滤波器完整实现 | 反编译 `sub_180408B30` | 高 |
| 自定义路径插值 | 反编译 `sub_180406690` | 中 |
| UI 投影/拾取 | 已在 `agent.md` §7.0 | 低 |
| `dspVersion` 实际数值 | 待挖 | 中 |

---

## 方法论总结

### 什么时候必须看汇编

| 情况 | 原因 |
|---|---|
| Hex-Rays 出现指针算术（`*(QWORD*)(a2+15)`） | 渲染歧义，字段边界可能错 |
| 常量值影响正确性 | Hex-Rays 会四舍五入（`0.45` vs `0.44999999`） |
| 变量编号与语义顺序不符 | 需要看寄存器分配 |
| 涉及浮点位模式 | 必须读原始字节 |

### 什么时候伪代码够用

| 情况 | 原因 |
|---|---|
| 控制流（if/switch/循环） | Hex-Rays 还原得准确 |
| 字符串常量 | 直接可读 |
| 函数调用关系 | 直接可读 |
| 整体算法结构 | 足够 |

### 验证优先级

1. **实测** > 汇编 > 伪代码
2. 能用真实数据跑一遍的，一定跑（比如空气吸收的 `log1p×6`）
3. 交叉验证：两个独立来源（如 JUCE 源码 + 原版汇编）都对上才算确认

---

## 被推翻的假设汇总

| # | 旧假设 | 真相 | 发现方式 | 影响 |
|---|---|---|---|---|
| 1 | `sub_1801A8B30` = 球坐标转换 | `clamp3(x,-50,50)` | 完整反编译 | 音源定位全错 |
| 2 | `v44/v45/v46` = X/Y/Z | **Z/Y/X** | 追溯源偏移 | 读伪代码必错 |
| 3 | 参数按类型分组 | 交错注册 | 逐行数调用 | 宿主自动化对不上 |
| 4 | ParamID = paramIndex | `hashCode() & 0x7FFFFFFF` | 看 JUCE 宏分支 | 预设全失效 |
| 5 | `startZ = -3` 在后方 | **前方**（−Z 是前） | 坐标系确认 | 轨迹方向反了 |
| 6 | `v153[13..15]` 是方向向量 | **源位置直角坐标** | 追溯 `clamp3` 调用 | 快照映射错 |
| 7 | 空间宏 = 三条梳状延迟简单叠加 | **双缓冲 + 线性插值 + 反馈 + additive** | 汇编逐指令 | 空间感完全不对 |
| 8 | 距离律直接用原始 d | **必须先钳位 [0.35, 86.61]** | 汇编 `cmovbe` | 近距离增益偏高 |
| 9 | 空气吸收系数 0.0002/0.0017/0.0182 | **不在二进制里**（在 phonon.dll） | 全库字节搜索 | fallback 公式是自造的 |
| 10 | `dspVersion` 来自 `a1+54361` | **硬编码 int 10** | 汇编 `mov edx, 0Ah` | 版本门控全错 |
| 11 | `spatialV5` = `a1+54365` | **`a1+54364`**（54365 是 syncMigrated） | resetToDefaults 交叉验证 | 状态标记错位 |
| 12 | XML 属性值是明文 | **数值走 Base64，属性名加 `base64:` 前缀** | `sub_180037DB0` 反编译 | 预设解析全失败 |
| 13 | XML 根元素名是空串 | **`WONDRIFT`** | 构造函数 + APVTS 构造链 | 读取校验失败 |
| 14 | get/set 用同一偏移 | **motionTravel/DirectionPhase 不对称** | processBlock 镜像代码 | 状态丢一次更新 |

---

## 2026-12-13：Rust 重构前复查（边写边验轮）

### D-024 ⭐⭐⭐ 响度补偿是活代码（推翻"死代码"判定）

**误判史**：早前验证轮把 `powf(dist, 0.18000001) × 2.8, clamp 4.0`（`a1+47476`）标为**死代码**。
`AUDIOCALLBACK_FULL.md` 行 504 的对照表也沿用此说法。

**本轮汇编级证据链（全部逐指令核对）**：

| # | 环节 | 证据 |
|---|---|---|
| 1 | 写入 | `sub_180409310` 行 634：`a1+47476 = fminf(powf(v87, 0.18000001)*2.8, 4.0)`<br>汇编 `0x18040A4C9`，指数常量 `0x18049AC34 = 0.18000000715255737`（`0x3E3851EC`） |
| 2 | 门控 | 行 636：`if (BYTE2(v153[12]) != 0) v90 = a1+47476; else v90 = 1.0;` |
| 3 | 快照映射 | `v153` 行 158 `memcpy(v153, a2, 1400)` —— **1:1 无偏移**（行 152 读字节 49 → 行 159 写 `BYTE1(v153[12])`，证实）<br>⇒ `BYTE2(v153[12])` = **快照字节 50** |
| 4 | 字节 50 来源 | builder `sub_1801ABC20` 行 215/387：`BYTE2(Src[6]) = **(float**)(a1+54624) > 0.5`<br>`a1+54624` = **autoGain 参数值**（SNAPSHOT_BYTE_MAP 三轮验证） |
| 5 | 默认值 | `sub_1801AA310` 行 348-349：`LOBYTE(v29) = 1; sub_1801A81F0(&v69, "autoGain", "Auto Gain", v29)`<br>⇒ **autoGain 默认 = true** |
| 6 | 作用 | 行 644-649：补偿增益经 750ms 平滑（`a1+47452`→`a1+41408`）后**乘进湿声缓冲**（`a1+45228`） |

**结论**：autoGain 默认开 → 门开 → 响度补偿**默认激活**。距离 1 m 补偿 ×2.8，10 m 封顶 ×4.0。

**教训**："死代码"判定必须核对**门控参数的默认值**。本例门是用户可见布尔参数，默认还是开的 —— 只要用户能开它，就不是死代码。

### D-025 ⭐⭐ 两套"autoGain"机制是不同东西

同一插件里有两个都叫 autoGain 的机制，用途完全不同：

| 机制 | 位置 | 公式 | 门控 | 用途 |
|---|---|---|---|---|
| **距离响度补偿** | processBlock 行 614-649 → `a1+47476` | `fminf(powf(d, 0.18)*2.8, 4.0)` | **autoGain 参数**（默认开） | 乘进湿声输出 |
| **RMS 增益跟踪** | audioCallback 行 437-468 → `a1+44112` | `clamp(sqrt(outRMS/inRMS), 0.001, 32)`，128 样本窗，`expm1` 遗忘 | 仅能量防除零（恒活） | **减干声匹配**（行 470-471、515-516） |

**RMS 版不是用户开关的 autoGain** —— 它是湿/干能量比跟踪器：湿路径放大了多少倍，减干声时干信号也要按同倍率减，否则减不干净。参数门控的只有距离补偿版。

**重写注意**：
- 距离补偿：门 = autoGain 参数，曲线 `powf(d,0.18)*2.8 clamp 4`，750 ms 平滑，乘湿声
- RMS 跟踪：恒活，128 样本累计、`sr*0.2` 遗忘窗，输出用于干声减法系数

---

## 2026-12-13：M2 重写复查

### D-026 ⭐⭐ 快照字节 1276（`v153[319]`）初值是 0.0f，不是 1.0f

**误判**：`SNAPSHOT_BYTE_MAP.md` 行 98、`VERIFICATION.md` 行 189 都声称
`initSnapshot` 的 8 字节写 `*(u64*)(a1+1272) = 1065353216` 让字节 1272 **和 1276** 都等于 1.0f。

**汇编铁证**（本轮 IDA 反汇编 `sub_1801A6350` 行 65）：
```
mov qword ptr [rbx+4F8h], 3F800000h
```
`0x3F800000` 作为 **64 位立即数** = `0x000000003F800000`：
- 低 4 字节（1272）= `0x3F800000` = **1.0f**
- 高 4 字节（1276）= `0x00000000` = **0.0f**

十进制 `1065353216` 转成 u64 时高位是 0 —— **8 字节写只让低半是 1.0**。

**影响**：`v153[319]` 一直是 0.0f（与"立体声宽度死参数"结论一致），
之前误记为 1.0f 不影响功能判断，但字段表错了。已修 SNAPSHOT_BYTE_MAP / VERIFICATION。

**教训**：Hex-Rays 把 `*(u64*)p = 1065353216` 显示为十进制时，容易误以为两个 float 都是 1.0；
必须看汇编的立即数宽度（这里是 qword 的 `3F800000h`，高位补 0）。

### D-027 ⭐ 快照 `Src[167]`（字节 1336）= 8 字节 double，不是 float

`sub_1801ABC20` 行 562 `Src[167] = v124.m256i_i64[2]` —— 8 字节写。
`TELEMETRY_AND_LAYOUT.md` 记录的"字节 1336 双语义（BPM / 样本秒数）"要求按 double 读写。
M2 初版按 4 字节 float 写，单测暴露后修正（测试基准来自行 562 的赋值宽度）。

### D-028 ⭐⭐ initSnapshot 文档只列了 8 项，实际写 25 项（到字节 1396）

`SNAPSHOT_BYTE_MAP.md` §7 声称"完整 8 项"（行 62-69，字节 1252-1298）。
本轮 IDA 逐行读 `sub_1801A6350`（91 行）发现行 70-88 还有 **12 个字段**没记录：
```
1344=0(qword) 1352=0 1356=0.5f 1350=0.35f 1364=1(byte) 1368=1.0f
1372=1.0f 1376=0.5f 1380=0.8f 1384 / 1388 / 1392=4.0f 1396=0(byte)
```
其中 1356（`recipeCharacter`）/1360（`trailTime`）/1376（`colossusScale`）
对应 `SNAPSHOT_BYTE_MAP.md` §1 表里"未确认用途"的字段 —— 它们的**初值**现在有出处了。

**影响**：快照 init 不完整会让未写字段保持 0，而原版这些位置有非零初值
（0.5 / 0.35 / 1.0 / 4.0 等）。M2 的 `init_snapshot()` 已补齐全部 25 项，
91 项单测逐字节覆盖。

**教训**："完整清单"必须核对函数末尾 —— Hex-Rays 的尾部写入容易被截断在文档化时遗漏。

---

## 2026-12-13：M3 重写复查（边写边验 + 双子代理汇编深挖）

### D-029 ⭐⭐⭐ 录制采样：0.38 平滑在【追加】路径，不是"不追加"路径

`RECORDING.md` §2.2.1 写"<10ms 且位移≤0.15 时平滑最后一个点但不追加"。
IDA `sub_18034D790` 反编译（LABEL_14 公共追加块）证明：
- 0.38 低通位于**所有追加路径的公共块**内
- 满足追加条件（空缓冲 / ≥10ms / 位移>0.15）时，若缓冲非空就先 `last + (pos-last)*0.38` 再写
- "<10ms 且位移≤0.15" 分支是**空操作**（既不追加也不平滑）

**⇒ 所有写入的采样点都经 0.38 低通**。静止时每 10ms 追加一个逐渐逼近目标的平滑点。
常量 0.38f = `0x3EC28F5C` @ 0x18048F6F0（IDA 原始字节核对 ✅）。

### D-030 ⭐⭐ 简化输出是【相对末点偏移】，阈值 0.05f

`sub_180406AA0` + `sub_180406150`（时间参数化 Douglas-Peucker）：
- 输出节点 = `{dx,dy,dz,tNorm}`，**xyz 相对录制最后位置**，不是绝对坐标
  （与预设 `coordinateSpace="offset-from-path-origin"` 一致；消费端需加回原点）
- 简化容差硬编码 **0.05f**（`0x3D4CCCCD` @ 0x180439B50），非"调用方任意给"
- 垂距是**时间参数化**的（u = (ti-t0)/(t1-t0)），不是标准几何垂距
- 终止：maxD≤0.05 / len≥64 / 无段可查；防除零 dt=max(t1-t0,1e-6)
- 关键帧抽取阈值 0.02f（`0x3CA3D70A`），逐点扫描（非文档说的步长3）；duration 下限 0.125s

### D-031 ⭐⭐ 轨迹求值的字段索引与易错点（sub_180407E30）

Hex-Rays 把 MotionState 声明为 `int*`，混用 float/QWORD/byte cast，极易误读。
以汇编字节偏移为准：`[0]type [6]scale [7]duration [8]radius [9]height [10]heading [11]closest
[12..14]start [15..17]end [19]orbitStart [20]orbitTilt [22]playback [23]easing
[30]radiusEnd [31]heightEnd [32]turns [33]sweepEnd [34]figureWidth [39]initPhaseOff`。

易错点（全部汇编核对）：
1. Flyby(3) 的 `g=tanh((2s-1)*1.4)*0.5/tanh(1.4)+0.5` 全 double（1.4=`0x3FF666...6666`）
2. closest 只偏移 XZ 平面，不碰 y；L≤1e-5 时 `x=xb+closest`
3. FigureEight(9) 用 `sin(2ω)*figureWidth*0.5`（2ω 不是 ω，×0.5 不是 ×2）
4. Linear(1) 用重塑后的 v，Oscillation(4) 用原始 e（别混）
5. Spiral/Helix 走 `×360×π÷180`（与 ×2π 差 1 ulp）
6. 尾部 tilt(X)→heading(Y)→scale，顺序不可换；scale clamp[0.1,3]，**NaN→0.1**
7. Static(0) 在 sub_180407E30 恒返回 (0,0,0)，真实位置由 compose3D 补

常量全部 IDA 位模式核对：2π=`0x401921FB54442D18`、π=`0x400921FB54442D18`、
度转弧=`0x3C8EFA35`、1e-5f Flyby=`0x3727C5AC`。

---

## 2026-12-13：M4 重写复查（双子代理汇编裁决）

### D-032 ⭐⭐⭐ 宿主输出边界：processBlock 产湿声，audioCallback 写宿主

文档两派说法都不全对。IDA 调用图（get_callers/callees 实测）裁决：
```
sub_1801ABC20 → sub_180403C10(audioCallback) 逐样本处理宿主
                  └─每128样本 → sub_180409100 → sub_180409310(processBlock) 重生湿声
```
- **processBlock**（`__fastcall(a1, float* a2快照)`，**无宿主输出参数**）：
  生成湿声写 `a1+45228(L)/45740(R)`，并做响度补偿 + autoGain 平滑，**不写宿主**
- **audioCallback**：逐样本读湿声缓冲（环形指针 a1+47552），做交叉淡入/软削波/
  RMS/减干声/ducking/monoMonitor，**原地写宿主 L/R**
- 全链路**单线程**同步嵌套（不是两线程）
- ⭐ `sub_180408B30` 不是"128帧提交器"，是**空间宏梳状滤波**；真正提交器是 sub_180409100

**⇒ M4 出口 = a1+45228/45740 两个 128-float 湿缓冲（含空间宏滤波+响度补偿，
未做干湿混合）。干湿/减干声/软削波/host 写回属 audioCallback，不在 M4 范围。**

### D-033 ⭐⭐ 响度补偿在音频链路上是活的（D-024 的再确认）

`PROCESSBLOCK_FULL.md` 旧注"行 636-776 是死代码"**只对 §6 干湿混合成立**：
- §4 响度补偿 `powf(d,0.18)*2.8 clamp4`（行 615-636）：**活**，门=autoGain 参数默认开
- §5 autoGain 750ms 平滑乘进湿缓冲（行 641-730）：**活**，16×8=128 样本全执行
- §6 干湿混合（行 731-777）：**死**，`v153[322]=1.0f` 恒真使 `if(<1.0)` 恒假
- §7 输出增益 dB：可达但仅供 UI（a1+41396），非音频路径

**之前 M0/M2 的 D-024 判定正确**：响度补偿没删，audioCallback 读到的湿声已含补偿。

### D-034 ⭐ DIRECT_EFFECT_PARAMS §4 参数缩放是死代码

`if(v153[322]<1.0)` 包裹的 `distAtt*=p[0]` / `airAbs[1]*=p[1]` / `airAbs[2]*=p[2]`
—— 因 `v153[322]=1.0f` 恒真，整块不可达。**M4 实现不做这个缩放是对的**。
（空间宏 sub_180408B30 仍在湿缓冲上单独生效，见 D-032。）

### D-035 ⭐ 立体声方向旋转轴统一（Z/Y/X 顺序）

汇编行 505-509（主，rotate -θ）/ 531-535（反射，rotate +θ）确认：
- 输入 ANCHOR 内部顺序 v44=Z, v45=Y, v46=X
- 两者都绕 Y 轴：`X' = X*cos - Z*sin`, `Z' = Z*cos + X*sin`，主用 -θ，反射用 +θ
- θ = ((azimuthSmooth*40)+8) * π/180 —— **8°~48° 动态**，非文档说的"固定 8°"
  （v61=a1+41416 是运行时平滑的方位角；只在 az=0 时恰为 8°）
- extent>0 先调 Y 分量（主 +extent*0.45，反射 -extent*0.25）再旋转

---

## 2026-12-13：M5 重写复查（双子代理汇编深挖）

### D-036 ⭐⭐⭐ "减干声 v91/v92"只进遥测，不改音频

`AUDIOCALLBACK_FULL.md` §10 / D-025 把行 471-472 的 `v91 = out - wet*dry` 描述为"减干声匹配"。
IDA 实证（m5-duck）：这两行**只把 LODWORD(v91/v92) 传给 sub_180404D50（响度表）作参数**，
**不写回 out[]**。照文档在行471减干声，默认门关时会错误削掉信号。

**真正减干声 = Ducking#2（行 499-518）**：
```
if (s2 > 0) { L -= (s2*dryL)*wet; R -= (s2*dryR)*wet; }
```
s2 由门 `Src[42] && Src[41]` 驱动，默认关。M5 按此实现。

### D-037 ⭐⭐ duck 速率默认 = 1/(0.015*sr)，不是 0.001

文档多处写 duck rate 默认 0.001（engineInit a1+44124）。但 prepare（sub_180405B00 行 26-27）覆盖：
```
v2 = sr * 0.015;   a1+44124 = 1.0 / v2;
```
48kHz → ≈0.001389，96kHz → ≈0.000694。固定 0.001 会偏。
汇编核对：prepare 行 26 `*(double*)(a1+47424)*0.015`。

### D-038 ⭐ 历史干声环形缓冲 = 延迟一整块（128 样本）的干声副本

v58/v59（a1+46252/46764）在行 333-341 先读旧值再写当前，idx 0..127 循环
⇒ 读到的是 128 样本前的干声输入，用于与有延迟的湿路径对齐。
M5 单测验证：首块输出 0（历史全 0），第 129 帧才读到 128 帧前的值。

### D-039 ⭐ wet 交叉淡入稳态形式 + 门控确认

`out = spatial*wetfade + (1-wetfade)*dry`（稳态，armed 衰减项 v70/v69=0）。
- wetfade（a1+47524）一阶平滑向 wet 参数（bypass→0）
- v65（a1+47544）+ armed（a1+47560）是 HRTF 切换瞬态淡入淡出，稳态恒1，非常驻增益
- 软削波门 `Src[48] && !Src[36]`（motionEnabled && !bypass）—— 活代码
- RMS+autoGain（每128样本 sqrt(out/in)→a1+44112）恒活，门控只防除零

### D-040 ⚠️ 文档残留误标（验证轮已推翻但两处没同步）

- `AUDIOCALLBACK_FULL.md` 行 430 "sub_180404D50 = 混响处理器" → 实为三通道响度表（见 D-024）
- `AUDIOCALLBACK_FULL.md` 行 453 "block[11] 每-source 空间化状态" → 实为 6 个 biquad 计量状态块

---

## 2026-12-13：M7 phonon 接线复查（子代理汇编深挖）

### D-041 ⭐⭐⭐ 原版内嵌 3 个 SOFA 文件，用 IPL_HRTFTYPE_SOFA 创建 HRTF

之前误以为原版用 builtin HRTF。IDA `sub_180402E60` 行 410-446 铁证：
- HRTFCreate 传 `&v75`，v75=1 = `IPL_HRTFTYPE_SOFA`（phonon.h: 0=DEFAULT, 1=SOFA）
- sofaData = `off_1836B9E70`（PE 内嵌数据指针），sofaDataSize = 3602890
- 三个 profile 的 size 常量：**3602890 / 36591729 / 8753320**
- ⭐ 这三个数 = 工作区三个 .sofa 文件的精确字节数（cipic_124 / sadie_d1 / sadie_h12）

⇒ 原版把 3 个 SOFA 内嵌到 PE 里，运行时从内存加载。M7 用 `load_hrtf(slot, data, size)` 对齐。

### D-042 ⭐⭐ IPLBinauralEffectParams 字段纠正（interpolation vs spatialBlend）

`PROCESSBLOCK_FULL.md` 行 300 写「v141=1 // spatialBlend=1.0」是错的。
IDA 栈布局（params @ rbp+0x20）+ phonon.h:1587-1605：
- +0/+4/+8 = direction {x,y,z}
- +12 = **interpolation = 1（IPL_HRTFINTERPOLATION_BILINEAR）** ← v141 是这个
- +16 = **spatialBlend = v153[322]（wet）** ← 不是恒 1.0
- +24 = hrtf 句柄，+32 = peakDelays=NULL

### D-043 ⭐⭐ 主 Binaural 输入是单声道（1ch），不是立体声 2ch

反汇编 call@596-599 明确 `numChannels=1`，data[0]=a1+41436（Direct-L）。
主 Binaural 用**单声道 Direct-L** 渲染出完整双耳 {45228(L),45740(R)}。
反射 Binaural 输入 data[0]=a1+39720（Direct-R 的历史副本），同样 1ch → 双耳。
这与文档「输入=立体声 Direct 输出 2ch」的描述相反。

### D-044 ⭐ 单声道 direction 是 (X,Y,Z) 不旋转

`__PAIR64(LODWORD(v45), LODWORD(v46))` 低 32 位=v46(X)，高 32 位=v45(Y) ⇒ direction={X,Y,Z}。
PROCESSBLOCK_FULL.md 行 247-283 说「x=v45,y=v46」是错的（把 X/Y 弄反）。

### D-045 ⭐ a1+39720 是活缓冲（反射输入），非死缓冲

m4-boundary 曾说 a1+39720「只写不读」。m7-binaural 反汇编证明：
行 518 `memmove(a1+39720, a1+41948, 0x200)` 把 Direct-R 拷到 39720，
反射 Binaural 从 39720 读输入。**它是活的**。死的是另一个历史槽，注意区分。
