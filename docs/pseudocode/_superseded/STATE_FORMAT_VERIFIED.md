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

# 状态格式（汇编级验证版）

**本文件是 `STATE_FORMAT_FINAL.md` 的修正版** —— 子代理用汇编逐条核对了偏移，推翻了若干伪代码层面的误读。

---

## 1. 二进制布局（已双重确认）

```
MemoryBlock {
    [0..3]   magic = 0x21324356  (LE)
    [4..7]   length = totalSize - 9  (LE)
    [8..]    XML 字节
}
```

**`-9` 的构成**：`8`（magic + length）+ `1`（XML 末尾 `\0`）。

**XML 尾部**来自 `byte_18042E1B8` = `0D 0A 00` → `\r\n\0`。

**XML 头部**（`sub_180051DF0`）：
```
<?xml version="1.0" encoding="UTF-8"?> 
```
> 注意 `"?>` 后有**一个空格**（行 68-69 写 `0x20`）。

**读取端**（`sub_18005F9E0`，34 行）：
```c
if (size <= 8) fail;
magic = readLE32();  if (magic != 0x21324356) fail;
len = readLE32();    if (len <= 0) fail;
len = min(len, size - 8);
data = MemoryBlock(ptr + 8, len);
XmlElement::fromBinary(data);
```

---

## 2. ⭐ `getStateInformation` 的 21 个键（汇编偏移）

| 键 | 类型 | 源偏移 | 汇编行 |
|---|---|---|---|
| `dspVersion` | **int** | **硬编码 `10`**（`sub_1800324D0(Block, 10)`） | — |
| `crossaxisMotionScale` | double | `a1+0xD41C` = 54300 | 44 |
| `crossaxisClipOffsetX` | double | `a1+0xD404` = 54276 | 66 |
| `crossaxisClipOffsetY` | double | `a1+0xD408` = 54280 | 88 |
| `crossaxisClipOffsetZ` | double | `a1+0xD40C` = 54284 | 110 |
| `motionEditX` | double | `a1+0xD410` = 54288 | 132 |
| `motionEditY` | double | `a1+0xD414` = 54292 | 154 |
| `motionEditZ` | double | `a1+0xD418` = 54296 | 176 |
| `motionPhase` | double | `a1+0xCBDC` = 52188 | — |
| `motionTravel` | double | `a1+0xBF0C` = 48908 | — |
| `motionDirectionPhase` | double | `a1+0xBF08` = 48904 | — |
| `motionStartSeconds` | double | `a1+0xD430` = 54320 (int64) | 264 |
| `motionReferenceX` | double | `a1+0xD440` = 54336 | 285 |
| `motionReferenceY` | double | `a1+0xD444` = 54340 | 307 |
| `motionReferenceZ` | double | `a1+0xD448` = 54344 | 329 |
| `positionModel` | string | **硬编码 `"spherical-v1"`** | — |
| `spatialV5` | bool | `a1+0xD45C` = **54364** | 370 |
| `syncMigrated` | bool | `a1+0xD45D` = **54365** | 390 |
| `spatialV4` | bool | `a1+0xD45B` = **54363** | 456 |
| `legacyIntensity` | bool | `a1+0xD459` = **54361** | 476 |
| `language` | string | `a1+0xD45A` = **54362**（≠0 → `"en"`） | 496 |

### 1.1 ⚠️ 推翻的旧假设

**之前 `STATE_FORMAT_FINAL.md` 写的是**：
- `dspVersion` ← `a1+54361`（**错**，那是 `legacyIntensity`）
- `spatialV5` ← `a1+54365`（**错**，那是 `syncMigrated`）
- `spatialV4` ← `a1+54361`（**错**）

**真相**（由 `sub_1801A8F00` resetToDefaults 交叉确认）：
```c
*(u8*)(a1 + 54363) = 1;   // spatialV4
*(u8*)(a1 + 54364) = 1;   // spatialV5
*(u8*)(a1 + 54365) = 0;   // syncMigrated
```

**五个 bool 的精确身份**：

| 偏移 | 十进制 | 身份 | 默认 |
|---|---|---|---|
| `0xD459` | 54361 | **`legacyIntensity`** | 0 |
| `0xD45A` | 54362 | **`language`** | 0（=zh） |
| `0xD45B` | 54363 | **`spatialV4`** | 1 |
| `0xD45C` | 54364 | **`spatialV5`** | 1 |
| `0xD45D` | 54365 | **`syncMigrated`** | 0 |

---

## 3. ⭐ `dspVersion` = int 10（硬编码）

**证据**：
```c
// getStateInformation 行 22
sub_1800324D0(Block, 10);        // int variant，值 = 10
// 行 26-28
sub_18002FF20(v8, "dspVersion");
sub_180145990(v9, v8, Block, 0); // setProperty("dspVersion", 10)
```

**与读取端的门控完全吻合**：
```c
// setStateInformation 0x1801AE384
cmp eax, 0Ah        // 与 10 比较
jl  legacy_branch   // < 10 → legacy
                    // >= 10 → modern
```

**结论**：`dspVersion` 是**版本门控**，当前值 **10**。
- `< 10` → legacy 分支（`autoGain` 默认 0.0）
- `>= 10` → modern 分支（`autoGain` 默认 1.0）

---

## 4. 变体构造器（vtable 确认）

| 函数 | 类型 | 证据 |
|---|---|---|
| `sub_1800324D0` | **int** | `*((_DWORD*)a1+2) = a2`，vtable `unk_18042EAA0` |
| `sub_1800324F0` | **double** | `*(double*)(a1+8) = a2`，vtable `unk_18042EC20` |
| `sub_180032530` | **string** | `sub_18002DC60`（String 构造），vtable `unk_18042ED20` |
| `sub_180032590` | **bool** | `*((_BYTE*)a1+8) = a2`，vtable `unk_18042EBA0` |

---

## 5. ⭐ `setStateInformation` 缺键默认值（关键）

| 键 | 缺键默认 | 钳位范围 | 地址 |
|---|---|---|---|
| `crossaxisClipOffsetX/Y/Z` | **0.0** | [-50, 50] | `0x1801AEE24/40/5C` |
| `crossaxisMotionScale` | **1.0** | **[0.1, 3.0]** | `0x1801AEE78` |
| `dspVersion` | **int 0** | — | `0x1801AEF55` |
| `motionEditX/Y/Z` | **0.0** | **[-150, 150]** | `0x1801AEFC6 / 0x1801AF093 / 0x1801AF14A` |
| `motionPhase` | **0.0** | — | `0x1801AF201` |
| `motionTravel` | **2.0** | [0, ?] | `0x1801AF237` |
| `motionDirectionPhase` | **1.0** | **[-1, 1]** | `0x1801AF306` |
| `motionStartSeconds` | **0.0** | — | `0x1801AF3CE` |
| `motionReferenceX/Y/Z` | **50.0** | [-50, 50] | `0x1801AF7FE / 8D0 / 98F` |
| `spatialV5` | **false** | — | `0x1801B0254` |
| `syncMigrated` | **false** | — | `0x1801B0105` |
| `spatialV4` | **false** | — | `0x1801B02D8` |
| `legacyIntensity` | **false**（读失败强制 **true**） | — | `0x1801B0380` |
| `language` | **`"zh"`** | — | `0x1801B043D` |
| `sync` → `value` | **double 0.0** | — | `0x1801B00A2` |

> **注意**：`motionTravel` 默认 **2.0**，`motionDirectionPhase` 默认 **1.0**，
> `motionReference*` 默认 **50.0** —— 这些不是 0，重实现时必须一致。

---

## 6. 迁移机制

### 6.1 `spatialV5` 存在性判定

```c
// 0x1801AE5A2-0x1801AE5D2
if (! tree.hasProperty("spatialV5")) {
    // 创建 orbitCenter = 1.0 的 PARAM 节点（兼容垫片）
    sub_1801A86D0(&list, "orbitCenter", 1.0);
}
```

### 6.2 `positionModel` 是**单向硬编码常量**

- **写**：无条件写 `"spherical-v1"`
- **读**：也是无条件写 `"spherical-v1"`（**不是读旧值**）

→ **它不是迁移开关**，真正的开关是 `spatialV5` 的存在性。

### 6.3 `sub_18034C7C0`（567 行）= 旧格式迁移器

读 `MOTION_PATH` 子树：
- `schema`（int，需 1 或 2）
- `NODE` 数组（`x`/`y`/`z`/`time`）
- `manualAzimuth`/`manualElevation`/`manualDistance`
- `originX/Y/Z` → 写 `a1+57064/57068/57072`
- `gainReference`（clamp [0, 86.61]）
- `fixedOrigin` → `a1+57080`

---

## 7. `MOTION_PATH` 结构（`sub_18034F200`，593 行）

```xml
<MOTION_PATH schema="2" coordinateSpace="offset-from-path-origin" fixedOrigin="0|1">
  <originX>...</originX>
  <originY>...</originY>
  <originZ>...</originZ>
  <gainReference>...</gainReference>
  <NODE x="..." y="..." z="..." time="..."/>
  ... (多个)
  <PARAM id="azimuth" value="..."/>
  <PARAM id="elevation" value="..."/>
  <PARAM id="sourceDistance" value="..."/>
  <PARAM id="controlSource" value="..."/>
  <PARAM id="motionPaused" value="..."/>
  <PARAM id="pathMode" value="..."/>
  <PARAM id="duration" value="..."/>
  <PARAM id="manualAzimuth" value="..."/>
  <PARAM id="manualElevation" value="..."/>
  <PARAM id="manualDistance" value="..."/>
</MOTION_PATH>
```

**数据源**：`a1+57064/57068/57072`（origin xyz）、`a1+57076`（gainReference）、
`a1+57080`（fixedOrigin）、`a1+58208`（path-present flag）、`a1+58192/58168`（duration）。

**行为**：先删除已有的 `MOTION_PATH`（保证唯一），再重建。

---

## 8. `POSITION_AB` 结构（`sub_180357820`，167 行）

```xml
<POSITION_AB>
  <SLOT valid="0|1" azimuth="..." elevation="..." distance="..."/>
  <SLOT valid="0|1" azimuth="..." elevation="..." distance="..."/>
</POSITION_AB>
```

**循环 2 次**（`v6 < 2`），数据源 `a1+4564 + v6*12`（每 slot 12 字节 = 3 × float）。
`valid` 来自 `a1+4588 + v6`。

---

## 9. `PARAM` 树的两组静态表

| 表 | 数量 | 内容 |
|---|---|---|
| `off_180448080` | **24** | `posX,posY,posZ,motion,duration,motionLoop,sync,division,radius,motionHeight,heading,reverse,closest,startX,startY,startZ,endX,endY,endZ,sourceMode,extent,environmentSize,autoGain,outputBoost` |
| `off_1804481C0` | **22** | `recipe,sourceCategory,protection,recipeCharacter,trailTime,onsetTrigger,pathMode,pathSmooth,orbitCenter,orbitStart,orbitTilt,spatialExtension,effectStrength,colossusScale,monoMonitor,...` |

**motion 组**（`motionEnabled/motionModel/orbitCenter/centerX/Y/Z/motionPlayback`）
走另一条路（`sub_1801A86D0` 列表，行 `0x1801AFA4B–0x1801AFB45`）。

**循环逻辑**：
```c
for (每个名字) {
    if (auto* p = findHostParameter(name)) {      // sub_1801A4C40
        double v = p->getValue();                  // sub_18005D080
        if (auto child = tree.getChildWithProperty("id", name))
            child.setProperty("value", v);
        else {
            auto node = createPARAM();
            node.setProperty("id", name);
            node.setProperty("value", v);
        }
    }
}
```

---

## 10. JUCE API 对照（函数地址映射）

| 地址 | JUCE API |
|---|---|
| `sub_180145990(tree, key, variant, 0)` | `ValueTree::setProperty` |
| `sub_180143A60(tree, &out, key, value)` | `ValueTree::getChildWithProperty` |
| `sub_180143E70(tree, &out, key, def)` | `ValueTree::getPropertyWithDefault` |
| `sub_1801440B0(tree, key)` | `ValueTree::hasProperty` |
| `sub_180143790(tree, &out, name)` | `ValueTree::getChildWithName` |
| `sub_180144F10(tree, &child)` | `ValueTree::removeChild` |
| `sub_180142E10(parent, child)` | `ValueTree::addChild` |
| `sub_180141C50(&out, name)` | `ValueTree::createNew` |
| `sub_180143270(tree, &xml)` | `ValueTree → XmlElement`（递归） |
| `sub_18005D410(xml, block)` | `copyXmlToBinary` |
| `sub_18005F9E0(block, &xml)` | `getXmlFromBinary` |

---

## 11. XML 转义（`sub_180039B70`）

| 字符 | 转义 |
|---|---|
| `"` | `&quot;` |
| `&` | `&amp;` |
| `<` | `&lt;` |
| `>` | `&gt;` |
| `\n` | `&#10;` |
| `\r` | `&#13;` |

---

## 12. 仍未确认

1. **XML 根元素名** —— `getStateInformation` 的根 ValueTree 名是空串（`Str1`），
   但 `setStateInformation` 要求存在 `WONDRIFT` 节点。**矛盾**，需实际跑一次 dump 确认。
2. `syncMigrated` 的 double 比较阈值 `xmm15` 的具体值。
3. `spatialV4 → spatialV5` 是否还有别的触发条件（只定位到 `hasProperty("spatialV5")` 一处）。
