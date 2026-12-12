# 状态格式（最终版，双轮汇编交叉验证）

本文件**取代** `STATE_FORMAT_FINAL.md` 和 `STATE_FORMAT_FINAL.md`。
三轮验证：`getStateInformation` 伪代码 → 汇编偏移 → 构造函数/resetToDefaults 交叉确认。

---

## 1. 二进制布局（最终确认）

```
MemoryBlock {
    [0..3]   magic  = 0x21324356  (LE, 逐字节拼装)
    [4..7]   length = totalSize - 9  (LE)
    [8..]    XML 字节
}
```

**`-9` 的来源** = `8`（magic + length）+ `1`（结尾 `\0`）。

**XML 头**：`<?xml version="1.0" encoding="UTF-8"?> ` —— **`"?>` 后是一个空格**（不是换行）。
原因：`sub_18004DA20` 行 27 把 `newLineChars` 清成 NULL → `sub_180051DF0` 行 68-69 写 `' '`。

**读取端** `sub_18005F9E0`：
```c
if (size <= 8) fail;
magic = readLE32();  if (magic != 0x21324356) fail;
len   = readLE32();  if (len <= 0) fail;
len   = min(len, size - 8);
XmlElement::fromBinary(MemoryBlock(ptr + 8, len));
```

---

## 2. ⭐⭐ XML 根元素 = `<WONDRIFT>`

**证据链**：
1. `sub_1801A6DE0`（构造函数）行 `0x1801A6FC4`：`sub_18002FF20(&var, "WONDRIFT")`
2. → `sub_1801A2310`（APVTS 构造）行 102：`sub_180141C50(&v22, a4)` = `ValueTree::createNew("WONDRIFT")`
3. → 行 105：`sub_1801421D0(a1+56, v14)` 设为根
4. `sub_1801A2310` 行 30-36 确认 APVTS 常量：**`"PARAM"` / `"value"` / `"id"`**

**所以完整 XML 结构**：
```xml
<WONDRIFT ...>
  <PARAM id="wet" value="..."/>
  <PARAM id="output" value="..."/>
  ...
  <MOTION_PATH schema="2" ...>...</MOTION_PATH>
  <POSITION_AB>...</POSITION_AB>
</WONDRIFT>
```

> **这解决了之前的矛盾**：保存端根 ValueTree 名是 `WONDRIFT`（不是空串），
> 读取端的 `WONDRIFT` 校验成立。

---

## 3. ⭐⭐⭐ XML 属性名带 `base64:` 前缀

**`sub_180037DB0`（ValueTree → XmlElement，142 行）**

```c
for (每个属性 (name, variant)) {
    // ① 尝试取 Variant 的 binary data（vtable+72）
    auto* binary = variant.getBinaryData();

    if (binary != nullptr) {
        // ── 二进制属性：值 = Base64(binary)，属性名加 "base64:" 前缀 ──
        String encoded = base64Encode(binary);        // sub_18004E990
        String newName = "base64:" + name;            // sub_18002DC60 + sub_180034E60
        orderedSet.insert(newName);                   // sub_18003F6C0
        result.set(newName, encoded);                 // sub_18004CC20
    } else {
        // ── 普通属性：原样字符串 ──
        String text = variant.toString();             // vtable+40
        orderedSet.insert(name);
        result.set(name, text);
    }
}
```

**关键点**：

| 项 | 内容 |
|---|---|
| **`base64:` 是属性名（key）的前缀** | 不是值的前缀 |
| **属性值** | Base64 编码后的字符串 |
| **Base64 字母表** | `.ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+`（`0x18042DF70`） |
| **padding** | **无**（不是标准 Base64 的 `=`） |

**举例**（假设属性 `dspVersion` 是 int 10）：
```xml
<WONDRIFT base64:dspVersion="Cg">
```
> `10` 的 binary 是 `0x0A 0x00 0x00 0x00`（4 字节 LE），
> Base64 编码后是 `CgAAAA` 之类 —— 具体取决于 Variant 的 binary 布局。

### 3.1 ✅ 已确认：只有 binary 类型才走 base64

**对应 JUCE 源码**（`juce_NamedValueSet.cpp:241-262`）：

```cpp
void NamedValueSet::copyToXmlAttributes (XmlElement& xml) const
{
    for (auto& i : values) {
        if (auto* mb = i.value.getBinaryData())          // ← var 是 MemoryBlock
            xml.setAttribute ("base64:" + i.name, mb->toBase64Encoding());
        else
            xml.setAttribute (i.name, i.value.toString());   // ← 明文
    }
}

void NamedValueSet::setFromXmlAttributes (const XmlElement& xml)
{
    for (const auto& [name, value] : xml.getAttributeIterator()) {
        if (name.toString().startsWith ("base64:")) {
            MemoryBlock mb;
            if (mb.fromBase64Encoding (value)) {
                values.add ({ name.toString().substring (7), var (mb) });  // 剥前缀
                continue;
            }
        }
        values.add ({ name, var (value) });    // 明文
    }
}
```

**原版汇编对应**（`sub_180037DB0` 第 15-18 行）：
```
mov  rax, [rbx+8]        ; var 的 vtable
mov  rdx, [rax+48h]      ; vtable+0x48 = getBinaryData()
lea  rcx, [rbx+10h]
call rdx
test rax, rax
jz   loc_180037EF0       ; 无 binary → else 分支（明文）
```

**⇒ `vtable+0x48` = `var::getBinaryData()`，与 JUCE 完全一致。**

### 3.2 结论：ANCHOR 的状态属性**是明文**

因为原版所有 `setProperty` 存的都是：
- int（`sub_1800324D0`）
- double（`sub_1800324F0`）
- string（`sub_180032530`）
- bool（`sub_180032590`）

**没有一个是 MemoryBlock**，所以**全部走 else 分支 → 明文**。

### 3.3 实测验证

我编译的插件 dump 出来：
```xml
<WONDRIFT dspVersion="10" motionPhase="0.0" motionTravel="0.0"
          crossaxisMotionScale="1.0" positionModel="spherical-v1"
          spatialV5="1" spatialV4="1" syncMigrated="1"
          legacyIntensity="0" language="zh">
  <PARAM id="autoGain" value="1.0"/>
  <PARAM id="azimuth" value="0.0"/>
  ...
</WONDRIFT>
```

**`base64:` 前缀未出现** —— 与预期一致，与原版一致。

> **结论修正**：之前把"属性值是 base64"当成风险点是**过度解读**。
> `base64:` 只对 `var(MemoryBlock)` 生效，ANCHOR 不用这个类型。

---

## 4. `getStateInformation` 的 22 个键（最终表）

| # | 键 | 类型 | 值来源 | 行号 |
|---|---|---|---|---|
| 1 | `dspVersion` | **int** | **常量 10** | 27-32 |
| 2 | `crossaxisMotionScale` | double | `[a1+0xD41C]` (float→double) | 40-46 |
| 3 | `crossaxisClipOffsetX` | double | `[a1+0xD404]` | 47-53 |
| 4 | `crossaxisClipOffsetY` | double | `[a1+0xD408]` | 54-60 |
| 5 | `crossaxisClipOffsetZ` | double | `[a1+0xD40C]` | 61-67 |
| 6 | `motionEditX` | double | `[a1+0xD410]` | 68-74 |
| 7 | `motionEditY` | double | `[a1+0xD414]` | 75-81 |
| 8 | `motionEditZ` | double | `[a1+0xD418]` | 82-88 |
| 9 | `motionPhase` | double | `[a1+0xCBDC]` | 89-95 |
| 10 | `motionTravel` | double | **`[a1+0xBF0C]`** | 96-102 |
| 11 | `motionDirectionPhase` | double | **`[a1+0xBF08]`** | 103-109 |
| 12 | `motionStartSeconds` | double | `[a1+0xD430]` (int64→double) | 110-116 |
| 13 | `motionReferenceX` | double | `[a1+0xD440]` | 117-123 |
| 14 | `motionReferenceY` | double | `[a1+0xD444]` | 124-130 |
| 15 | `motionReferenceZ` | double | `[a1+0xD448]` | 131-137 |
| 16 | `positionModel` | string | 常量 `"spherical-v1"` | 144-150 |
| 17 | `spatialV5` | bool | `[a1+0xD45C]` | 155-161 |
| 18 | `syncMigrated` | bool | `[a1+0xD45D]` | 164-170 |
| 19 | `sync` | 子树 | `id=="sync"` 子节点 → `value` **强制写 0.0** | 177-221 |
| 20 | `spatialV4` | bool | `[a1+0xD45B]` | 222-228 |
| 21 | `legacyIntensity` | bool | `[a1+0xD459]` | 228-234 |
| 22 | `language` | string | `"zh"`/`"en"`（`[a1+0xD45A] != 0` → `"en"`） | 237-253 |

### 4.1 五个 bool 的最终身份（三方交叉验证）

| 偏移 | 十进制 | 身份 | 默认 | 验证来源 |
|---|---|---|---|---|
| `0xD459` | 54361 | **`legacyIntensity`** | 0 | get 行 476 |
| `0xD45A` | 54362 | **`language`** | 0 (=zh) | get 行 496 |
| `0xD45B` | 54363 | **`spatialV4`** | 1 | reset 行 18 |
| `0xD45C` | 54364 | **`spatialV5`** | 1 | reset 行 19 |
| `0xD45D` | 54365 | **`syncMigrated`** | 0 | reset 行 20 |

**构造函数 `sub_1801A6DE0` @ `0x1801A7261-0x1801A72CE`** 的初始化值：
```
0xD41C = 0x3F800000 (1.0f)     → crossaxisMotionScale 默认 1.0 ✔
0xD448 = 0xBF800000 (-1.0f)    → motionReferenceZ 初值 -1
0xD45C(word) = 1 → 0xD45B=1, 0xD45C=1, 0xD45D=0
```

---

## 5. ⭐⭐ get/set 偏移不对称（重要陷阱）

| 键 | get 读 | set 写 | 说明 |
|---|---|---|---|
| `motionTravel` | **`0xBF0C`** | **`0xD424`** | ⚠️ 不一致 |
| `motionDirectionPhase` | **`0xBF08`** | **`0xD428`** | ⚠️ 不一致 |
| `motionPhase` | `0xCBDC` | **完全不写** | ⚠️ 单向 |

**`sub_1801ABC20`（processBlock）第 642-643 行的镜像**：
```c
_InterlockedExchange((int*)(a1 + 0xD424), *(int*)(a1 + 0xBF0C));  // 54308 ← 48908
_InterlockedExchange((int*)(a1 + 0xD428), *(int*)(a1 + 0xBF08));  // 54312 ← 48904
```

**后果**：
- `0xD424` / `0xD428` 是 `0xBF0C` / `0xBF08` 的**每块镜像副本**
- set 写镜像，get 读实时源
- **若在 processBlock 之后立即 set + get，`motionTravel` / `motionDirectionPhase` 会丢一次更新（1 块延迟）**

**`motionPhase` 从不被 set 写**，但它的值被复用为 `motionTravel` 的默认值：
```c
// 0x1801AF22F: 读 motionPhase（默认 0.0）
// 0x1801AF234: 保存到 rbx
// 0x1801AF249: 作为 motionTravel 的 default 槽
// 0x1801AF25D: 读 motionTravel
```
⇒ **`motionTravel` 缺省 = `motionPhase` 的值**，再 clamp 到 `[0.0, 2.0]`。

---

## 6. `setStateInformation` 缺键默认值（最终表）

| 键 | 缺键默认 | clamp | 地址 |
|---|---|---|---|
| `crossaxisClipOffsetX/Y/Z` | 0.0（NaN→0） | [-50, 50] | `0x1801AEE24/40/5C` |
| `crossaxisMotionScale` | **1.0** | **[0.1, 3.0]** | `0x1801AEE78` |
| `dspVersion` | int 0 | — | `0x1801AEF46` |
| `motionEditX/Y/Z` | 0.0 | **[-150, 150]** | `0x1801AEFC6/AF093/AF14A` |
| `motionPhase` | 0.0 | — | `0x1801AF201` |
| `motionTravel` | **= motionPhase 的值** | **[0.0, 2.0]** | `0x1801AF237` |
| `motionDirectionPhase` | 0.0 | **[-1.0, 1.0]** | `0x1801AF306` |
| `motionStartSeconds` | 0.0 | — | `0x1801AF3CE` |
| `motionReferenceX/Y/Z` | **50.0** | [-50, 50] | `0x1801AF831/903/9C2` |
| `positionModel` | 硬写 `"spherical-v1"` | — | `0x1801AE2E6` |
| `spatialV5` | false | — | `0x1801B0245` |
| `syncMigrated` | false | — | `0x1801B00EE` |
| `spatialV4` | false | — | `0x1801B02C9` |
| `legacyIntensity` | false（纯直存） | — | `0x1801B0369` |
| `language` | `"zh"` | — | `0x1801B0429` |
| `sync`→`value` | 0.0 | — | `0x1801B00EE` |

### 6.1 ⚠️ 修正：`legacyIntensity` 是纯直存

**之前的说法**："读失败强制 true" —— **错**。
实际（`0x1801B03C7`）：`test al,al` → 非 0 走 `mov al,1`（bool 归一化），0 跳过。
**是恒等存储**，缺键默认 false。

---

## 7. 迁移机制

### 7.1 `spatialV5` 存在性 → 插入 `orbitCenter=1.0` 垫片

**唯一触发点** `0x1801AE5A2-0x1801AE5D2`：
```c
if (! tree.hasProperty("spatialV5")) {          // sub_1801440B0
    // 插入 PARAM 节点 orbitCenter = 1.0
    sub_1801A86D0(&list, "orbitCenter", 1.0);   // sub_1801A86D0
}
```

### 7.2 `syncMigrated` 的锁存语义

```c
// 0x1801B002A-0x1801B0152
auto syncNode = tree.getChildWithProperty("id", "sync");     // sub_180143A60
double v = syncNode.getProperty("value", 0.0);               // sub_180143E70
bool flag = (v > 0.5) ? true : oldValue;                     // comiss vs 0.5 (dword_18042DDB0)
tree.setProperty("syncMigrated", flag);                       // → 0xD45D
```

**配合保存端**：`getStateInformation` 行 183-211 找到 `id=="sync"` 节点后，
**强制把它的 `value` 写成 0.0**。

⇒ **设计意图**：`sync` 的实时值不落盘（保存时清零），
只由 `syncMigrated` 布尔量承载「sync 曾被打开过」这一位状态。
**防止加载后重新触发 sync。**

### 7.3 `spatialV4` 旧格式迁移器 = `sub_18034C7C0`（567 行）

读 `MOTION_PATH` 子树：
- `schema`（int，必须 1 或 2）
- `NODE` 数组（≤64 个），每节点 `x`/`y`/`z`/`time`
- `manualAzimuth` / `manualElevation` / `manualDistance`
- `originX/Y/Z` → `a1+57064/57068/57072`
- `gainReference`（clamp [0, 86.61]，默认 86.61）
- `fixedOrigin` → `a1+57080`

**实质**：旧的 `MOTION_PATH`（绝对坐标 + 路径点）→ 新的 origin/offset 表达。

**另有自动升级逻辑**（`sub_1801ABC20` 行 152-191）：
比较 `a1+54448..54640` 与 `a1+54736..54824` 两组参数快照，
**不一致就 `0xD45B = 1; 0xD45C = 1`**（自动升级标记）。

---

## 8. `PARAM` 树的三张表

| 表 | 数量 | 内容 |
|---|---|---|
| `off_180448080` | **24** | `posX,posY,posZ,motion,duration,motionLoop,sync,division,radius,motionHeight,heading,reverse,closest,startX,startY,startZ,endX,endY,endZ,sourceMode,extent,environmentSize,autoGain,outputBoost` |
| `off_1804481C0` | **22** | `recipe,sourceCategory,protection,recipeCharacter,trailTime,onsetTrigger,pathMode,pathSmooth,orbitCenter,orbitStart,orbitTilt,spatialExtension,effectStrength,colossusScale,monoMonitor,...` |
| `sub_1801A86D0` 列表 | **7** | `motionEnabled,motionModel,orbitCenter,centerX,centerY,centerZ,motionPlayback` |

**循环逻辑**（"读到什么补什么"）：
```c
for (每个名字) {
    if (auto* p = findHostParameter(name)) {       // sub_1801A4C40
        double v = p->getValue();                   // sub_18005D080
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

> **不是固定 45 个** —— 宿主参数集合变化时，旧 state 里的 PARAM 会被保留（不清理）。

---

## 9. `MOTION_PATH` 结构（`sub_18034F200`，593 行）

```xml
<MOTION_PATH schema="2" coordinateSpace="offset-from-path-origin" fixedOrigin="0|1">
  <originX>...</originX>  <originY>...</originY>  <originZ>...</originZ>
  <gainReference>...</gainReference>
  <NODE x="..." y="..." z="..." time="..."/>   <!-- 多个 -->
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

**⚠️ 行为**：先删除已有的 `MOTION_PATH`（保证唯一），再重建。
**⚠️ 覆盖**：保存时 `motionEditX/Y/Z` 和 `motionReferenceX/Y/Z` 会被路径数据覆盖（行 201/215/222/229-251）。

**数据源**：`a1+57064/57068/57072`（origin）、`a1+57076`（gainReference）、
`a1+57080`（fixedOrigin）、`a1+58208`（path-present）、`a1+58192/58168`（duration）。

---

## 10. `POSITION_AB` 结构（`sub_180357820`，167 行）

```xml
<POSITION_AB>
  <SLOT valid="0|1" azimuth="..." elevation="..." distance="..."/>
  <SLOT valid="0|1" azimuth="..." elevation="..." distance="..."/>
</POSITION_AB>
```

**固定 2 个 SLOT**，数据源 `a1+4564 + i*12`（每 slot 12 字节 = 3 × float）。
`valid` 来自 `a1+4588 + i`。

---

## 11. JUCE API 对照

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
| `sub_180143270(tree, &xml)` | `ValueTree → XmlElement` |
| `sub_180037DB0(set, &result)` | **属性转换（含 base64）** |
| `sub_18004E990(binary, &out)` | **Base64 编码** |
| `sub_18005D410(xml, block)` | `copyXmlToBinary` |
| `sub_18005F9E0(block, &xml)` | `getXmlFromBinary` |

---

## 12. 状态

**已确认**（汇编 + JUCE 源码双向验证）：
- ✅ `vtable+72` = `var::getBinaryData()`，只有 `MemoryBlock` 走 base64
- ✅ ANCHOR 存 int/double/string/bool，**全部明文**（实测 dump 验证）
- ✅ `base64:` 是**属性名前缀**，读取端 `name.substring(7)` 剥掉
- ✅ `syncMigrated` 比较阈值 `0.5`（`dword_18042DDB0`）
- ✅ 根元素名 `WONDRIFT`

**未确认**（1 项）：
- `spatialV4` 是否还有 `sub_1801ABC20` 之外的触发点
