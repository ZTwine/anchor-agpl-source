# `IPLDirectEffectParams` 在 ANCHOR 里的完整映射

**位置**：DSP 引擎 `a1+47480`（44 字节，持久副本）
**使用点**：`sub_180409310` 第 412–415 行拷贝到栈上 `v146/v147/v148/v149`

---

## 1. Steam Audio 4.8.1 的结构定义（44 字节）

```c
typedef struct {
    IPLDirectEffectFlags  flags;                // +0   4
    IPLTransmissionType   transmissionType;     // +4   4
    IPLfloat32            distanceAttenuation;  // +8   4
    IPLfloat32            airAbsorption[3];     // +12  12   (IPL_NUM_BANDS = 3)
    IPLfloat32            directivity;          // +24  4
    IPLfloat32            occlusion;            // +28  4
    IPLfloat32            transmission[3];      // +32  12
} IPLDirectEffectParams;                        // 合计 44
```

## 2. ANCHOR 的对应

| 结构偏移 | ANCHOR 偏移 | 字段 | 写入点 | 值/来源 |
|---|---|---|---|---|
| +0 | **`a1+47480`** | `flags` | 第 381 行 | **`3`** = `APPLYDISTANCEATTENUATION \| APPLYAIRABSORPTION` |
| +4 | `a1+47484` | `transmissionType` | — | 未使用（flags 里没有 `APPLYTRANSMISSION`） |
| +8 | **`a1+47488`** | `distanceAttenuation` | 第 386 行 | **距离律算出来的**（见下） |
| +12 | **`a1+47492`** | `airAbsorption[0]` | 回调写入 | 低频 |
| +16 | `a1+47496` | `airAbsorption[1]` | 回调写入 | 中频 |
| +20 | `a1+47500` | `airAbsorption[2]` | 回调写入 | 高频 |
| +24 | `a1+47504` | `directivity` | — | 恒 1.0（未使用） |
| +28 | `a1+47508` | `occlusion` | — | 恒 1.0（未使用） |
| +32 | `a1+47512` | `transmission[0..2]` | — | 恒 1.0（未使用） |

### 2.1 栈上拷贝（`sub_180409310` 第 412–415 行）

```c
v146 = *(_OWORD *)(a1 + 47480);   // 字节 0..15  (flags, transType, distAtt, airAbs[0])
v147 = *(_OWORD *)(a1 + 47496);   // 字节 16..31 (airAbs[1..2], directivity, occlusion)
v148 = *(_QWORD *)(a1 + 47512);   // 字节 32..39 (transmission[0..1])
v149 = *(_DWORD *)(a1 + 47520);   // 字节 40..43 (transmission[2])
```

合计 **44 字节**，与结构体大小精确一致。

---

## 3. 距离律（`distanceAttenuation` 的计算）

```c
// sub_180409310 第 378-386 行
if (distance != *(float*)(a1 + 47468)) {        // 距离变化才重算
    *(float*)(a1 + 47468) = distance;           // 缓存
    *(_DWORD*)(a1 + 47480) = 3;                 // flags = 3

    if (distance >= 1.0f)
        attenuation = powf(distance, -0.30f);   // ← 远场：幂律衰减
    else
        attenuation = (1.0f - distance) * 0.22f + 1.0f;  // ← 近场：线性补偿

    *(float*)(a1 + 47488) = attenuation;        // distanceAttenuation
    ...
}
```

**两段式距离律**：

| 距离 | 公式 | 说明 |
|---|---|---|
| `d >= 1.0` | `d^-0.30` | 幂律，衰减很慢（-0.3 指数） |
| `d < 1.0` | `1 + (1-d)·0.22` | 近场**增益**，d=0 时 1.22 倍 |

---

## 4. 空气吸收（`airAbsorption[3]` 的计算）

```c
// sub_180409310 第 387-400 行
float logDist = log1pf(fmaxf(distance - 1.0f, 0.0f));   // ← log(1 + max(d-1, 0))

// 构造一个假的"源-听者"几何：间距 = logDist * 6
v116 = 0;                        // 源 = 原点
*(float*)&v117 = -(logDist * 6.0f);   // 听者 = (0, -logDist*6, 0)

// 调用 phonon 的 iplAirAbsorptionCalculate
(*(void (**)(...))(a1 + 6160))(
    *(QWORD*)(a1 + 43912),       // context
    &v116,                        // source
    &v120,                        // listener
    &v150,                        // airAbsorptionModel
    a1 + 47492                    // ← 输出写进 airAbsorption[0..2]
);
```

### 4.1 为什么是 `log(d)` 而不是 `d`

Steam Audio 4.x 的空气吸收公式是：

```
absorption[band] = expf(-coefficients[band] * distance)
```

默认系数 `{0.0002, 0.0017, 0.0182}`（1/m）。

如果直接用真实距离 `d`，衰减会**极其剧烈**（d=10 时高频只剩 `exp(-0.182) = 0.83`，d=100 时 `exp(-1.82) = 0.16`）。

**ANCHOR 的做法**：传入 `log1p(max(d-1, 0)) * 6` 作为"距离"，得到：

```
absorption[band] = exp(-coeff[band] * log1p(d-1) * 6)
```

这是一个**对数衰减**，听觉上更自然（符合人耳对距离的感知）。

| 真实距离 d | 传入的"距离" | 高频吸收 |
|---|---|---|
| 1 | 0 | 1.000 |
| 2 | 0.693×6 = 4.16 | 0.927 |
| 5 | 1.609×6 = 9.66 | 0.839 |
| 10 | 2.303×6 = 13.82 | 0.777 |
| 100 | 4.615×6 = 27.69 | 0.605 |

> **重实现时必须保留这个 `log1p × 6` 技巧**，否则音色会完全不同。

### 4.2 回调指针

`*(void**)(a1 + 6160)` 是 `iplAirAbsorptionCalculate` 的函数指针，
`*(QWORD*)(a1 + 43912)` 是 `IPLContext`。这是**动态加载**的体现（见 `agent.md` §10.6）。

---

## 5. 空间宏的 9 参数混合（`v153[322]`）

```c
// sub_180409310 第 422-441 行
if (spaceAmount > 0.0f) {
    float* p = sub_1804025E0(v138);      // ← 空间宏算出 9 个参数
    // p[0..2] = 三个频段的衰减系数
    // p[3..5] = 三个梳状滤波延迟（ms）
    // p[6..8] = 三个反射增益

    // 把空间宏的衰减乘进 airAbsorption 和 distanceAttenuation
    v146.f[2] *= p[0];        // distanceAttenuation
    v147.f[0] *= p[1];        // airAbsorption[1]
    v147.f[1] *= p[2];        // airAbsorption[2]
}

// 第 431-442 行：用 effectStrength (v153[322]) 做干湿混合
float mix = v153[322];         // 0..1
if (mix < 1.0f) {
    v146.f[2] = (v54 - 1.0f) * mix + 1.0f;        // distanceAttenuation 混合
    for (float* q = &v146.f[3]; q != &v147.f[2]; ++q)
        *q = (*q - 1.0f) * mix + 1.0f;             // airAbsorption[0..2] 混合
}
```

**混合公式**：`result = (raw - 1) * mix + 1`，即 `mix=0` 时全 1.0（无效果），`mix=1` 时用原始值。

---

## 6. 未使用字段

`transmissionType` / `directivity` / `occlusion` / `transmission[3]` **全部恒为默认值**
（`flags = 3` 只启用了距离衰减和空气吸收）。

> 这简化了重实现：只需要实现 `APPLYDISTANCEATTENUATION | APPLYAIRABSORPTION` 两条。
