# 空间预设（spacePreset）完整数据

## 1. ⭐ 5 档预设的数据表（`0x180448A98` 起，每档 0x40 字节）

**表基址**：`0x180448A98`（第 0 档的 ID 字段）
**每档大小**：`0x40` = 64 字节
**结构**：6 个 `const char*`（含 2 个 NULL）

```c
struct SpacePresetEntry {      // 64 字节
    const char* id;            // +0x00  "space.intimate"
    const char* _pad1;         // +0x08  NULL
    const char* _pad2;         // +0x10  NULL
    const char* nameZh;        // +0x18  "贴耳"
    const char* nameEn;        // +0x20  "Intimate"
    const char* descZh;        // +0x28  "空间 0% · 保留位置"
    const char* descEn;        // +0x30  "Space 0% / keep position"
    const char* _pad3;         // +0x38  （下一个条目的 id）
};
```

### 1.1 完整 5 档数据（实测读取）

| 索引 | ID | 中文名 | 英文名 | 中文描述 | 英文描述 |
|---|---|---|---|---|---|
| 0 | `space.intimate` | 贴耳 | Intimate | 空间 0% · 保留位置 | Space 0% / keep position |
| 1 | `space.near` | 近场 | Near | 空间 20% · 保留位置 | Space 20% / keep position |
| 2 | `space.room` | 房间 | Room | 空间 45% · 保留位置 | Space 45% / keep position |
| 3 | `space.hall` | 大厅 | Hall | 空间 70% · 保留位置 | Space 70% / keep position |
| 4 | `space.distant` | 远方 | Distant | 空间 90% · 保留位置 | Space 90% / keep position |

### 1.2 内存布局（实测地址）

```
0x180448A98  → 0x1804492F8  "space.intimate"
0x180448AA0  → NULL
0x180448AA8  → NULL
0x180448AB0  → 0x180449308  "贴耳"
0x180448AB8  → 0x180449310  "Intimate"
0x180448AC0  → 0x180449320  "空间 0% · 保留位置"
0x180448AC8  → 0x180449340  "Space 0% / keep position"
─────────────────────────────────────────────────  (+0x40)
0x180448AD8  → 0x180449360  "space.near"
0x180448AE0  → NULL
0x180448AE8  → NULL
0x180448AF0  → 0x18044936C  "近场"
0x180448AF8  → 0x180449374  "Near"
0x180448B00  → 0x180449380  "空间 20% · 保留位置"
0x180448B08  → 0x1804493A0  "Space 20% / keep position"
─────────────────────────────────────────────────  (+0x40)
0x180448B18  → 0x1804493C0  "space.room"
...
0x180448B58  → 0x180449420  "space.hall"
...
0x180448B98  → 0x180449480  "space.distant"
0x180448BB0  → 0x180449490  "远方"
0x180448BB8  → 0x180449498  "Distant"
0x180448BC0  → 0x1804494A0  "空间 90% · 保留位置"
0x180448BC8  → 0x1804494C0  "Space 90% / keep position"
```

### 1.3 前一个表（方位角预设，`0x180448A80`）

```
0x180448A80  → 0x1804492C8  "方位 135° / 仰角 -35°"
0x180448A88  → 0x1804492E8  "Az 135 / El -35"
```

**⇒ 同一个区域存放多个预设表**（方位角预设 + 空间预设）。

---

## 2. ⚠️ 表在二进制里无代码引用

**全库扫描结果**：
- 数据引用（`get_first_dref_to`）：**0 处**
- 代码引用（`get_first_fcref_to`）：**0 处**
- LEA 指令扫描（4.3 MB `.text` 逐字节）：**0 处**
- 立即数扫描（`0x1804492F8`）：**0 处**

**⇒ 这个表是运行时动态构建的**（UI 构造时从字符串资源拼装），
或**未被使用的遗留数据**。

**含义**：Linux 重实现时**不需要复现这个表的内存布局**，
只需要实现 5 档的**语义**（空间量 0/0.2/0.45/0.7/0.9）。

---

## 3. spacePreset → spaceAmount 的映射

**从描述文案提取**（唯一可靠来源）：

| 索引 | 预设 | 空间量 |
|---|---|---|
| 0 | Intimate / 贴耳 | **0.00** |
| 1 | Near / 近场 | **0.20** |
| 2 | Room / 房间 | **0.45** |
| 3 | Hall / 大厅 | **0.70** |
| 4 | Distant / 远方 | **0.90** |

**⚠️ 之前文档的推测值与此完全一致** ✅（`agent.md` §4.5）

---

## 4. spaceAmount 的使用链

```
UI 选择 spacePreset（0..4）
    ↓ 查表得 spaceAmount（0/0.2/0.45/0.7/0.9）
    ↓ 写入引擎 a1+44200（效果混合旋钮）
    ↓ sub_180409310 行 402-411：v51 = lerp(a1+44200, clamp(*a2,0,1), v34)
    ↓ sub_180408B30 的 a5 参数：> 0 → 三抽头分数延迟卷积
    ↓ sub_1804025E0(spaceAmount) → 12 个空间宏参数
```

**`a1+44200` = 效果混合旋钮 = spaceAmount**（`ENGINE_OFFSETS.md` §4）

**注意**：`a1+44200` 也接受**连续值**（不只是 5 档）——
`clamp(*a2, 0, 1)` 说明它可以是任意 0..1 的值。

---

## 5. 与 UI 的接口

**UI 需要写的**：`engine.spacePresetAmount`（0..1 连续值）

**UI 需要显示的**：5 档名称（中文/英文）+ 描述

| 档 | 中文名 | 英文名 | 中文描述 |
|---|---|---|---|
| 0 | 贴耳 | Intimate | 空间 0% · 保留位置 |
| 1 | 近场 | Near | 空间 20% · 保留位置 |
| 2 | 房间 | Room | 空间 45% · 保留位置 |
| 3 | 大厅 | Hall | 空间 70% · 保留位置 |
| 4 | 远方 | Distant | 空间 90% · 保留位置 |

---

## 6. 状态保存

**`spacePreset` 是状态键**（`.wondriftpreset` 的 JSON 字段，见 `STATE_FORMAT_FINAL.md`）：

```json
{
  "MOTION_PATH": {...},
  "motionScale": ...,
  "clipOffsetZ": ...,
  "spacePreset": ...        // ← 预设索引或空间量
}
```

**存索引还是值**：从 `sub_1803F4D60`（preset_write）的 JSON 键看，
`spacePreset` 与 `motionScale` / `clipOffsetZ` 并列 —— 推测存**索引**（0..4）。
需实际 dump 一次预设文件验证。
