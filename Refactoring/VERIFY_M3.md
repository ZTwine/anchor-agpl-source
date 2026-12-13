# M3 motion 汇编级对照验证报告

**时间**：2026-12-13
**方法**：双子代理汇编深挖（traj-research / record-research）+ 主 agent IDA 常量位模式复核
**IDA 库**：`ANCHOR.vst3.i64`（实例 3d3700a68638）
**结论**：M3 的 128 项测试全部通过；**发现并修正文档 3 组错误**（D-029/030/031）；
实现中的 2 处占位/遗漏（division 接线、路径 A）在验证中发现并补齐。

---

## 一、模块与测试

| 模块 | 对应原版函数 | 测试数 | 结果 |
|---|---|---|---|
| easing | sub_180407DA0 | 11（含 test_motion 组1） | ✅ |
| custom_path | sub_180406690 | 15（组2-6） | ✅ |
| advance 相位 | sub_1804072E0 | 25（组7-9） | ✅ |
| trajectory 9 case | sub_180407E30 | 46（test_trajectory） | ✅ |
| 录制+简化 | 34D790/34E420/406AA0/406150 | 31（test_recording） | ✅ |
| **合计** | | **128** | ✅ |

累计 M0（118）+ M1（59）+ M2（91）+ M3（128）= **396 项**，`ctest` 6/6。

---

## 二、⭐ 常量位模式（13 项，IDA 原始字节逐位核对）

| 常量 | 地址 | 期望 | 结果 |
|---|---|---|---|
| 0.38f 平滑 | 0x18048F6F0 | 0x3EC28F5C | ✅ |
| 0.15f 位移阈值 | 0x18044DF98 | 0x3E19999A | ✅ |
| 0.02f 关键帧 | 0x1804422EC | 0x3CA3D70A | ✅ |
| 0.05f 简化容差 | 0x180439B50 | 0x3D4CCCCD | ✅ |
| 0.01 double | 0x18042F4C0 | 0x3F847AE147AE147B | ✅ |
| 1e-5 double | 0x18042F4A8 | 0x3EE4F8B588E368F1 | ✅ |
| 1e-6 double | 0x180496C60 | 0x3EB0C6F7A0B5ED8D | ✅ |
| 50.0f clamp3 | 0x180449CAC | 0x42480000 | ✅ |
| 1.4 double tanh | 0x180788A60 | 0x3FF6666666666666 | ✅ |
| 2π | 0x180439B98 | 0x401921FB54442D18 | ✅ |
| 度转弧 | 0x1804422E8 | 0x3C8EFA35 | ✅ |
| π | 0x180439B90 | 0x400921FB54442D18 | ✅ |
| 1e-5f Flyby | 0x180449C6C | 0x3727C5AC | ✅ |

---

## 三、逐函数对照

### easing（sub_180407DA0，27 行）
4 case 逐行：`x*x` / `1-(1-x)²` / `(3-2x)x²` / `x`；先 clamp[0,1]。✅

### custom_path（sub_180406690，125 行）
- 相位 clamp + reverse 取反 ✅
- 15% 闭环：首尾距离>0.001 且 t>0.85 → smoothstep 回起点，提前返回 ✅
- `t /= 0.85` 压缩后，段内**再做一次** smoothstep（IDA 行 82 + 行 113 双处确认）
- ⭐ 测试初版误写"双重 smoothstep"，汇编证明是闭环压缩 + 单次段内 smoothstep → 修测试
- 段内 `u=(t-tPrev)/max(tNext-tPrev,1e-6)`, clamp[0,1] ✅

### advance（sub_1804072E0，351 行）
- 模型变更重置（行 79-113）✅
- reverse 翻转：Orbit/Fig8=1.0, Spiral/Helix=turns, 其余跳过（行 114-147）✅
- 三条 travel 路径：
  - **A** syncEnabled+播放+无锚 → `ppqPos/beats`（行 227-243）
  - **B** spatialModel+时钟 → `(hostPos-startRef)/duration`（行 244-270）
  - **C** 增量 `travel += blockSeconds/cycleSeconds`（行 271）
- tempo 平滑 τ=0.15s、duration clamp[0.125,120]、blockSeconds clamp[0,120] ✅
- 相位归一化（行 291-309）：Flyby=fmod 三角波 / Orbit|Static(loop)=fract / 其余=min(1) ✅
- ⭐ 验证中发现并修复：① `division`(sync 等级) 占位未接 → 接 `a3[1]`；② 路径 A 漏实现 → 补齐

### trajectory（sub_180407E30，251 行）
9 个 case 全部按 IDA 公式实现并测试通过（Linear/Orbit/Flyby/Oscillation/CustomPath/
Spiral/Helix/Sweep/FigureEight），尾部 tilt→yaw→scale + NaN→0.1 已验证。

### 录制+简化
- 24B RecordSample、0.38 平滑在追加块、10ms/0.15 阈值、4096/120s 上限 ✅
- 时间参数化 DP：th=0.05、≤64 节点、输出相对末点偏移 + tNorm ✅
- ⭐ 全部按 IDA 反编译，未照抄文档（文档 5 处错误见 D-029/030）

---

## 四、本轮修正

| 类型 | 内容 |
|---|---|
| 文档错误 D-029 | 0.38 平滑位置（追加路径，非"不追加"） |
| 文档错误 D-030 | 简化输出相对坐标 + 阈值 0.05f + 关键帧步长1 + duration 下限 0.125 |
| 文档错误 D-031 | 轨迹字段索引（int* cast 陷阱）+ 9 个易错点 |
| 测试基准 | custom_path 双重 smoothstep → 闭环压缩+单次 smoothstep |
| 实现补齐 | advance 的 division 接线 + 路径 A 绝对重锚 |

**方法论**：本轮首次用双子代理并行深挖独立子系统，主 agent 复核常量位模式，
发现错误全部由"汇编裁决"而非文档照抄。
