# ⭐ 自定义路径插值（`sub_180406690`）

**125 行伪代码 / 197 行汇编。这是最后一个未逆的核心 DSP。**

**签名**：
```c
float* sub_180406690(
    float* a1,    // 输出：3 个 float（XYZ）
    float* a2,    // 节点数组（每节点 4 float = {x, y, z, time}）
    double a3,    // 归一化相位 t
    char   a4,    // pathSmooth（平滑标志）
    char   a5);   // reverse（反向）
```

**调用点**：`sub_180407E30`（轨迹求值）的 case 5（CustomPath）。

---

## 1. 节点数组布局

```c
// a2 指向节点数组，每节点 16 字节（4 float）
struct PathNode {
    float x;      // +0
    float y;      // +4
    float z;      // +8
    float time;   // +12  归一化时间（0..1）
};

int nodeCount = *((int*)a2 + 256);   // a2+1024 = 节点数
bool pathSmooth = *((u8*)a2 + 1028); // a2+1028 = 平滑标志
```

**节点数有效范围**：`2 <= nodeCount <= 64`（`(unsigned)(nodeCount - 2) <= 0x3E`）

---

## 2. 完整算法

### 2.1 相位归一化（行 43-53）

```c
double t = a3;
if (t < 0.0) t = 0.0;
if (t > 1.0) t = 1.0;
if (a5 != 0)  t = 1.0 - t;        // ⭐ reverse：相位取反
```

### 2.2 ⭐ 末段 15% 平滑过渡（行 58-84）

```c
if (a4 != 0) {                    // pathSmooth 开启
    // ── 首尾节点距离 ──
    float dx = first.x - last.x;
    float dy = first.y - last.y;
    float dz = first.z - last.z;
    float dist = sqrt(dx*dx + dy*dy + dz*dz);

    if (dist > 0.001) {
        if (t > 0.85) {
            // ── 最后 15%：smoothstep 回到起点 ──
            float u = (t - 0.85) / 0.15;
            float s = (3.0f - 2.0f*u) * (u * u);      // ⭐ smoothstep

            out[0] = last.x + (first.x - last.x) * s;
            out[1] = last.y + (first.y - last.y) * s;
            out[2] = last.z + (first.z - last.z) * s;
            return out;                 // ⭐ 提前返回
        }
        t = t / 0.85;                  // 前 85% 归一化到 [0,1]
    }
}
```

**⭐ 这是闭环平滑**：当首尾节点不重合（`dist > 0.001`）时，
最后 15% 的相位用 smoothstep 从终点插值回起点，形成**无缝循环**。

### 2.3 查找所在段（行 85-97）

```c
int seg = 1;
int idx = 1;
for (float* p = a2 + 7; *p < t; p += 4) {   // 从第 2 个节点的 time 开始
    ++seg;
    if (++idx >= nodeCount) {
        // ── 超出范围：返回最后一个节点 ──
        out[0] = last.x;
        out[1] = last.y;
        out[2] = last.z;
        return out;
    }
}
```

**`a2 + 7`** = 字节 28 = 第 2 个节点的 `time` 字段（`a2[7]` = float 索引 7）。
循环步长 4 float = 1 个节点。

### 2.4 ⭐ 段内插值（行 98-118）

```c
// ── 段的两端 ──
__m128 prev = *(float4*)&a2[4*seg - 4];   // 前一节点 {x,y,z,time}
__m128 next = *(float4*)&a2[4*seg];       // 后一节点 {x,y,z,time}

float tPrev = prev.time;                   // _mm_shuffle_ps(255)
float tNext = next.time;

// ── 段内归一化（防除零）──
float u = (t - tPrev) / fmaxf(tNext - tPrev, 1e-6f);
u = clamp(u, 0.0f, 1.0f);                  // NaN → 0

// ── 可选 smoothstep ──
if (pathSmooth)
    u = (3.0f - 2.0f*u) * (u * u);

// ── 线性插值 ──
out[0] = prev.x + (next.x - prev.x) * u;
out[1] = prev.y + (next.y - prev.y) * u;
out[2] = prev.z + (next.z - prev.z) * u;
```

---

## 3. 完整流程图

```
t = clamp(phase, 0, 1)
if (reverse) t = 1 - t

┌─ pathSmooth && 首尾距离 > 0.001 ?
│   ├─ t > 0.85  → smoothstep 插值回起点，【返回】
│   └─ t <= 0.85 → t /= 0.85（压缩到 [0,1]）
│
├─ 线性扫描找段：第一个 time >= t 的节点
│   └─ 超出范围 → 返回最后节点
│
└─ 段内插值：
    u = (t - tPrev) / max(tNext - tPrev, 1e-6)
    u = clamp(u, 0, 1)
    if (pathSmooth) u = smoothstep(u)
    out = lerp(prev, next, u)
```

---

## 4. 关键细节

### 4.1 两处 smoothstep

| 位置 | 条件 | 作用 |
|---|---|---|
| 行 76 | `t > 0.85`（末段闭环） | 首尾平滑衔接 |
| 行 113 | `pathSmooth`（段内） | 节点处速度连续 |

**都是同一个公式**：`(3 - 2u) * u²`

### 4.2 防除零

```c
u = (t - tPrev) / fmaxf(tNext - tPrev, 1e-6f);
```
分母最小 `1e-6`，防止相邻节点 time 相同时除零。

### 4.3 边界处理

| 情况 | 行为 |
|---|---|
| `nodeCount < 2` 或 `> 64` | **不进入**（行 41 条件不满足，函数未定义行为） |
| `t` 超出所有节点 time | 返回**最后一个节点** |
| `pathSmooth` 且首尾重合（`dist <= 0.001`） | 跳过闭环平滑，正常插值 |

### 4.4 节点数组内存布局（`a2`）

```
偏移        内容
─────────────────────────────────────
+0          节点 0 {x, y, z, time}
+16         节点 1 {x, y, z, time}
...
+16*(n-1)   节点 n-1
+1024       int nodeCount      ← *((int*)a2 + 256)
+1028       bool pathSmooth    ← *((u8*)a2 + 1028)
```

**最多 64 个节点** = `64 * 16 = 1024` 字节，正好到 `+1024`。

**与 `SpatialView+1152` 的轨迹节点数组（64 × 16 字节）一致** ✅

---

## 5. 与预设格式的对应

`.wondriftpreset` 的 `MOTION_PATH`（`STATE_FORMAT_FINAL.md` §7）：
```xml
<MOTION_PATH schema="2" coordinateSpace="offset-from-path-origin">
  <NODE x="..." y="..." z="..." time="..."/>
  ...
</MOTION_PATH>
```

**每个 `NODE` 的 4 个字段正好对应 `{x, y, z, time}`** ✅

`sub_18034C7C0`（spatialV4 迁移器）行 117 检查 `schema` 必须 1 或 2，
行 141-198 读 `NODE` 数组。

---

## 6. Linux 实现状态

**❌ 未实现**（历史记录：早期 C++ 实现的 case 5 是简化版，该实现已从仓库剔除）：

```cpp
case params::MotionType::CustomPath:
{
    // TODO: 接完整的节点插值
    const float u = static_cast<float> (rev ? (1.0 - phase) : phase);
    p.x = s.startX + (s.endX - s.startX) * u;   // ← 错的：应该是节点数组插值
    ...
}
```

**需要实现**：
1. `PathNode` 结构（16 字节）
2. 末段 15% 闭环 smoothstep
3. 段查找（线性扫描）
4. 段内插值（可选 smoothstep）
5. `reverse` 相位取反
6. 边界处理（超出范围返回最后节点）
