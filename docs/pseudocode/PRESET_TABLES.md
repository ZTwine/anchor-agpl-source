# ⭐⭐ 预设表完整数据（23 项）

**表基址**：`0x180448610`，每项 **64 字节**

```c
struct PresetEntry {           // 64 字节
    int         id;            // +0   预设 ID
    int         _pad;          // +4
    const char* identifier;    // +8   "position.front"
    const char* _null1;        // +16  NULL
    const char* _null2;        // +24  NULL
    const char* nameZh;        // +32  "正前方"
    const char* nameEn;        // +40  "Front"
    const char* descZh;        // +48  "方位 0° / 仰角 0°"
    const char* descEn;        // +56  "Az 0 / El 0"
};
```

**引用点**：`sub_18034B090` 行 55-61（线性查找 ID）

---

## 1. 定位预设（18 项，ID 0-31）

| ID | 标识符 | 中文名 | 英文名 | 方位角 | 仰角 |
|---|---|---|---|---|---|
| **0** | `position.front` | 正前方 | Front | 0° | 0° |
| **1** | `position.left` | 正左侧 | Left | -90° | 0° |
| **2** | `position.right` | 正右侧 | Right | 90° | 0° |
| **3** | `position.behind` | 正后方 | Behind | 180° | 0° |
| **4** | `position.above` | 正上方 | Above | 0° | 90° |
| **14** | `position.below` | 正下方 | Below | 0° | -90° |
| **20** | `position.front-left` | 左前方 | Front left | -45° | 0° |
| **21** | `position.front-right` | 右前方 | Front right | 45° | 0° |
| **22** | `position.back-left` | 左后方 | Back left | -135° | 0° |
| **23** | `position.back-right` | 右后方 | Back right | 135° | 0° |
| **24** | `position.front-left-up` | 左前上方 | Front left above | -45° | 35° |
| **25** | `position.front-right-up` | 右前上方 | Front right above | 45° | 35° |
| **26** | `position.back-left-up` | 左后上方 | Back left above | -135° | 35° |
| **27** | `position.back-right-up` | 右后上方 | Back right above | 135° | 35° |
| **28** | `position.front-left-down` | 左前下方 | Front left below | -45° | -35° |
| **29** | `position.front-right-down` | 右前下方 | Front right below | 45° | -35° |
| **30** | `position.back-left-down` | 左后下方 | Back left below | -135° | -35° |
| **31** | `position.back-right-down` | 右后下方 | Back right below | 135° | -35° |

**⭐ 坐标系验证**（与 `SPHERICAL_TO_CARTESIAN.md` 一致）：
| 方位角 | 仰角 | 世界坐标 | 位置 |
|---|---|---|---|
| 0° | 0° | (0, 0, -1) | 正前方 ✅ |
| 90° | 0° | (1, 0, 0) | 正右侧 ✅ |
| -90° | 0° | (-1, 0, 0) | 正左侧 ✅ |
| 180° | 0° | (0, 0, 1) | 正后方 ✅ |
| 0° | 90° | (0, 1, 0) | 正上方 ✅ |

**ID 编码规律**：
- `0-4`：基本方向（front/left/right/behind/above）
- `14`：below（单独）
- `20-23`：水平 45° 组合
- `24-27`：上方 35° 组合
- `28-31`：下方 -35° 组合

---

## 2. 空间预设（5 项，ID 40-44）

| ID | 标识符 | 中文名 | 英文名 | 空间量 |
|---|---|---|---|---|
| **40** | `space.intimate` | 贴耳 | Intimate | **0.00** |
| **41** | `space.near` | 近场 | Near | **0.20** |
| **42** | `space.room` | 房间 | Room | **0.45** |
| **43** | `space.hall` | 大厅 | Hall | **0.70** |
| **44** | `space.distant` | 远方 | Distant | **0.90** |

**⚠️ 修正 `SPACE_PRESET.md`**：之前说表在 `0x180448A98` 且"无代码引用" ——
**实际表在 `0x180448610`，被 `sub_18034B090` 引用**。

之前查的 `0x180448A98` 是**同一个表的另一部分**（偏移 +0x488），
因为表项大小是 64 字节，`0x180448610 + 18*64 = 0x180448A90` ≈ `0x180448A98`。

---

## 3. 查找逻辑（`sub_18034B090` 行 53-62）

```c
if (id >= 0) {
    const char* p = &unk_180448610;        // 表基址
    while (*(int*)p != id) {                // ⭐ 线性查找 ID
        p += 64;                            // 每项 64 字节
        if (p == "position.front")           // 结束标记
            goto not_found;
    }
    // 找到 → 加载预设
}
```

**⚠️ 结束标记是字符串地址比较**（`p == "position.front"`）—— 这是编译器的优化，
实际是 `p == 表基址 + N*64`（N = 表项数）。

---

## 4. 加载预设的副作用（`sub_18034B090` 行 63-83）

```c
*(u8*)(a1 + 59288) = 1;                     // "预设已加载"标志
*(u32*)(a1 + 59292) = sub_18001D7C0();      // 时间戳
sub_180018110(a1 + 58232, ...);             // 复制预设数据到 a1+58232
// ── 写 PRESET_REFERENCE ──
sub_18002FF20(&v33, "PRESET_REFERENCE");
sub_180141C50(v36, &v33);                   // 写入状态树
```

**相关偏移**：

| 偏移 | 含义 |
|---|---|
| `+58232` | 预设数据区 |
| `+59288` | "预设已加载"标志 |
| `+59292` | 加载时间戳 |

---

## 5. 预设引用状态键

**`PRESET_REFERENCE`** 是状态树节点（`sub_18034B790` 行 97-102）：

```c
sub_18002FF20(&v46, "PRESET_REFERENCE");
sub_180143790(a1 + 408, v49, &v46);        // 写入 APVTS 状态树
sub_1800324D0(v52, 0);                      // 写 int 0
```

**`sub_18034B790` 行 64-95** 还维护一个 **1024 字节的缓冲区**（`a1+58256`）：
```c
memset(v61, 0, 0x400);                      // 1024 字节清零
// 64 个双字清零（行 66-76）
memcpy(a1 + 58256, v61, 0x400);             // 拷到 a1+58256
```

**⇒ `a1+58256` = 1024 字节的预设缓存区**

---

## 6. 预设文件格式关联

`sub_18034B790` 的字符串：`PRESET_REFERENCE` / `schema` / `parameterCount`

**⇒ 预设文件有 `schema` 和 `parameterCount` 字段**（与 `STATE_FORMAT_FINAL.md` 一致）
