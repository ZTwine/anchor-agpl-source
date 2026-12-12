# ⚠️ Steam Audio `IPLHrtfSettings.volume` 陷阱

**严重级别**：高 —— 会导致插件完全静音，且**不报任何错误**

---

## 症状

```
phononReady : YES        ← 加载成功
HRTF create : err=0      ← 无错误
输出峰值    : 0.000000   ← 但完全静音
```

`iplHRTFCreate` 返回 `IPL_STATUS_SUCCESS`，`hrtf` 指针非空，但双耳渲染输出恒为 0。

---

## 根因

`IPLHrtfSettings` 的 `volume` 字段：

```c
/** Volume correction factor to apply to the loaded HRTF data.
    A value of 1.0 means the HRTF data will be used without any change. */
float volume;
```

**`1.0` 才是"不改变"**，不是 `0.0`！

但 C++ 的值初始化 `IPLHrtfSettings hs{}` 会把 `volume` 设成 **0.0**，而 Steam Audio 内部：

```cpp
// hrtf_database.cpp:275-280
if (volume != 0.0f)
{
    auto gain = Loudness::dBToGain(volume);
    ArrayMath::scale(hrirs.totalSize(), hrirs.flatData(), gain, hrirs.flatData());
}
```

`volume` 的**语义是 dB**（虽然文档说是 "correction factor"）：

```
volume = -90.0  →  dBToGain(-90) = 0.0  →  HRIR 全部乘 0  →  HRTF 清零
```

### 实际数据流（诊断确认）

```
[DIAG-MHRIR]   mHRIR[0][0] peak = 0.722609      ← SOFAHRTFMap 读入正常
[DIAG-URL-IN]  hrirs[0][0]  peak = 0.722609      ← updateReferenceLoudness 正常
[DIAG-AVS-IN]  volume = -90.000000  peak = 0.722609
[DIAG-AVS-SCALE] gain = 0.000000000e+00         ← ⭐ 乘 0！
[DIAG-AVS-OUT] peak = 0.000000                  ← HRTF 被清零
[DIAG-SIG]     signal direct read = 0.000000    ← 后续全零
```

**注意**：`volume` 在 `IPLHrtfSettings` 里的默认值（0.0）被 Steam Audio 当成 **-90 dB**。
这是 API 文档与实现不一致导致的陷阱。

---

## 正确用法

```cpp
IPLHrtfSettings hs {};
hs.type         = IPL_HRTFTYPE_SOFA;
hs.sofaData     = sofaBytes;
hs.sofaDataSize = sofaSize;

// ⭐ 必须显式设 1.0，否则 HRTF 被清零
hs.volume  = 1.0f;
hs.normType = IPL_HRTFNORMTYPE_NONE;   // 或 RMS
```

---

## 排查方法（可复用）

### 1. 分层诊断：确认哪一层归零

```
mysofa 层      → DataIR 峰值 1.126 ✅
SOFAHRTFMap    → mHRIR[0][0] 峰值 0.722609 ✅
HRTFDatabase   → applyVolumeSettings 后 0.000000 ❌  ← 定位到这里
BinauralEffect → hrtfData 峰值 0
```

### 2. 关键诊断点

| 位置 | 函数 | 检查项 |
|---|---|---|
| `sofa_hrtf_map.cpp:getHRIRsForIndex` | 读 mysofa | `hrirs[0]` 峰值 |
| `sofa_hrtf_map.cpp` 构造末尾 | `mHRIR` 填充后 | `mHRIR[0][0]` 峰值 |
| `hrtf_database.cpp:updateReferenceLoudness` | 入口/出口 | `hrirs[0][0]` 峰值 |
| `hrtf_database.cpp:applyVolumeSettings` | **入口/出口** | ⭐ 峰值变化 |
| `hrtf_database.cpp:decomposeToMagnitudePhase` | FFT 前后 | `in` / `out` 峰值 |
| `binaural_effect.cpp:apply` | `hrtfData` | 复数峰值 |

### 3. 诊断技巧

**用峰值而非指针**：指针相同但数据不同（`signal ptr=0x7f763707b040`，`mHRIR` 同地址，但内容已变）。

**在每个变换函数前后都打**：能精确定位是哪一步把数据变零。

---

## 相关坑（同一排查过程中发现）

### 坑 2：`-march=native` + AVX512

本机是 Ice Lake（AVX512），`-march=native` 展开成 `icelake-client`。
Steam Audio 的 `float8` 只实现到 AVX2（`avx_float8.h`），AVX512 可能导致 SIMD 不匹配。

**修法**：`add_compile_options(-march=haswell)` 替代 `-march=native`。

> 注：最终确认这个不是本 bug 的根因（`volume` 才是），
> 但 AVX512 与 float8 的潜在冲突仍然存在，限制到 AVX2 更安全。

### 坑 3：`STEAMAUDIO_ENABLE_AVX=OFF` 的副作用

```cmake
if (STEAMAUDIO_ENABLE_AVX)
    add_definitions(-DIPL_ENABLE_FLOAT8)   # ← 关掉 AVX 后不定义
endif()
```

关掉 AVX 会导致 `IPL_ENABLE_FLOAT8` 未定义，但 `-march=native` 仍生成 AVX 指令。
**推荐**：`STEAMAUDIO_ENABLE_AVX=ON` + `-march=haswell`。

### 坑 4：`-fabi-version=6` + GCC 13

```
error: no matching function for call to '__uniq_ptr_data<...>'
```

`constexpr std::future` 在 GCC 13/Clang 20 + `-fabi-version=6` 下编译失败（与 C++ 标准版本无关）。

**修法**：注释掉 `add_compile_options(-fabi-version=6)`。

---

## 修复验证

```cpp
hs.volume = 1.0f;   // 修复后
```

```
--- 连续 6 块（440Hz 正弦）---
  块0: in=0.499973  outL=0.446637  outR=0.450094
  块5: in=0.499973  outL=0.365150  outR=0.372194

--- 脉冲响应（前向）---
  outL peak=0.402241  outR peak=0.535620
✅ Binaural 工作正常
```

**左右耳输出不同** → HRTF 双耳化生效。
