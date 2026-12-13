# Refactoring —— ANCHOR 源码重建

> **状态：规划完成，尚未开工**。本目录记录选型决策与开工计划。

## 选型（2026-12-13 定案）

| 项 | 决定 |
|---|---|
| 框架 | **JUCE 9.0.4**（AGPLv3 分支，与原版同版本） |
| 语言 | **C++17** |
| phonon | `dlopen` 运行时加载 `libphonon.so` + 3 个真实 SOFA HRTF（原版同款策略） |
| ~~Rust~~ | 已否决 —— 三样逐位兼容（ParamID / ValueTree 状态 / 预设）只有 JUCE 白送 |

### 为什么是 JUCE

1. **状态格式天然逐位一致** —— 原版工程文件、预设直接打开
2. **ParamID（`String::hashCode` & 0x7FFFFFFF）天然一致** —— 宿主自动化数据兼容
3. 759 个函数的伪代码就是 C++ 形态 —— 写 C++ 是**翻译**，写 Rust 是**重写**
4. JUCE AGPLv3 分支与仓库许可证同款

### 之前 linux/ 版失败的教训（不是语言的锅）

- ❌ 没有 128 帧环形缓冲分块（按宿主块大小处理）→ 必须按 `sub_180403C10` 真实架构重做
- ❌ 软削波 / ducking / 减干声 / autoGain 全没做
- ❌ 立体声路径缺失
- ✅ 45 参数表已验证（`docs/PARAMETERS.md`），可复用

## 架构要点

```
process() ─→ 输入环形缓冲（128 帧） ─→ 分块处理 ─→ 湿声缓冲
                                          │
              快照（350 float，宿主线程构造）─→ 每块参数解算
```

- **DSP 核心纯函数设计**（无 JUCE 依赖，可单独跑离线测试对拍）
- 响度补偿 **必须实现**（`powf(d,0.18)×2.8 clamp 4`，autoGain 门控默认开 —— FINDINGS.md D-024）
- 两套 autoGain 机制区分（D-025）：距离补偿（参数门控）vs RMS 跟踪（恒活，减干声匹配）

## 开工顺序（每轮：读文档 → IDA 汇编核 → 写代码 → 单测对拍）

| 轮 | 组件 | 参考文档 | 验证重点 |
|---|---|---|---|
| 1 | 距离律 + 空气吸收 | `AIR_ABSORPTION.md` | 常量已验 ✅ |
| 2 | 空间宏（3 抽头梳状） | `SPACE_MACRO_DSP.md` | 16384 槽、分数延迟 |
| 3 | 立体声路径 | `STEREO_PATH_FULL.md` | 8° spread、25% 混合 |
| 4 | 动态处理 | `AUDIOCALLBACK_FULL.md` | 软削波、autoGain、减干声 |
| 5 | 计量表 | `REVERB_INIT.md` §8 | biquad 系数、−0.691 |
| 6 | 运动系统 | `MOTION_ADVANCE_FULL.md` | 7 参数签名、轨迹对拍 |
| 7 | 状态 + 预设 | `STATE_FORMAT_FINAL.md` | XML 逐字节对比 |
| 8 | UI | `UI_INTERFACE.md` | 自绘 |

## 环境就绪

- `JUCE-9.0.4/`：源码在仓库
- `build-phonon/src/core/libphonon.so`：已编译，冒烟 ALL PASS
- `docs/PARAMETERS.md`：45 参数完整定义
- IDA 数据库：可用（边写边验）
