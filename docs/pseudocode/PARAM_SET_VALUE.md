# ⭐ 参数写入与 posX/posY/posZ（`sub_1801AD550`，74 行）

**签名**：`void sub_1801AD550(__int64 a1, const char* name, float value, __int64 sourceTag)`

**调用点**：录制停止（`sub_18034E420`）、预设加载（`sub_18034B090`）等

---

## 1. ⭐⭐ 发现的隐藏参数：`posX` / `posY` / `posZ`

**这三个参数不在 45 个宿主参数里** —— 它们是**内部参数**，用于直接位置控制。

### 1.1 完整流程（行 11-44）

```c
void sub_1801AD550(__int64 a1, const char* name, float value, __int64 sourceTag)
{
    // ── ① 清除"位置漂移"标志（行 11-20）──
    if (*(u8*)(a1 + 3269) != 0
        && (strcmp(name, "azimuth") == 0
         || strcmp(name, "elevation") == 0
         || strcmp(name, "sourceDistance") == 0
         || strcmp(name, "posX") == 0
         || strcmp(name, "posY") == 0
         || strcmp(name, "posZ") == 0))
    {
        *(u8*)(a1 + 3269) = 0;       // ⭐ 位置变了 → 清除漂移检测标志
    }

    // ── ② 诊断日志（行 21-25）──
    if (sourceTag != 0 && !isnan(value)) {
        int asInt = (int)(value + 0x4338000000000000);   // ⭐ MSVC float→int 技巧
        sub_1801B09D0(a1, name, asInt, sourceTag);       // diagLog
    }

    // ── ③ posX/posY/posZ 特殊处理（行 26-44）──
    if (strcmp(name, "posX") == 0
     || strcmp(name, "posY") == 0
     || strcmp(name, "posZ") == 0)
    {
        float pos[3];
        sub_18034C1B0(a1, pos);          // ⭐ 读当前声源位置（球→直角）

        if (strcmp(name, "posX") == 0)      pos[0] = value;
        else if (strcmp(name, "posY") == 0) pos[1] = value;
        else                                pos[2] = value;

        sub_18034D790(a1, pos);         // ⭐ 写回位置（会更新 azimuth/elevation/distance）
    }
    // ── ④ 普通参数（行 45-72）──
    else
    {
        // 查找参数对象
        auto* id = sub_180030EA0(&v15, name);           // 名字 → ParamID
        auto* param = sub_1801A4C40(a1 + 352, *id);     // ParamID → 参数对象

        if (param != nullptr) {
            if (isnan(value)) {
                // NaN → 重置为默认值
                (*(void(**)(i64))(*(u64*)param + 24))(param);
                sub_18005D080(param);
            }

            float cur = sub_18005D300(param);            // 当前值
            float def = (*(float(**)(i64))(*(u64*)param + 8))(param);   // 默认值

            if (fabsf(cur - def) >= 1e-7f) {
                if (*(u8*)(a1 + 54272) == 0
                    || sub_18040CFD0(*(u64*)(a1+608), *(u64*)(a1+616), param) == *(u64*)(a1+616))
                {
                    // ── 完整更新链 ──
                    sub_18005CCC0(param);    // 标记脏
                    sub_180060C60(param);    // 通知监听者
                    sub_18005D9B0(param);    // 触发回调
                } else {
                    sub_180060C60(param);    // 只通知
                }
            }
        }
    }
}
```

---

## 2. ⭐ `posX`/`posY`/`posZ` 的语义

**它们是「直角坐标位置」的三个分量**，与 `azimuth`/`elevation`/`sourceDistance`（球坐标）**互相同步**。

```
写 posX/posY/posZ:
  ① 读当前球坐标 → 直角坐标（sub_18034C1B0）
  ② 替换对应分量
  ③ sub_18034D790 写回（内部转回球坐标，更新 azimuth/elevation/sourceDistance）

写 azimuth/elevation/sourceDistance:
  直接更新参数（下次 process 时 sub_18034C1B0 读出转直角）
```

**⇒ 两套参数表示同一位置，双向同步**

### 2.1 `sub_18034D790`（2042 B）—— 位置写回

从 `sub_18034D790` 的字符串看：
```
radius, motionHeight, orbitStart, ...
```

**⚠️ 需要进一步分析** —— 它可能不只是写位置，还更新轨迹参数。

---

## 3. ⭐ `a1+3269` 位置漂移标志

```c
if (*(u8*)(a1 + 3269) != 0 && (是位置参数))
    *(u8*)(a1 + 3269) = 0;
```

**与 `HOST_PROCESS.md` 的漂移检测对应**：
```c
// sub_1801ABC20 行 490-503
if (*(u8*)(a1 + 3269) != 0) {
    // 声源位置漂移检测
    v67 = sub_18034C1B0(a1, &v119);
    v70 = dist(v67, lastPos);
    if (v70 > 1e-4 && ...)
        *(u8*)(a1 + 3269) = 0;        // 位置变了 → 清标志
}
```

**⇒ `a1+3269` = "位置未确认"标志**，写位置参数时清除。

---

## 4. ⭐ MSVC float→int 技巧（行 23）

```c
int asInt = (int)(value + 6.755399441055744e15);   // = 0x4338000000000000
```

**这是 `HOST_PROCESS.md` §3.6 记录的同一个技巧** —— MSVC 的 float→int 快速转换。

---

## 5. 参数更新链（行 57-70）

```c
if (fabsf(current - default) >= 1e-7f) {     // ⭐ 值真的变了
    if (无自动化 || 参数不在自动化列表) {
        sub_18005CCC0(param);    // ① 标记脏（需要通知宿主）
        sub_180060C60(param);    // ② 通知监听者
        sub_18005D9B0(param);    // ③ 触发值变化回调
    } else {
        sub_180060C60(param);    // 只通知（自动化中，避免反馈循环）
    }
}
```

**⚠️ 阈值 `1e-7f`** —— 小于这个变化不触发更新。

**`a1+54272`** = "自动化进行中"标志
**`a1+608` / `a1+616`** = 自动化参数列表（begin/end）

---

## 6. 相关函数

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_1801AD550` | 638 B | ⭐ 参数写入（含 posX/Y/Z） |
| `sub_18034D790` | 2042 B | 位置写回 + 轨迹参数更新 |
| `sub_18034C1B0` | 101 B | 读声源位置（球→直角） |
| `sub_18034F040` | 172 B | 位置 → 球坐标写回参数 |
| `sub_1801A4C40` | 28 B | ParamID → 参数对象查找 |
| `sub_180030EA0` | ? | 参数名 → ParamID |
| `sub_1801B09D0` | 155 B | 诊断日志 |

---

## 7. 重实现要点

| 项 | 值 |
|---|---|
| 内部位置参数 | `posX` / `posY` / `posZ`（直角坐标） |
| 球坐标参数 | `azimuth` / `elevation` / `sourceDistance` |
| 同步方式 | 双向（写任一套自动更新另一套） |
| 位置漂移标志 | `a1+3269`（写位置时清除） |
| 更新阈值 | `fabsf(cur - def) >= 1e-7f` |
| NaN 处理 | 重置为默认值 |
| 自动化保护 | `a1+54272` 标志 + 参数列表检查 |
