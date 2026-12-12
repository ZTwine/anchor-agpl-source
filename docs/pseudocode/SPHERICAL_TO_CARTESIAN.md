# ⭐ `sub_1801A8C70` —— 真正的球坐标 → 直角坐标

**这是我一直漏掉的关键函数。** 之前误把 `sub_1801A8B30`（clamp3）当成球坐标转换。

**签名**：`float* sub_1801A8C70(float* out, float* sph, float scale)`
- `out` = 输出 XYZ（3 个 float）
- `sph` = `{azimuth, elevation, ???}`（3 个 float）
- `scale` = 距离缩放系数

**调用点**：`sub_18034C1B0`（声源位置读取器，被 `sub_1801ABC20` 调用 6 次）

---

## 1. 完整实现（110 行）

```c
float* sub_1801A8C70(float* a1, float* a2, float a3)
{
    // ── ① 方位角：NaN → 0，remainderf 折回 [-180, 180] ──
    float az = a2[0];
    if (isnan(az)) az = 0.0f;
    az = remainderf(az, 360.0f);              // ⭐ 折回 [-180, 180]
    float azRad = az * 0.017453292f;

    // ── ② 仰角：NaN → -90，clamp [-90, 90] ──
    float el = a2[1];
    if (isnan(el)) el = -90.0f;               // 常量 -1028390912 = -90.0f
    el = clamp(el, -90.0f, 90.0f);            // 常量 1119092736 = 90.0f
    float elRad = el * 0.017453292f;

    // ── ③ 球坐标 → 单位方向向量 ──
    float cosEl = cosf(elRad);
    float v16 = sinf(azRad) * cosEl;          // x = sin(az)·cos(el)
    float v17 = sinf(elRad);                  // y = sin(el)
    float v20 = -cosf(azRad) * cosEl;         // z = -cos(az)·cos(el)

    // ── ④ 归一化（sub_18040CFE0）──
    //    v44 = {0.001, v16, v17, v20}（第一个分量是 0.001）
    //    v21 = sub_18040CFE0(&v44, v45, v19);
    float unitLen = *v22;                     // 归一化后的长度

    // ── ⑤ 距离缩放 ──
    //    scale: NaN → 0.001，clamp [0.001, 50.0]
    float scale = a3;
    if (isnan(scale)) scale = 0.001f;         // 常量 981668463 = 0.001f
    scale = clamp(scale, 0.001f, 50.0f);      // 常量 1112014848 = 50.0f

    float maxDist = fminf(scale / unitLen, 86.610001f);   // ⭐ 上限 86.61

    // ── ⑥ 实际距离：NaN → 0，clamp [0, maxDist] ──
    float r = a2[2];
    if (isnan(r)) r = 0.0f;
    r = clamp(r, 0.0f, maxDist);

    // ── ⑦ 输出 ──
    a1[0] = r * v16;      // X
    a1[1] = r * v17;      // Y
    a1[2] = r * v20;      // Z
    return a1;
}
```

---

## 2. ⭐ 与 `sub_1801A8B30` 的区别

| 函数 | 作用 | 常量 |
|---|---|---|
| `sub_1801A8C70` | **真正的球坐标 → 直角坐标** | 0.017453292, ±90, 86.61, 0.001, 50 |
| `sub_1801A8B30` | **只是 clamp3(x, -50, 50)** + NaN→-50 | ±50 |

**我之前的错误**：`agent.md` §3.7.5 把 `sub_1801A8B30` 描述成"球坐标→直角坐标"。
**实际**：它是位置钳位，球坐标转换是 `sub_1801A8C70`。

---

## 3. 坐标系确认

```
x = sin(az) · cos(el)    →  az=0 时 x=0
y = sin(el)              →  el=90° 时 y=1（正上方）
z = -cos(az) · cos(el)   →  az=0 时 z=-1（正前方）
```

**与 §7.0.1 的坐标系（X 右 / Y 上 / −Z 前）完全一致** ✅

| az | el | 结果 |
|---|---|---|
| 0° | 0° | (0, 0, **-1**) → 正前方 |
| 90° | 0° | (**1**, 0, 0) → 正右方 |
| -90° | 0° | (**-1**, 0, 0) → 正左方 |
| 180° | 0° | (0, 0, **1**) → 正后方 |
| 0° | 90° | (0, **1**, 0) → 正上方 |

---

## 4. 距离上限 86.61 的来源

```
maxDist = fminf(scale / unitLen, 86.610001f)
```

**`86.61` 与宿主参数 `sourceDistance` 的上限一致**（`agent.md` §4.1）：
```
sourceDistance: start=0.0, end=86.61, interval=1e-6, default=1.0, skew=0.35
```

`86.61 = 100 × cos(30°)` ≈ 86.6025 —— 可能是场景半径的几何约束。

---

## 5. `sub_18034C1B0`（声源位置读取器，27 行反汇编）

```asm
2   mov rax, [rcx+12C0h]        ; a1+4800 = azimuth 参数指针
6   mov r9d, [rax]              ; 读值
8   mov rax, [rcx+12C8h]        ; a1+4808 = elevation
10  mov r8d, [rax]
12  mov rax, [rcx+12D0h]        ; a1+4816 = sourceDistance
14  mov ecx, [rax]
9/13/16  存入栈上 sph[3]
4   movss xmm2, dword_180449CAC ; ⭐⭐ scale = 50.0（固定常量！）
18  call sub_1801A8C70
19-22  拷 12 字节到输出
```

```c
float* sub_18034C1B0(__int64 a1, float* a2)
{
    // ── 读三个宿主参数 ──
    float sph[3];
    sph[0] = **(u32**)(a1 + 4800);     // azimuth
    sph[1] = **(u32**)(a1 + 4808);     // elevation
    sph[2] = **(u32**)(a1 + 4816);     // sourceDistance

    // ── 球坐标 → 直角坐标 ──
    // ⭐⭐ 第三个参数 scale 是【固定值 50.0】，不是 sourceDistance！
    float* result = sub_1801A8C70(v10, sph, 50.0f);

    // ── 输出（12 字节）──
    *(u64*)a2 = *(u64*)result;
    *(u32*)(a2 + 8) = result[2];
    return a2;
}
```

### 5.1 ⚠️ 重要修正：`scale` 是固定 50.0

**之前文档写**："`scale` = 距离缩放系数"（未说明具体值）

**实际**（反汇编行 4）：`movss xmm2, cs:dword_180449CAC` = **50.0**

**含义**：
```c
maxDist = min(scale / unitLen, 86.61f) = min(50.0 / 1.0, 86.61) = 50.0
```
（`unitLen` 归一化后 ≈ 1.0）

**⇒ `sourceDistance` 参数的实际有效范围被限制在 [0, 50]**，
尽管参数注册的上限是 `86.61`（`agent.md` §4.1）。

**参数范围**：`sourceDistance: start=0.0, end=86.61`
**实际生效**：clamp 到 `[0, 50.0]`（因为 `maxDist = min(50/unitLen, 86.61)`）

**参数指针**（与 `SNAPSHOT_BYTE_MAP.md` 一致）：
| 偏移 | 参数 |
|---|---|
| `a1+4800` | `azimuth` |
| `a1+4808` | `elevation` |
| `a1+4816` | `sourceDistance` |

---

## 6. 在 `sub_1801ABC20` 里的 6 次调用

| 行号 | 用途 |
|---|---|
| 210 | 位置初始化 |
| 424 | 位置更新 |
| 446 | 位置更新 |
| 465 | 位置更新 |
| 476 | 位置更新 |
| **495** | ⭐ 位置漂移检测（与 `a1+3272/3276/3280` 比较） |

---

## 7. 对 Linux 实现的影响

**当前实现的问题**：
1. 我用的是 `evaluateTrajectory` 的输出，**没有经过 `sub_1801A8C70`**
2. `sourceMode == Manual` 时，应该用 `azimuth/elevation/sourceDistance` 算位置，
   而不是用轨迹参数

**正确流程**：
```
controlSource == Manual(0):
    位置 = sub_1801A8C70({azimuth, elevation, sourceDistance}, scale)

controlSource == InternalMotion(1):
    位置 = 轨迹模型输出

controlSource == HostAutomation(2):
    位置 = 宿主自动化
```

**`a1+4800/4808/4816` 的三个参数在 `controlSource` 分派里的作用需要进一步确认。**
