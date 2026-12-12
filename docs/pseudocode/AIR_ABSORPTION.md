# ⭐⭐ 空气吸收完整解（最后一块拼图）

**之前的"缺口"**：`phonon.dll` 内的空气吸收系数不在 ANCHOR PE 里。
**解法**：phonon = Steam Audio 4.8.1，**开源**（Apache 2.0），源码就在工作区
`steam-audio-4.8.1/`。直接读源码 + 三重交叉验证。

---

## 1. ANCHOR 的调用方式（`sub_180409310` 行 387-400）

```c
// ── 假距离：真实距离 d → 6·ln(d) ──
float v48   = log1pf(fmaxf(d - 1.0f, 0.0f));     // 行 387
float fake  = v48 * 6.0f;                          // 行 394

// ── 调用参数 ──
IPLVector3 source   = { 0.0f, 0.0f, 0.0f };        // v116 = 0（行 393）
IPLVector3 listener = { 0.0f, -fake, 0.0f };       // v117.y = -fake（行 394）
IPLAirAbsorptionModel model = {};                  // v150/v151/v152 = 全零（行 388-390）
                                                   // ⭐ type = 0 = DEFAULT

iplAirAbsorptionCalculate(ctx, source, listener, &model, (float*)(a1 + 47492));
// a1+6160 = 函数指针槽（ENGINE_OFFSETS.md）
// 输出 3 个 float 到 a1+47492（IPLDirectEffectParams 的 airAbsorption[3]）
```

---

## 2. Steam Audio 侧的实现（`core/src/core/air_absorption.cpp` 行 41）

```cpp
// ⭐ 3 带默认系数（非 octave-band 构建）
const float AirAbsorptionModel::kDefaultCoefficients[Bands::kNumBands] =
    { 0.0002f, 0.0017f, 0.0182f };          // ← 就是文档里声称的那三个数

float AirAbsorptionModel::evaluate(float distance, int band) const
{
    return expf(-coefficients[band] * distance);   // ⭐ 指数衰减
}
```

**API 链**（`api_advanced_simulation.cpp` 行 75-106）：
```cpp
void CContext::calculateAirAbsorption(source, listener, model, airAbsorption)
{
    switch (model->type) {
    case IPL_AIRABSORPTIONTYPE_DEFAULT:      // = 0，ANCHOR 用的就是这个
        _model = AirAbsorptionModel{};       // → kDefaultCoefficients
        break;
    ...
    }
    auto distance = (source - listener).length();    // = |(-fake)| = fake
    for (i = 0; i < 3; ++i)
        airAbsorption[i] = _model.evaluate(distance, i);
}
```

---

## 3. ⭐⭐ 闭式解（实测验证 7/7 ✅）

代入 ANCHOR 的假距离（`d ≥ 1` 时 `log1p(d-1) = ln(d)`）：

```
absorption[band] = exp(-c[band] · 6·ln(d)) = d^(-6·c[band])
```

| 带号 | 系数 | 闭式解 | 物理含义 |
|---|---|---|---|
| 0（低） | `0.0002` | **`d^(-0.0012)`** | 几乎不衰减 |
| 1（中） | `0.0017` | **`d^(-0.0102)`** | 轻微衰减 |
| 2（高） | `0.0182` | **`d^(-0.1092)`** | 明显衰减（高频先掉） |

**`d < 1` 时**：`max(d-1, 0) = 0` → 假距离 = 0 → 吸收 = `(1, 1, 1)`（1 米内无吸收）

### 3.1 实测数据（用 ANCHOR 的真实调用方式跑自建 libphonon.so）

| 距离 d | 假距离 6·ln(d) | 实测 [3 带] | 闭式解 | 一致 |
|---|---|---|---|---|
| 1.0 | 0.0000 | [1.000000 1.000000 1.000000] | 同 | ✅ |
| 2.0 | 4.1589 | [0.999169 0.992955 0.927102] | 同 | ✅ |
| 3.0 | 6.5917 | [0.998683 0.988857 0.886948] | 同 | ✅ |
| 5.0 | 9.6566 | [0.998071 0.983718 0.838827] | 同 | ✅ |
| 10.0 | 13.8155 | [0.997241 0.976787 0.777678] | 同 | ✅ |
| 20.0 | 17.9744 | [0.996412 0.969906 0.720987] | 同 | ✅ |
| 50.0 | 23.4721 | [0.995317 0.960883 0.652338] | 同 | ✅ |

---

## 4. 三重交叉验证

| 验证 | 方法 | 结果 |
|---|---|---|
| **① 源码** | 读 `air_absorption.cpp` 行 41 | `{0.0002, 0.0017, 0.0182}` ✅ |
| **② 原版 dll** | 扫 `Contents/x86_64-win/phonon.dll`（50.5 MB）的 12 字节序列 | **1 处命中** `0x2BF3270` ✅ |
| **③ 自建 so** | 扫 `build-phonon/src/core/libphonon.so` | **1 处命中** `0x153C58` ✅ |
| **④ 实跑** | ANCHOR 调用方式 + 7 个距离 | 全部匹配闭式解 ✅ |

**附**：原版 dll 里 octave-band（11 系数）版本**不存在** → 原版是 3 带构建，
与我们的构建配置一致（`IPL_ENABLE_OCTAVE_BANDS` 未定义）。

### 4.1 位模式

| 系数 | 位模式 |
|---|---|
| `0.0002f` | `0x3951B717` |
| `0.0017f` | `0x3ADED289` |
| `0.0182f` | `0x3C95182B` |

---

## 5. 重实现

**不需要自己实现** —— Steam Audio 是 Apache 2.0 开源，直接链接：

```cpp
// 方式一：链接我们已编译的 libphonon.so（推荐，与原版行为一致）
IPLAirAbsorptionModel model = {};   // type = 0 = DEFAULT
iplAirAbsorptionCalculate(ctx, {0,0,0}, {0, -fake, 0}, &model, out3);
```

```cpp
// 方式二：如果不想依赖 phonon（内联 3 行）
float absorption[3];
for (int b = 0; b < 3; ++b) {
    static const float c[3] = {0.0002f, 0.0017f, 0.0182f};
    absorption[b] = (d >= 1.0f) ? powf(d, -6.0f * c[b]) : 1.0f;
}
```

**两种方式结果完全一致**（§3 实测证明）。

---

## 6. 相关文档

- `DIRECT_EFFECT_PARAMS.md` —— `a1+47492` 的 `airAbsorption[3]` 去向
- `ENGINE_OFFSETS.md` —— `a1+6160` 函数指针槽
- `VERIFICATION.md` §7 —— 之前的"未确认"项，本文件关闭
