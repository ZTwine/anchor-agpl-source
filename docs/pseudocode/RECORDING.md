# ⭐⭐ 轨迹录制功能（`sub_18034E420`，573 行）

**这是之前完全没发现的功能。** 从 `sub_1801ABC20`（宿主 process）调用。

**字符串**：`"Audio clock did not advance; run the audio engine before recording"` / `"Not recording"` / `"stopRecording"`

---

## 1. 数据结构

### 1.1 录制缓冲区（`a1+58128` 起）

```c
// std::vector<RecordSample>，每元素 24 字节
struct RecordSample {      // 24 字节
    float x, y, z;         // +0   声源位置
    double time;           // +16  时间戳（秒）
};

a1+58128  : float*  data 起始
a1+58136  : float*  data 结束（写指针）
a1+58144  : float*  capacity 结束
```

**容量上限**：`(end - begin)/24 < 0x1000` → **最多 4096 个采样点**（行 159）

### 1.2 相关偏移

| 偏移 | 类型 | 含义 |
|---|---|---|
| `+52392` | CRITICAL_SECTION | 录制状态锁 |
| `+52440` | int | 重入计数 |
| `+52864` | int | 原子计数器 |
| `+54952` | CRITICAL_SECTION | 缓冲区锁 |
| `+58128` | ptr | 缓冲区起始 |
| `+58136` | ptr | 写指针 |
| `+58144` | ptr | capacity 结束 |
| `+58168` | double | 录制起始时间 |
| `+58176` | double | 累计时间（`sub_1801ABC20` 行 751-753 写） |
| `+58184` | double | 采样率 |
| `+58192` | double | 当前音频时钟 |
| `+58200` | int64 | 原子：最后时间戳 |
| **`+58208`** | u8 | ⭐ **录制中标志** |
| `+58209` | u8 | 超时标志（≥120 秒） |
| `+58212/58216/58220` | float×3 | 当前声源位置 XYZ |

---

## 2. 完整流程

### 2.1 入口（行 115-127）

```c
EnterCriticalSection(a1 + 52392);          // 状态锁
v5 = *(int*)(a1 + 52440);
*(int*)(a1 + 52440) = v5 + 1;              // 重入计数++
if (v5 == 0)
    _InterlockedIncrement((int*)(a1 + 52864));
```

### 2.2 录制采样（行 129-193）

```c
if (*(u8*)(a1 + 58208) != 0) {             // ⭐ 录制中
    EnterCriticalSection(a1 + 54952);      // 缓冲区锁

    // ── 时间差（行 137-147）──
    double dt = *(double*)(a1 + 58192)     // 当前音频时钟
              - *(double*)(a1 + 58168);    // 录制起始时间
    double t = clamp(dt, 0.0, 120.0);      // ⭐ 上限 120 秒
    if (t >= 120.0)
        *(u8*)(a1 + 58209) = 1;            // 标记超时

    // ── 读当前位置（行 151-153）──
    float x = *(float*)(a1 + 58212);
    float y = *(float*)(a1 + 58216);
    float z = *(float*)(a1 + 58220);

    // ── 只在时间前进时写入（行 154）──
    if (t > *(double*)(*(u64*)(a1 + 58136) - 8) + 1e-5) {
        // 容量检查（行 159）：< 4096 个才追加
        if ((u64)((end - begin) / 24) < 0x1000) {
            if (end == capacity_end)
                push_back(begin, end, {x,y,z,t});   // 扩容
            else {
                *(float4*)end = {x, y, z};          // 直接写
                *(double*)(end + 16) = t;
                *(u64*)(a1 + 58136) += 24;          // 写指针 +24
            }
        } else {
            // ── 满容量：覆盖最后一个（行 174-184）──
            *(float4*)(end - 24) = {x, y, z};
            *(double*)(end - 24 + 16) = t;
        }
    }

    _InterlockedExchange64((int64*)(a1 + 58200), *(int64*)&t);
    LeaveCriticalSection(a1 + 54952);
}
```

**⭐ 关键**：
- 时间上限 **120 秒**
- 容量 **4096 个采样**
- 满容量后**覆盖最后一个**（不是停止）
- 时间必须**严格前进**（`t > last + 1e-5`）

### 2.2.1 ⭐⭐ 位置更新的采样策略（`sub_18034D790` 行 89-183）

**`sub_18034D790` 是「位置写入 + 录制采样」的统一入口**（`posX/posY/posZ` 也走它）。

```c
void sub_18034D790(__int64 a1, float* pos)
{
    // ── ① 清除位置漂移标志（行 89）──
    *(u8*)(a1 + 3269) = 0;

    EnterCriticalSection(a1 + 52392);      // 状态锁

    // ── ② clamp3(-50, 50)（行 97-104）──
    float* c = sub_1801A8B30(v70, pos);
    pos[0..2] = c[0..2];

    // ── ③ 标记需要更新（行 105-106）──
    *(u8*)(a1 + 54363) = 1;      // ⭐ legacyIntensity 相关
    *(u8*)(a1 + 54364) = 1;      // ⭐ spatialV4 相关

    // ── ④ 录制中：更新参数 + 采样（行 107-183）──
    if (*(u8*)(a1 + 58208) != 0) {
        // ④a 写回球坐标参数（行 111）
        sub_18034F040(a1, pos);              // → azimuth/elevation/sourceDistance

        // ④b 原子更新录制位置（行 112-117）
        _InterlockedExchange((int*)(a1 + 58212), pos[0]);   // X
        _InterlockedExchange((int*)(a1 + 58216), pos[1]);   // Y
        _InterlockedExchange((int*)(a1 + 58220), pos[2]);   // Z

        EnterCriticalSection(a1 + 54952);    // 缓冲区锁
        double t = fmax(*(double*)(a1+58192) - *(double*)(a1+58168), 0.0);

        // ④c 停止条件（行 122-127）
        if (t >= 120.0                                    // ⭐ 超时
            || (end - begin)/24 >= 0x1000) {              // ⭐ 满 4096
            *(u8*)(a1 + 58209) = 1;                       // 标记停止
        }
        else {
            if (begin != end) {
                double lastT = *(double*)(end - 8);       // 上一个采样时间

                // ④d ⭐⭐ 采样决策（行 134-162）
                if (t - lastT >= 0.01) {                  // ⭐ 时间间隔 >= 10 ms
                    goto APPEND;                          // 直接追加
                }
                if (t > lastT + 1e-5) {                   // 时间前进但 < 10 ms
                    // ── 检查位置变化（行 138-146）──
                    float dx = pos[0] - last[0];
                    float dy = pos[1] - last[1];
                    float dz = pos[2] - last[2];
                    float d = sqrtf(dx*dx + dy*dy + dz*dz);

                    if (d > 0.15000001f) {                // ⭐ 移动 > 0.15 才采样
                        goto APPEND;
                    }
                    // ── 否则：平滑更新最后一个采样（行 151-162）──
                    if (begin != end) {
                        // ⭐ 指数平滑：new = last + (cur - last) * 0.38
                        last[0] += (pos[0] - last[0]) * 0.38f;
                        last[1] += (pos[1] - last[1]) * 0.38f;
                        last[2] += (pos[2] - last[2]) * 0.38f;
                    }
                }
            }

          APPEND:
            // ④e 追加采样（行 163-182）
            if (end == capacity_end)
                push_back(...);                           // 扩容
            else {
                *(float4*)end = {pos[0], pos[1], pos[2]};
                *(double*)(end + 16) = t;
                *(u64*)(a1 + 58136) += 24;
            }
        }
        LeaveCriticalSection(a1 + 54952);
    }
    LeaveCriticalSection(a1 + 52392);
}
```

### 2.2.2 ⭐⭐ 采样策略的三条规则

| 规则 | 条件 | 行为 |
|---|---|---|
| **时间驱动** | `t - lastT >= 0.01`（≥10 ms） | 直接追加新采样 |
| **位置驱动** | 移动距离 `> 0.15` | 直接追加新采样 |
| **平滑** | 时间前进但 < 10 ms **且** 移动 ≤ 0.15 | **不追加**，用 `0.38` 系数指数平滑最后一个采样 |

**⭐ 平滑公式**：
```c
last.xyz += (cur.xyz - last.xyz) * 0.38f
```

**⇒ 录制时对静止/微动状态做指数平滑，避免抖动**

### 2.2.3 相关标志

| 偏移 | 含义 |
|---|---|
| `a1+3269` | 位置漂移标志（写位置时清 0） |
| `a1+54363` | legacyIntensity 相关（写位置时置 1） |
| `a1+54364` | spatialV4 相关（写位置时置 1） |
| `a1+58208` | 录制中标志 |
| `a1+58209` | 停止标志（超时/满容量） |
| `a1+58212/58216/58220` | 当前录制位置 XYZ（原子） |

---

### 2.3 关键帧抽取（行 199-470）

```c
n = (Block[1] - Block[0]) / 24;            // 采样数
if (n >= 3) {
    // ── 找"移动起点"：与第一个点距离 > 0.02 的第一个点 ──
    float first[3] = {Block[0].x, Block[0].y, Block[0].z};
    int moved = 0;      // 是否已开始移动
    int firstMove = 0;  // 第一个移动点索引
    int lastMove = 0;   // 最后一个移动点索引

    for (i = 1; i < n - 3; i += 3) {       // ⭐ 步长 3（每次看 3 个点）
        // 检查 i, i+1, i+2 三个点
        for (k = 0; k < 3; ++k) {
            float d = dist(Block[i+k].xyz, first);
            if (d > 0.02) {                // ⭐ 移动阈值 0.02
                if (moved == 0) moved = 1;
                lastMove = i + k;
                if (firstMove == 0) firstMove = i + k;
            }
        }
    }
    // ... 后续处理（见 §2.4）
}
```

**⭐ 移动判定阈值**：`distance > 0.02`

### 2.4 停止录制并写回参数（行 480-510）

```c
// ── 写回参数（sub_1801AD550 = setParamValue）──
sub_1801AD550(a1, "duration",      v91,  0);
sub_1801AD550(a1, "pathMode",      1.0,  "stopRecording");
sub_1801AD550(a1, "motion",        0.0,  "stopRecording");
sub_1801AD550(a1, "heading",       0.0,  0);
sub_1801AD550(a1, "azimuth",       *(float*)v93, 0);
sub_1801AD550(a1, "elevation",     v94[1], 0);
sub_1801AD550(a1, "sourceDistance", v95,  0);
sub_1801AD550(a1, "motionEnabled", 0.0,  "stopRecording");
sub_1801AD550(a1, "motionPaused",  0.0,  "stopRecording");
```

**⭐ 停止录制时**：
- `pathMode = 1`（Custom Path）
- `motion = 0`（Static）
- `motionEnabled = 0`
- `motionPaused = 0`
- `azimuth/elevation/sourceDistance` = 录制的**最后一个位置**的球坐标

**⇒ 录制结果转成自定义路径（`MOTION_PATH`）**

### 2.5 错误处理（行 535/557）

```c
if (音频时钟未前进)
    error = "Audio clock did not advance; run the audio engine before recording";
if (!录制中)
    error = "Not recording";
```

---

## 3. 与预设格式的关联

**`STATE_FORMAT_FINAL.md` 的 `MOTION_PATH`**：
```xml
<MOTION_PATH schema="2" coordinateSpace="offset-from-path-origin">
  <NODE x="..." y="..." z="..." time="..."/>
  ...
</MOTION_PATH>
```

**⇒ 录制生成的节点数组正是这个格式**（`{x, y, z, time}` 16 字节... 但这里是 24 字节）

**⚠️ 差异**：录制缓冲是 **24 字节**（float xyz + double time），
`MOTION_PATH` 节点是 **16 字节**（float xyzt）。
**⇒ 录制后需要转换**（`sub_18034BEB0` / 后续处理）

---

## 4. 相关函数

| 函数 | 大小 | 作用 |
|---|---|---|
| `sub_18034E420` | 3099 B | ⭐ 录制主逻辑 |
| `sub_18034BEB0` | ? | 缓冲区后处理（行 188-191 调用） |
| `sub_1801AD550` | 638 B | 设置参数值（带来源标签） |
| `sub_18034B790` | 1818 B | `PRESET_REFERENCE` 处理 |
| `sub_18034B090` | 1782 B | `position.front` 处理 |

---

## 5. 状态机

```
        startRecording
             │
             ▼
    ┌─────────────────┐
    │ a1+58208 = 1    │  ← 录制中
    │ 每次 process     │     采样 {x,y,z,t}
    │ t = clock - t0  │     t clamp [0, 120]
    └────────┬────────┘
             │
             │ stopRecording（或 t >= 120）
             ▼
    ┌─────────────────┐
    │ 关键帧抽取       │  ← 阈值 0.02
    │ 转 MOTION_PATH   │
    │ 写回参数         │
    └─────────────────┘
```

---

## 6. 重实现要点

1. **缓冲区**：24 字节/样本，上限 4096
2. **时间**：clamp 到 [0, 120] 秒
3. **写入条件**：`t > last + 1e-5`（严格前进）
4. **满容量**：覆盖最后一个（不停止）
5. **移动阈值**：`distance > 0.02`
6. **停止时**：`pathMode=1, motion=0, motionEnabled=0, motionPaused=0`
7. **错误**：音频时钟未前进 / 未在录制
