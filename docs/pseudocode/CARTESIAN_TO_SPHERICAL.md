# ⭐ 直角坐标 → 球坐标（`sub_1801B07A0`，97 行）

**这是 `sub_1801A8C70`（球→直角）的逆函数。之前完全没逆。**

**签名**：`float* sub_1801B07A0(float* out, float* xyz)`

**调用点**：`sub_18034F040`（录制停止时把最后位置转成球坐标写回参数）

---

## 1. 完整实现

```c
float* sub_1801B07A0(float* a1, float* a2)
{
    // ── ① 输入钳位（行 33-82）──
    //    三个分量各自 clamp(-50, 50)，NaN → -50
    float x = clamp(isnan(a2[0]) ? -50.0f : a2[0], -50.0f, 50.0f);
    float y = clamp(isnan(a2[1]) ? -50.0f : a2[1], -50.0f, 50.0f);
    float z = clamp(isnan(a2[2]) ? -50.0f : a2[2], -50.0f, 50.0f);
    // ⭐ 与 sub_1801A8B30 (clamp3) 相同的逻辑

    // ── ② 水平距离（行 83）──
    float horiz = hypotf(x, z);          // √(x² + z²)

    // ── ③ 三维距离（行 84）──
    float dist = hypotf(horiz, y);       // √(horiz² + y²) = √(x²+y²+z²)

    // ── ④ 方位角（行 85-90）──
    float azimuth = 0.0f;
    if (horiz > 1e-5f)
        azimuth = atan2f(x, -z) * 57.29578f;    // ⭐ 注意是 -z
    a1[0] = azimuth;

    // ── ⑤ 仰角（行 91-93）──
    float elevation = 0.0f;
    if (dist > 1e-5f)
        elevation = atan2f(y, horiz) * 57.29578f;
    a1[1] = elevation;

    // ── ⑥ 距离（行 94）──
    a1[2] = dist;

    return a1;
}
```

---

## 2. ⭐ 公式与常量

| 项 | 公式 | 常量 |
|---|---|---|
| 水平距离 | `hypotf(x, z)` | — |
| 三维距离 | `hypotf(horiz, y)` | — |
| **方位角** | `atan2f(x, -z) * 57.29578f` | `0x180449CB0` = **57.295780181884766**（= 180/π） |
| **仰角** | `atan2f(y, horiz) * 57.29578f` | 同上 |
| 距离 | `dist` | — |
| 零判定阈值 | `1e-5f` | `0x180449C6C` = `9.999999747378752e-06` |
| 钳位范围 | `[-50, 50]` | `0x180449CDC` / `0x180449CAC` |
| NaN 替换 | `-50.0f` | `0x180449CDC` |

### 2.1 ⭐ 方位角用 `-z`（验证坐标系）

```c
azimuth = atan2f(x, -z) * (180/π);
```

**验证**（与 `sub_1801A8C70` 的 `x = sin(az)·cos(el)`, `z = -cos(az)·cos(el)` 互逆）：

| 世界坐标 | `atan2f(x, -z)` | 方位角 | 位置 |
|---|---|---|---|
| (0, 0, -1) | `atan2(0, 1)` | **0°** | 正前方 ✅ |
| (1, 0, 0) | `atan2(1, 0)` | **90°** | 正右侧 ✅ |
| (-1, 0, 0) | `atan2(-1, 0)` | **-90°** | 正左侧 ✅ |
| (0, 0, 1) | `atan2(0, -1)` | **180°** | 正后方 ✅ |

**⇒ 与 `PRESET_TABLES.md` 的 18 个定位预设完全一致** ✅

### 2.2 零判定

```c
if (horiz <= 1e-5f) azimuth = 0.0f;       // 退化：x≈0 且 z≈0
if (dist  <= 1e-5f) elevation = 0.0f;     // 退化：原点
```

**⇒ 原点时返回 (0, 0, 0)**，避免 `atan2(0,0)` 未定义。

---

## 3. 往返一致性验证

```
球 → 直角（sub_1801A8C70）:
  x = sin(az)·cos(el) · r
  y = sin(el) · r
  z = -cos(az)·cos(el) · r

直角 → 球（sub_1801B07A0）:
  horiz = √(x² + z²) = r·cos(el)
  dist  = √(x²+y²+z²) = r
  az    = atan2(x, -z) = atan2(sin(az)cos(el), cos(az)cos(el)) = az  ✅
  el    = atan2(y, horiz) = atan2(sin(el)·r, cos(el)·r) = el  ✅
  r     = dist = r  ✅
```

**⇒ 完美互逆**（在 `r > 1e-5` 且未触及 clamp 边界时）

**⚠️ 注意**：`sub_1801A8C70` 的输入 clamp 是 `[-90, 90]`（仰角），
`sub_1801B07A0` 的输入 clamp 是 `[-50, 50]`（位置）——
**两者 clamp 范围不同**，往返可能丢失超出 ±50 的坐标。

---

## 4. 使用场景

`sub_18034F040`（172 B）—— 录制停止时：
```c
void sub_18034F040(__int64 a1, __int64* a2)
{
    float pos[3];
    float* clamped = sub_1801A8B30(pos, (float*)a2);   // clamp3(-50, 50)
    float* sph = sub_1801B07A0(sph_out, clamped);      // ⭐ 直角 → 球

    sub_1801AD550(a1, "azimuth",       sph[0], 0);
    sub_1801AD550(a1, "elevation",     sph[1], 0);
    sub_1801AD550(a1, "sourceDistance", sph[2], 0);
}
```

**⇒ 录制结束时，把最后位置转成 `azimuth`/`elevation`/`sourceDistance` 写回参数**

---

## 5. 与预设表的对应

`PRESET_TABLES.md` 的 18 个定位预设：
| 预设 | 方位角 | 仰角 | 反算验证 |
|---|---|---|---|
| `position.front` | 0° | 0° | `atan2(0, 1)` = 0° ✅ |
| `position.left` | -90° | 0° | `atan2(-1, 0)` = -90° ✅ |
| `position.right` | 90° | 0° | `atan2(1, 0)` = 90° ✅ |
| `position.behind` | 180° | 0° | `atan2(0, -1)` = 180° ✅ |
| `position.above` | 0° | 90° | `atan2(1, 0)` = 90° ✅ |
| `position.below` | 0° | -90° | `atan2(-1, 0)` = -90° ✅ |

**⇒ 预设表的 18 项与本函数完全自洽** ✅
