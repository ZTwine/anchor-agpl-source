# `sub_1804072E0`（运动状态推进）完整实现

**签名（7 个参数，之前我误以为 4 个）**：
```c
__int64 sub_1804072E0(
    __int64 a1,      // 运动 DSP 状态块（引擎 +41312）
    __int64 a2,      // 输出：3 个 float（XYZ）
    float*  a3,      // MotionState（v153+16）
    __int64 a4,      // 宿主时序结构（v153+324）
    __int64 a5,      // 源位置输入（v153[13..15]）
    double  a6,      // blockSeconds = 128 / sampleRate
    char    a7);     // 有输入信号（a1+43884）
```

---

## 1. 状态块布局（`a1` = 引擎 +41312）

| 偏移 | 类型 | 含义 |
|---|---|---|
| `+0` | **double** | 平滑后的宿主 tempo（BPM） |
| `+8` | bool | freeRunning（退化为自由跑） |
| `+16` | double | motionPhase（归一化 0..1） |
| `+24` | double | **motionTravel**（累加值） |
| `+32` | double | motionStartSeconds |
| `+40` | int | 上一次 motion type |
| `+44` | bool | hasAnchor |
| `+45` | bool | hasClock |
| `+46` | bool | 上一次 reverse |
| `+47` | bool | needResync |
| `+48` | float | **motionDirectionPhase**（圈相位） |
| `+52` | int | 上一次 shapeId |

---

## 2. ⭐ 模型/预设变更 → 重置（行 79-113）

```c
if (*(u32*)a3 != *(u32*)(a1 + 40)              // motion type 变了
    || *((u32*)a3 + 40) != *(u32*)(a1 + 52))   // shapeId 变了
{
    if (*((u8*)a3 + 84) != 0) {                // spatialModel == true
        // ── 初始 phase = clamp(a3[38], 0, 2)，NaN → 0 ──
        //    a3[38] = MotionState.phaseInit（byte 152）
        v11 = a3[38];
        v12 = isnan(v11) ? 0.0 : v11;
        v15 = clamp(v12, 0.0, 2.0);            // 常量 0x4000000000000000 = 2.0
        *(double*)(a1 + 16) = v15;             // motionPhase
    } else {
        *(double*)(a1 + 16) = 0.0;
    }

    // ── 初始圈相位 = a3[39]（MotionState.initPhaseOff，byte 156）──
    v16 = a3[39];
    if (isnan(v16)) v16 = 0.0;
    *(float*)(a1 + 48) = v16;                  // motionDirectionPhase

    *(u8*)(a1 + 47) = 0;                       // needResync = false
    *(u8*)(a1 + 45) = 0;                       // hasClock = false
    *(float*)(a1 + 40) = *a3;                  // 记录 motion type
    *(float*)(a1 + 52) = a3[40];               // 记录 shapeId
    *(u8*)(a1 + 46) = *((u8*)a3 + 10);         // 记录 reverse
}
```

---

## 3. ⭐⭐ 圈相位翻转（行 114-147）—— 完整版

```c
if (*((u8*)a3 + 84) != 0) {                    // spatialModel
    v17 = *(u8*)(a1 + 46);                     // 上一次 reverse
    v18 = *((u8*)a3 + 10);                     // 当前 reverse

    if (v18 != v17) {                          // ⭐ reverse 翻转了
        v19 = *(u32*)a3;                       // motion type

        // ── 圈数倍数 ──
        if (v19 == 2)                          // Orbit
            v20 = 1.0;
        else if ((u32)(v19 - 6) <= 1)          // Spiral(6) / Helix(7)
            v20 = a3[32];                      // turns（byte 128）
        else if (v19 == 9)                     // FigureEight
            v20 = 1.0;
        else
            goto LABEL_29;                     // 其他模型不翻转

        // ── 方向 delta ──
        v21 = (v17 != 0) ? -1.0 : 1.0;         // 旧方向
        v22 = (v18 == 0) ? 1.0 : -1.0;         // 新方向
        // v22 - v21 = ±2

        // ── 缓动后的相位 × 2 圈 ──
        v23 = easing(*(u32*)a3, *((u32*)a3 + 23))  // sub_180407DA0(type, easing)
            * (v22 - v21) * v20;

        v24 = v23 + *(float*)(a1 + 48);
        *(float*)(a1 + 48) = remainderf(v24, 1.0);  // 折回 [-0.5, 0.5]
    }
}
LABEL_29:
*(u8*)(a1 + 46) = *((u8*)a3 + 10);             // 记录 reverse
```

**与 `agent.md` §3.7.8 的差异**：
- 我之前写的是 `mult = (Orbit || Figure8) ? 1.0 : turns`
- **实际**：只有 `Spiral(6)` / `Helix(7)` 用 `turns`，`Orbit(2)` 和 `FigureEight(9)` 用 `1.0`
- **其他模型（Linear/Flyby/Oscillation/CustomPath）直接跳过**

---

## 4. ⭐ 静止模型（行 148-157）

```c
if (*(u32*)a3 == 0) {                          // motion type == Static
    // ── 直接用源位置输入，clamp 后输出 ──
    v25 = *(u64*)a5;                           // 源位置 X,Y
    v77 = *(u32*)(a5 + 8);                     // 源位置 Z
    v26 = sub_1801A8B30(v83, (float*)&v76);    // clamp3(x,-50,50)
    *(u64*)a2 = *(u64*)v26;
    *(u32*)(a2 + 8) = v26[2];
    return a2;                                 // ⭐ 提前返回，不做相位推进
}
```

**Static 模式下不推进相位**，直接输出 clamp 后的源位置。

---

## 5. ⭐⭐ 节拍同步完整逻辑（行 158-275）

### 5.1 进入条件（行 169）

```c
if (a7 != 0 && (*(u8*)(a4 + 32) == 0 || *(u8*)(a4 + 2) != 0)) {
    // a7 = 有输入信号
    // a4+32 = 宿主"录音中"标志
    // a4+2 = 位置有变化
```

**只有"有输入信号"且"宿主在播放/位置变化"才推进相位。**

### 5.2 周期秒数（行 171-209）

```c
// ── duration 钳位 [0.125, 120] ──
//    常量 1123024896 = 0.125f, 1040187392 = 120.0f
v81 = a3[7];                                   // MotionState.duration（byte 28）
v34 = clamp(isnan(v81) ? 120.0f : v81, 0.125f, 120.0f);

// ── 是否启用同步 ──
v36 = false;
if (*((u8*)a3 + 9) != 0) {                     // syncEnabled（byte 9）
    // 宿主没播放 / tempo 无效 / tempo<=0 → freeRunning
    if (*(u8*)a4 == 0                           // 宿主未播放
        || isnan(*(double*)(a4 + 16))           // tempo 无效
        || *(double*)(a4 + 16) <= 0.0)          // tempo <= 0
        v36 = true;
}
*(u8*)(a1 + 8) = v36;                          // freeRunning

if (*((u8*)a3 + 9) != 0 && !v36) {
    // ── tempo 平滑（τ = 0.15 s）──
    if (*(double*)a1 > 0.0) {
        v37 = *(double*)a1;                     // 上次平滑的 tempo
        v38 = (*(double*)(a4 + 16) - v37) * -expm1(-a6 / 0.15) + v37;
    } else {
        v38 = *(double*)(a4 + 16);              // 首次：直接用宿主 tempo
    }
    *(double*)a1 = v38;                        // 保存平滑的 tempo

    // ── 每周期拍数 → 周期秒数 ──
    v39 = sub_180408A30(a3, a4);                // beatsPerCycle
    if (v39 <= 0.0)
        *(u8*)(a1 + 8) = 1;                     // 无法同步 → freeRunning
    else
        v34 = v39 * 60.0 / v38;                 // ⭐ 周期秒数
}
```

**关键**：`freeRunning` 时用 `duration`，同步时用 `beatsPerCycle * 60 / tempo`。

### 5.3 blockSeconds 钳位（行 210-225）

```c
// a6 = blockSeconds，clamp [0, 120]，NaN → 0
// 常量 0x405E000000000000 = 120.0
v42 = clamp(isnan(a6) ? 0.0 : a6, 0.0, 120.0);
v43 = v42 / v34;                               // ⭐ phaseStep
```

### 5.4 ⭐ 三条相位更新路径（行 227-271）

**路径 A：宿主节拍同步（绝对重锚）**（行 227-243）

```c
if (*((u8*)a3 + 9) != 0) {                     // syncEnabled
    if (*(u8*)(a1 + 8) == 0                    // 不 freeRunning
        && *(u8*)a4 != 0                        // 宿主在播放
        && (*(u8*)(a1 + 45) == 0                // 无锚点
            || *(u8*)(a1 + 47) != 0))           // 或需要重锚
    {
        v44 = *(double*)(a4 + 8);               // ⭐ ppqPos（音乐位置）
        if (!isnan(v44)) {
            v45 = sub_180408A30(a3, a4);        // beatsPerCycle
            if (v45 <= 0.0)
                v46 = *(double*)(a1 + 24);      // 保持原 travel
            else
                v46 = fmax(v44 / v45, 0.0);     // ⭐ travel = ppqPos / beatsPerCycle
            *(double*)(a1 + 24) = v46;
            goto LABEL_94;                      // 跳过增量累加
        }
    }
}
```

**路径 B：Spatial Precision + 宿主时钟（行 244-270）**

```c
else if (*((u8*)a3 + 84) != 0                  // spatialModel
      && *(u8*)(a4 + 33) != 0) {                // 有时钟
    v47 = *(double*)(a4 + 40);                  // 宿主位置（秒）
    if (!isnan(v47)) {
        v48 = *((double*)a3 + 18);              // MotionState.startRef（byte 144）
        if (!isnan(v48)
            && (*(u8*)(a1 + 45) == 0 || *(u8*)(a1 + 47) != 0)   // 无锚点或需重锚
            && *(u8*)(a1 + 44) == 0)                            // 且不是"已锚定"
        {
            // duration 钳位 [0.125, 120]
            v53 = clamp(isnan(a3[7]) ? 120.0f : a3[7], 0.125f, 120.0f);
            v51 = v47 - v48;                    // 宿主位置 - 起始参考
            *(double*)(a1 + 24) = fmax(v51 / v53, 0.0);  // ⭐ travel = (pos - startRef) / duration
            goto LABEL_94;
        }
    }
}
```

**路径 C：增量累加（行 271）**

```c
*(double*)(a1 + 24) = v43 + *(double*)(a1 + 24);   // travel += phaseStep
```

**三条路径总结**：

| 路径 | 条件 | travel 计算 |
|---|---|---|
| **A** | syncEnabled + 宿主播放 + (无锚点或需重锚) | `ppqPos / beatsPerCycle` |
| **B** | spatialModel + 有时钟 + (无锚点或需重锚) + 未锚定 | `(hostPos - startRef) / duration` |
| **C** | 其他 | `travel += blockSeconds / cycleSeconds` |

### 5.5 清除标志（行 273-274）

```c
*(u8*)(a1 + 44) = 0;    // hasAnchor = false
*(u8*)(a1 + 47) = 0;    // needResync = false
```

---

## 6. 漂移检测（行 276+）

```c
if (*(u8*)(a4 + 33) != 0) {                    // 有时钟
    v54 = *(double*)(a4 + 40);                  // 宿主位置（秒）
    if (!isnan(v54) && !isnan(*((double*)a3 + 18))) {
        // ...
    }
}
```

---

## 7. 与当前 Linux 实现的差距

| 项 | 原版 | Linux 版 | 状态 |
|---|---|---|---|
| 函数签名 | **7 参数** | 4 参数 | ❌ 错 |
| Static 提前返回 | 行 148-157 | 无 | ❌ 缺 |
| 模型变更重置（含 phaseInit/initPhaseOff） | 行 79-113 | 简化 | ⚠️ |
| 圈相位翻转的圈数规则 | Orbit/Figure8=1.0, Spiral/Helix=turns | 简化 | ⚠️ |
| 三条相位更新路径（A/B/C） | 行 227-271 | 只实现了 C | ❌ 缺 A、B |
| tempo 平滑（τ=0.15s） | 行 194-203 | 无 | ❌ 缺 |
| duration 钳位 [0.125, 120] | 行 171-184 | 无 | ❌ 缺 |
| blockSeconds 钳位 [0, 120] | 行 210-225 | 无 | ❌ 缺 |
| freeRunning 判定（3 个条件） | 行 186-190 | 简化 | ⚠️ |
| 有输入信号门控 | 行 169 | 无 | ❌ 缺 |
