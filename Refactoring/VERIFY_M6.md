# M6 shell 验证报告

**时间**：2026-12-13
**方法**：子代理实现 + 主 agent 独立复核（产物元数据 / 源码级参数核对 / ParamID 与状态格式单测）
**结论**：VST3 插件**成功编译**，元数据与原版一致，45 参数全覆盖；ParamID/状态格式单测通过。

---

## 一、⭐ VST3 产物独立验证（我亲自跑，非子代理报告）

```
plugin/build/ANCHOR_artefacts/Release/VST3/ANCHOR.vst3/
  Contents/x86_64-linux/ANCHOR.so  6.7 MB
  Contents/Resources/moduleinfo.json
```

`moduleinfo.json` 实际内容：
| 字段 | 值 | 与原版 |
|---|---|---|
| Name | ANCHOR | ✅ |
| Version | 1.0.0 | ✅ |
| Vendor | CROSSAXIS | ✅ |
| SDKVersion | VST 3.8.0 | ✅ |
| Category | Audio Module Class | ✅ |
| Sub Categories | `["Fx", "Fx Spatial"]` | ✅ |

`nm -D` 确认 `GetPluginFactory` 导出 ✅
`ldd` 无缺失库、无 phonon 链接期依赖 ✅

工具链验证：最小 JUCE 插件能编译出 .vst3 → 环境完全可用。

---

## 二、45 参数（源码级核对 + 单测）

| 检查 | 方法 | 结果 |
|---|---|---|
| 45 槽位全覆盖 | 源码核对 `kParamNames[0..44]` 在 layout 中全部出现 | ✅ 无缺失 |
| 类型分布 | 26 float（17 显式 + 9 循环）+ 9 bool + 10 choice = 45 | ✅ 与 PARAMETERS.md 一致 |
| ParamID 算法 | IDA `sub_180041340` 汇编 `imul edi,1Fh`（乘 31）| ✅ |
| 45 个 ParamID | test_paramids：Python 独立实现算基准，C++ 对拍 | ✅ 45/45 |
| 顺序特征 | startX/Y/Z、endX/Y/Z、centerX/Y/Z 的 ID 连续 | ✅ |

**关键**：JUCE 用相同的 `String::hashCode` 算法，所以只要参数名相同，
ParamID 自动逐位一致 —— 无需 hack。这也是选 JUCE 的核心理由。

---

## 三、状态格式（子代理 m6-state IDA 实证 + 单测）

### 外层二进制头（IDA 汇编铁证）
```
copyXmlToBinary: mov edx, 21324356h      ; magic 立即数
                 sub ecx, 9               ; length = total - 9
                 write('\0', 1)           ; 结尾空字节
```
```
[0..3] magic 0x21324356 LE
[4..7] length = total - 9 LE
[8..N-2] XML
[N-1] '\0'
```

### XML 头后空格（铁证）
`sub_180051DF0` 行 52 `mov dl,20h`（空格）+ `newLineChars==null`
→ `<?xml version="1.0" encoding="UTF-8"?> <WONDRIFT ...`

### 结论
**标准 JUCE `copyXmlToBinary` 天然产生相同字节**（默认 XmlElement 的 newLineChars 为 null）。
实现用 `apvts.copyState().createXml()` + `copyXmlToBinary`，根节点 `WONDRIFT`。

### 22 个 state key + 默认值/clamp
test_state：45 项断言通过（22 key 名、默认值、clamp 范围、字符串 key、头后空格证据）。

### get/set 不对称陷阱（记录在 StateFormat.h）
motionTravel / motionDirectionPhase：get 读实时源、set 写镜像副本 → 每 block 镜像一次。
JUCE APVTS 用参数处理自然规避（set 直接改参数值）。

---

## 四、processBlock 全流程（子代理实现，源码复核）

```
宿主输入 → APVTS 读 45 参数 → HostParams
        → AudioPlayHead 构造 HostTiming
        → snapshot::build
        → deriveMotionType + motion::advance + eval_trajectory + apply_tail_transform → 源位置
        → spatial::build_direct_params
        → （湿声 fallback：短延迟 + 距离衰减 + 声像）
        → engine::OutputProcessor::processOne 逐样本写宿主输出
```

### ⚠️ 已知限制（如实记录）

1. **phonon 未接线**：湿声用 `makeWetFallback`（短延迟干声 + 距离衰减 + 声像）替代，
   待真实 SOFA 文件后用 M1 的 dlopen 桥接 binaural 渲染替换。
   `build_direct_params` 已算好 DirectEffectParams，但暂时未传给 phonon。
2. **湿声延迟固定 50ms**，无真实 HRTF / 早期反射。
3. **无 UI**（createEditor=nullptr），用户自绘。
4. **未做音频对拍**：没有拿原版 Wine 输出做逐样本对比。

这意味着当前 VST3 能加载、参数正确、状态格式正确，但**音质与原版不等价**
（缺 HRTF 空间化）。这是下一步的核心工作。

---

## 五、测试汇总

| 模块 | 测试 | 结果 |
|---|---|---|
| M6 ParamID | test_paramids 145 项 | ✅ |
| M6 状态格式 | test_state 45 项 | ✅ |
| 全部前序 | M0-M5 | ✅ |
| **累计** | **658 项** | ctest 10/10 |

---

## 六、M6 完成状态 & 全局进度

```
M0 dsp       ✅ 118   M1 phonon   ✅ 59
M2 snapshot  ✅ 91    M3 motion   ✅ 128
M4 spatial   ✅ 34    M5 engine   ✅ 38
M6 shell     ✅ 190（ParamID 145 + state 45）+ 可编译 VST3
────────────────────────────────
合计 658 项，10 个测试全过，VST3 可编译
```

### 剩余工作
1. **phonon 接线**（M1 → M6，用真实 HRTF 渲染湿声，替换 fallback）
2. **UI**（用户自绘，接口在 UI_INTERFACE.md）
3. **音频对拍**（Wine 跑原版拿基准，终验）
