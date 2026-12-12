> ⚠️ **本文档已被取代，仅作推导过程存档。**
>
> 请看现行版本：
> | 旧版 | 现行版 |
> |---|---|
> | `STATE_FORMAT_FINAL.md` | **`STATE_FORMAT_FINAL.md`** |
> | `STATE_FORMAT_FINAL.md` | **`STATE_FORMAT_FINAL.md`** |
> | `STEREO_PATH_FULL.md` | **`STEREO_PATH_FULL.md`** |
> | `SNAPSHOT_BYTE_MAP.md` | **`SNAPSHOT_BYTE_MAP.md`** |
>
> 现行版经过指令级验证，修正了本文档的多处错误。

---

# 状态保存格式（`getStateInformation` / `setStateInformation`）

**函数**：`sub_1801A9800`（`getStateInformation`，302 行）、`sub_18005D410`（`copyXmlToBinary`，52 行）
**结论**：JUCE 标准 `ValueTree → XML → 二进制` 流程，magic `0x21324356`。

---

## 1. 二进制布局（`sub_18005D410` 汇编级确认）

```
偏移  大小  内容
────────────────────────────────────────────────
 0     4    magic = 0x21324356  (LE: 56 43 32 21)
 4     4    XML 长度 = totalSize - 9   (LE)
 8     N    XML 正文（UTF-8，单行）
 8+N   1    0x00 结束符
────────────────────────────────────────────────
totalSize = 9 + N
```

### 汇编证据（`sub_18005D410`）

| 指令 | 作用 |
|---|---|
| `mov edx, 21324356h` → `sub_1800513A0` | 写 magic（4 字节） |
| `xor edx, edx` → `sub_1800513A0` | 写 0（4 字节长度占位） |
| `call sub_180051DF0` | 写 XML 正文 |
| `call sub_180050A90(.., 0)` | 写结尾 `\0` |
| `mov ecx, [rdi+8]` / `sub ecx, 9` / `mov [rax+4], ecx` | **回填长度 = 总长 - 9** |

---

## 2. XML 头部（`sub_180051DF0`）

```c
write("<?xml version=\"1.0\" encoding=\"", 30);   // 行 39-40
write("UTF-8", 5);                                // 行 49（默认编码）
write("\"?>", 3);                                 // 行 51
write(" ");                                       // 行 67-68（分隔空格）
```

→ 完整头：`<?xml version="1.0" encoding="UTF-8"?> `（**注意末尾有空格**）

---

## 3. 状态键完整列表（`sub_1801A9800`）

### 3.1 顶层键（按写入顺序）

| # | 键名 | 类型 | 值来源 | 行号 |
|---|---|---|---|---|
| 1 | `dspVersion` | int | `sub_1801A3E30(a1+352, ...)` 的结果 | 26 |
| 2 | `crossaxisMotionScale` | float | `Block`（行 22 `sub_1800324D0(Block, 10)` 初始化） | 39 |
| 3 | `crossaxisClipOffsetX` | float | 同上 | 46 |
| 4 | `crossaxisClipOffsetY` | float | 同上 | 53 |
| 5 | `crossaxisClipOffsetZ` | float | 同上 | 60 |
| 6 | `motionEditX` | float | 同上 | 67 |
| 7 | `motionEditY` | float | 同上 | 74 |
| 8 | `motionEditZ` | float | 同上 | 81 |
| 9 | `motionPhase` | double | 同上 | 88 |
| 10 | `motionTravel` | double | 同上 | 95 |
| 11 | `motionDirectionPhase` | float | 同上 | 102 |
| 12 | `motionStartSeconds` | double | 同上 | 109 |
| 13 | `motionReferenceX` | float | 同上 | 116 |
| 14 | `motionReferenceY` | float | 同上 | 123 |
| 15 | `motionReferenceZ` | float | 同上 | 130 |
| 16 | `positionModel` | string | **固定 `"spherical-v1"`** | 143-145 |
| 17 | `spatialV5` | bool | `*(u8*)(a1 + 54365)` | 154-159 |
| 18 | `syncMigrated` | bool | （无值，仅标记） | 163 |
| 19 | `spatialV4` | bool | `*(u8*)(a1 + 54361)` | 222-227 |
| 20 | `legacyIntensity` | bool | （无值） | 231 |
| 21 | `language` | string | `"zh"` 或 `"en"`（`*(u8*)(a1+54362)` 决定） | 236-253 |

### 3.2 `sync` 子节点

```c
sub_180032530(v14, "sync");              // 创建子节点 "sync"
sub_18002FF20(v8, "id");
sub_180143A60(v9, v11, v8, v14);         // 读 sync 的 "id" 属性
if (v11[0] != 0) {                       // 有 id 才写 value
    sub_1800324F0(v13);
    sub_18002FF20(Block, "value");
    sub_180145990(v11, Block, v13, 0);   // 写 "value"
}
```

结构：
```xml
<sync id="..." value="..."/>
```

### 3.3 其他关键偏移

| 偏移 | 用途 |
|---|---|
| `a1 + 54361` | `spatialV4` 标志 |
| `a1 + 54362` | 语言标志（0=`zh`, 1=`en`） |
| `a1 + 54363` | 某个 bool（写进 `v13` 后又用于 `spatialV4` 区） |
| `a1 + 54364` | `positionModel` 相关 |
| `a1 + 54365` | `spatialV5` 标志 |
| `a1 + 352` | 根 ValueTree（`sub_1801A3E30` 的目标） |
| `a1 + 52392` | CriticalSection |
| `a1 + 52440` | 递归计数器 |
| `a1 + 52864` | 引用计数 |

---

## 4. 辅助函数（`getStateInformation` 调用）

| 地址 | 作用 |
|---|---|
| `sub_1801A3E30(a1+352, v9)` | 创建根 ValueTree |
| `sub_18034F200(a1, v9)` | **待确认** —— 行 174 |
| `sub_180357820(a1, v9)` | **待确认** —— 行 175 |
| `sub_180143270(v9, Block)` | ValueTree → XML 字符串 |
| `sub_18005D410(Block, a2)` | XML → 二进制（本文件 §1） |

> `sub_18034F200` / `sub_180357820` 很可能负责写入 **APVTS 参数树** 和 **UI 状态**。
> 待子代理 `state-format` 确认。

---

## 5. 与预设文件的关系

`.wondriftpreset` 文件（`sub_1803F4D60`）里的 `state` 字段就是这个二进制块的
**自定义 Base64 编码**（见 `agent.md` §5.2）：

```
.wondriftpreset
  └─ JSON { schema, version, product, name, state }
                                            └─ Base64([magic][len][XML][\0])
```

**Base64 字母表**（`0x18042DF70`）：
```
.ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+
```

---

## 6. ⭐ `setStateInformation`（`0x1801AD7D0`，2489 行）

**比保存端复杂得多** —— 因为它要处理**多个历史版本的迁移**。

### 6.1 全部读取的键（按出现顺序）

#### 现代格式（`spatialV5`）
| 键 | 行号 | 说明 |
|---|---|---|
| `WONDRIFT` | 296 | 根节点名 |
| `distance` / `scene` / `output` / `speed` / `environment` / `outputBoost` | 315-320 | 旧场景参数 |
| `posX` / `posY` / `posZ` | 520-599 | 位置 |
| `azimuth` / `elevation` / `sourceDistance` | 673-675 | 球坐标 |
| `positionModel` = `"spherical-v1"` | 716-718 | 位置模型标记 |
| `dspVersion` | 727 | DSP 版本 |
| `autoGain` | 733 | |
| `PARAM` 节点（`id` + `value`） | 778-813 | ⭐ **参数树** |
| `spatialV5` | 842 | 版本标记 |
| `orbitCenter` | 847 | |
| `recipe` | 920 | |
| `spatialExtension` | 991 | |
| `innovationFamily` / `motion` | 1063-1064 | |
| `pathMode` | 1101 | |
| `controlSource` | 1123 | |

#### 运动状态
| 键 | 行号 |
|---|---|
| `crossaxisClipOffsetX/Y/Z` | 1310-1314 |
| `crossaxisMotionScale` | 1318 |
| `dspVersion` | 1351 |
| `motionEditX/Y/Z` | 1373-1443 |
| `motionPhase` | 1477 |
| `motionTravel` | 1484 |
| `motionDirectionPhase` | 1532 |
| `motionStartSeconds` | 1569 |
| `motionReferenceX/Y/Z` | 1697-1758 |
| `motionEnabled` / `motionModel` | 1790-1791 |
| `orbitCenter` / `centerX/Y/Z` | 1799-1803 |
| `motionPlayback` | 1806 |

#### 位置控制（`controlSource` 相关）
| 键 | 行号 | 说明 |
|---|---|---|
| `controlSource` | 1593 | |
| `azimuth` → `manualAzimuth` | 1595-1596 | ⭐ 旧键名映射 |
| `elevation` → `manualElevation` | 1597-1598 | ⭐ |
| `sourceDistance` → `manualDistance` | 1599-1600 | ⭐ |

#### 旧版本（`spatialV4` 及更早）
| 键 | 行号 |
|---|---|
| `sync`（`id` + `value`） | 2089-2115 |
| `syncMigrated` | 2132 |
| `spatialV5` | 2237 |
| `spatialV4` | 2258 |
| `dspVersion` | 2276 |
| `legacyIntensity` | 2287 |
| `language`（`zh`/`en`） | 2343-2351 |
| `motionEnabled` | 2368-2378 |

### 6.2 ⭐ `PARAM` 参数树（关键结构）

```xml
<PARAM id="wet" value="1.0"/>
<PARAM id="output" value="0.0"/>
...
```

出现 4 次（行 778/877/948/1020/1863），每次处理不同的参数组：
- 行 778 → 基础参数
- 行 877 → orbit 参数
- 行 948 → recipe 参数
- 行 1020 → spatialExtension 参数
- 行 1863 → motion 参数

**这是参数持久化的主要机制** —— 按 `id` 匹配，不依赖索引。

### 6.3 迁移链

```
旧版（无 spatialV4/spatialV5 标记）
   ↓ 读 sync / legacyIntensity / scene / recipe / environment
   ↓ 迁移到新结构
spatialV4
   ↓ 读 PARAM 树 + controlSource
   ↓ 迁移 manualAzimuth/Elevation/Distance
spatialV5（当前）
```

**迁移标志**：
- `syncMigrated`（行 2132）—— sync 结构已迁移
- `positionModel = "spherical-v1"`（行 716）—— 位置模型版本

### 6.4 `dspVersion` 的作用

出现 3 次（行 727 / 1351 / 2276），每次都在不同分支 —— 
**用于决定走哪条迁移路径**。具体数值待确认。

---

## 7. 对 Linux 重实现的启示

### 7.1 必须支持的键

| 优先级 | 键 | 原因 |
|---|---|---|
| **P0** | `PARAM` 树（`id`+`value`） | 参数持久化主机制 |
| **P0** | `spatialV5` / `spatialV4` | 版本判定 |
| **P0** | `dspVersion` | 迁移路径判定 |
| **P1** | `motionPhase` / `motionTravel` / `motionDirectionPhase` / `motionStartSeconds` | 运动连续性 |
| **P1** | `crossaxisMotionScale` / `crossaxisClipOffsetX/Y/Z` | 编辑器状态 |
| **P2** | `language` | UI 语言 |
| **P2** | `motionReferenceX/Y/Z` | 参考点 |

### 7.2 保存端 vs 读取端的不对称

**保存端只写 21 个键，读取端读 60+ 个键。**

这说明：
- 读取端要兼容**历史版本**
- 保存端只写**当前版本**
- 未读到的键走默认值

### 7.3 二进制格式是稳定的

`[magic 0x21324356][len][XML][\0]` —— 从 JUCE 9.0.4 的 `copyXmlToBinary` 来，
**所有版本都一样**。所以 Linux 版可以直接读写任何版本的 `.wondriftpreset`。

---

## 8. ⭐ 两个辅助写入函数（保存端行 174/175）

### 8.1 `sub_18034F200`（593 行）—— 写 `MOTION_PATH`

**字符串**：
```
MOTION_PATH, motionEditX/Y/Z, motionReferenceX/Y/Z,
azimuth, elevation, sourceDistance, controlSource, motionPaused, pathMode,
duration, id, value, manualAzimuth, manualElevation, manualDistance
```

**作用**：把运动路径和位置控制状态写进状态树。

关键结构：
```xml
<MOTION_PATH ...>
  <PARAM id="motionEditX" value="..."/>
  <PARAM id="motionEditY" value="..."/>
  <PARAM id="motionEditZ" value="..."/>
  <PARAM id="motionReferenceX" value="..."/>
  <PARAM id="motionReferenceY" value="..."/>
  <PARAM id="motionReferenceZ" value="..."/>
  <PARAM id="controlSource" value="..."/>
  <PARAM id="motionPaused" value="..."/>
  <PARAM id="pathMode" value="..."/>
  <PARAM id="duration" value="..."/>
  <!-- 自定义路径节点 -->
</MOTION_PATH>
```

**位置控制的三组映射**（与 `setStateInformation` 的读端对应）：

| 参数名 | 旧键名 | 说明 |
|---|---|---|
| `azimuth` | `manualAzimuth` | 手动方位角 |
| `elevation` | `manualElevation` | 手动仰角 |
| `sourceDistance` | `manualDistance` | 手动距离 |

### 8.2 `sub_180357820`（167 行）—— 写 `POSITION_AB`

**字符串**：
```
POSITION_AB, SLOT, valid, azimuth, elevation, distance
```

**作用**：写 A/B 两个位置的快照（用于插值过渡）。

结构：
```xml
<POSITION_AB>
  <SLOT ... valid="1" azimuth="..." elevation="..." distance="..."/>
  <!-- 可能有两个 SLOT：A 和 B -->
</POSITION_AB>
```

> `POSITION_AB` 对应 UI 里的"位置 A / 位置 B"过渡功能
> （`agent.md` §7 提到的 `position.front` 等快捷位置）。

---

## 9. 完整状态树结构（汇总）

```xml
<WONDRIFT dspVersion="..." language="zh">
  <!-- ── 基础参数（PARAM 树）── -->
  <PARAM id="wet" value="1.0"/>
  <PARAM id="output" value="0.0"/>
  ... (45 个宿主参数)

  <!-- ── 运动状态 ── -->
  <PARAM id="motionPhase" value="..."/>
  <PARAM id="motionTravel" value="..."/>
  <PARAM id="motionDirectionPhase" value="..."/>
  <PARAM id="motionStartSeconds" value="..."/>
  <PARAM id="crossaxisMotionScale" value="..."/>
  <PARAM id="crossaxisClipOffsetX" value="..."/>
  <PARAM id="crossaxisClipOffsetY" value="..."/>
  <PARAM id="crossaxisClipOffsetZ" value="..."/>

  <!-- ── 运动路径（sub_18034F200）── -->
  <MOTION_PATH>
    <PARAM id="motionEditX" value="..."/>
    <PARAM id="motionEditY" value="..."/>
    <PARAM id="motionEditZ" value="..."/>
    <PARAM id="motionReferenceX" value="..."/>
    <PARAM id="motionReferenceY" value="..."/>
    <PARAM id="motionReferenceZ" value="..."/>
    <PARAM id="manualAzimuth" value="..."/>
    <PARAM id="manualElevation" value="..."/>
    <PARAM id="manualDistance" value="..."/>
  </MOTION_PATH>

  <!-- ── A/B 位置（sub_180357820）── -->
  <POSITION_AB>
    <SLOT valid="1" azimuth="..." elevation="..." distance="..."/>
  </POSITION_AB>

  <!-- ── 版本标记 ── -->
  <PARAM id="positionModel" value="spherical-v1"/>
  <PARAM id="spatialV5" value="1"/>
  <PARAM id="syncMigrated" value="1"/>

  <!-- ── sync 结构 ── -->
  <sync id="..." value="..."/>
</WONDRIFT>
```

---

## 10. 仍未确认

1. `dspVersion` 的实际数值
2. `PARAM` 树里是否真的包含全部 45 个宿主参数（还是只有一部分）
3. `scene` / `recipe` / `environment` / `innovationFamily` 的完整结构（旧格式）
4. `MOTION_PATH` 里自定义路径节点的具体格式（每节点几个字段）
5. `POSITION_AB` 的 `SLOT` 数量（1 个还是 2 个）
