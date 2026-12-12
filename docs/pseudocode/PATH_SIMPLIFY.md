# ⭐⭐ 轨迹简化（Douglas-Peucker）—— 录制后处理

**之前完全没发现的功能链**：

```
sub_18034E420  录制采样（24 字节/样本，上限 4096）
     ↓
sub_180406AA0  Douglas-Peucker 简化（递归二分，上限 64 节点）
     ↓
sub_180406150  点到线段的垂直距离计算
     ↓
MOTION_PATH 节点数组（16 字节/节点）
```

---

## 1. `sub_180406150` —— 偏离度计算（228 行）

**签名**：
```c
float sub_180406150(
    void**  a1,     // 节点数组指针的指针
    int     a2,     // 段起点索引
    int     a3,     // 段终点索引
    float*  a4);    // 输出：最大偏离距离
```

### 1.1 数据布局（24 字节/节点）

```c
struct RecordNode {      // 24 字节
    float  x, y, z;      // +0
    double time;         // +16
};
// 访问：*(double*)(base + 24*idx + 16)
```

### 1.2 算法（行 53-122）

```c
// ── 段时间跨度（行 61-64）──
double t0 = *(double*)(base + 24*a2 + 16);           // 起点时间
double t1 = *(double*)(base + 24*a3 + 16);           // 终点时间
double dt = fmax(t1 - t0, 1e-6);                     // ⭐ 防除零

float maxDist = 0.0f;
*a4 = 0.0f;

// ── 遍历段内所有点（行 66-122）──
for (i = a2 + 1; i < a3; ++i) {
    // ── 该点在时间上的归一化位置（行 77）──
    float u = (double)(node[i].time - t0) / dt;

    // ── 线段上的对应点（时间线性插值）──
    float px = start.x + (end.x - start.x) * u;
    float py = start.y + (end.y - start.y) * u;
    float pz = start.z + (end.z - start.z) * u;

    // ── 点到线段的距离（行 84-94）──
    float dx = node[i].x - px;
    float dy = node[i].y - py;
    float dz = node[i].z - pz;
    float d = sqrtf(dx*dx + dy*dy + dz*dz);

    // ── 保留最大偏离（行 97-102）──
    if (d > maxDist) {
        *a4 = d;
        maxDist = d;
        bestIdx = i;                                 // ⭐ 记录最大偏离点索引
    }
}
```

**⚠️ 关键**：这里用的是**时间线性插值**（不是几何最近点）——
线段上的对应点按 `u = (t - t0) / (t1 - t0)` 计算。

**⇒ 这是「时间参数化」的 Douglas-Peucker**，不是标准几何版本。

---

## 2. `sub_180406AA0` —— 递归二分简化（327 行）

**签名**：
```c
void* sub_180406AA0(
    void*   a1,     // 输出：节点数组（64 节点上限）
    void**  a2,     // 输入：RecordNode 数组 {begin, end}
    float*  a3,     // ?
    float*  a4,     // 阈值（容差）
    float*  a5);    // 输出：实际使用的容差
```

### 2.1 边界检查（行 80-100）

```c
n = (a2[1] - *a2) / 24;                    // 节点数
if (n < 2 || *(double*)(*a2 + 16) >= *(double*)(a2[1] - 8)) {
    // ── 少于 2 个节点，或时间倒序 → 返回全零 ──
    memset(v65, 0, sizeof(v65));           // 64 节点 × 16 字节
    memcpy(a1, v65, ...);
    return a1;
}
```

**⚠️ `*(double*)(*a2+16) >= *(double*)(a2[1]-8)`** = 首节点时间 >= 末节点时间 → 拒绝

### 2.2 初始索引对（行 103-112）

```c
Src[0] = 0;                                // 起点索引
Src[1] = n - 1;                            // 终点索引
// 拷到工作数组
```

### 2.3 递归主循环（行 116-152）

```c
while (1) {
    // ── 在当前段内找最大偏离点（行 119-150）──
    float maxD = 0.0f;
    int bestIdx = 0;
    int segStart = stack[0], segEnd = stack[1];

    for (k = 1; k < count; ++k) {
        int idx = sub_180406150(&nodes, stack[k-1], stack[k], &d);
        if (d > maxD) {
            maxD = d;
            bestIdx = idx;
            bestPos = k;
        }
    }

    *a4 = maxD;                            // 记录最大偏离

    // ── 终止条件（行 151）──
    if (threshold >= maxD       // 偏离 < 阈值
        || count >= 0x40        // ⭐ 已达 64 个节点
        || bestPos == 0)        // 没有新点可插入
        break;

    // ── 在最大偏离点处二分（行 153-...）──
    // 把 bestIdx 插入工作数组，递归处理两半
}
```

**⭐ 终止条件**：
1. `maxDist <= threshold`（足够精确）
2. `count >= 64`（**节点数上限 64**，与 `sub_180406690` 一致）
3. `bestPos == 0`（无新点）

---

## 3. 完整数据流

```
录制（sub_18034E420）
  └─ 24 字节/样本：{float x,y,z; double time}
     上限 4096 个
     时间 clamp [0, 120] 秒
        ↓
简化（sub_180406AA0 + sub_180406150）
  └─ 时间参数化 Douglas-Peucker
     阈值由调用方给
     上限 64 个节点
        ↓
转换（24 → 16 字节）
  └─ MOTION_PATH 节点：{float x,y,z,time}
        ↓
写入状态树 + 参数
  └─ pathMode=1, motion=0, motionEnabled=0, motionPaused=0
     azimuth/elevation/sourceDistance = 最后位置
```

---

## 4. 重实现要点

| 项 | 值 |
|---|---|
| 录制缓冲 | 24 字节/样本，上限 **4096** |
| 时间上限 | **120 秒** |
| 移动判定阈值 | `distance > 0.02` |
| 写入条件 | `t > last + 1e-5` |
| 满容量行为 | 覆盖最后一个 |
| 简化算法 | 时间参数化 Douglas-Peucker |
| 简化上限 | **64 节点** |
| 偏离度 | 点到「时间插值线段」的距离 |
| 防除零 | `dt = max(t1-t0, 1e-6)` |
| 拒绝条件 | `n < 2` 或时间倒序 |

---

## 5. 相关函数清单

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_18034E420` | 3099 B | ⭐ 录制主逻辑 |
| `sub_180406AA0` | 1691 B | ⭐ Douglas-Peucker 简化 |
| `sub_180406150` | 1343 B | ⭐ 偏离度计算 |
| `sub_18034BEB0` | 360 B | 缓冲区后处理 |
| `sub_18034F040` | 172 B | 位置 → 球坐标（azimuth/elevation/sourceDistance） |
| `sub_18040AE70` | ? | 内存分配（`operator new`） |
