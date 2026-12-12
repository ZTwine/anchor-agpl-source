# 贡献者与致谢

## 作者

| 角色 | 说明 |
|---|---|
| **ZTwine** | 项目发起、逆向分析、文档撰写、仓库整理 |

## AI 模型

本仓库的逆向分析过程中使用了以下 AI 模型辅助工作。它们参与了**伪代码阅读、公式核对、
数据结构推断与文档撰写**，是实质性贡献者：

| 模型 | 参与阶段 |
|---|---|
| **MiniMax** (M2 / M3 / M3.1 / M4) | 核心 DSP 链路逆向（`processBlock` / `audioCallback` / 立体声路径）、参数快照字节级映射、验证轮复核 |
| **GLM** (4.5 / 5.3) | 批量函数导出、录制与预设子系统发现、混响/计量系统判定 |
| **DeepSeek** (V3 / R1 / Harness) | 编排与交叉验证、文档结构化、修正记录整理 |

**关于署名**：这些是 AI 模型服务，**没有 GitHub 账号**，
因此无法通过 commit author 进入 GitHub 的 Contributors 图谱。
本文件与 `agent.md` 中的记录是署名留痕。

### 各模型的具体贡献

详见 [`agent.md`](agent.md) 与 [`docs/`](docs/) 的完整记录：

| 文档 | 主要贡献模型 |
|---|---|
| `docs/pseudocode/AUDIOCALLBACK_FULL.md` | MiniMax |
| `docs/pseudocode/STEREO_PATH_FULL.md` | MiniMax |
| `docs/pseudocode/SNAPSHOT_BYTE_MAP.md` | MiniMax |
| `docs/pseudocode/REVERB_INIT.md` | GLM |
| `docs/pseudocode/RECORDING.md` | GLM |
| `docs/pseudocode/PRESET_TABLES.md` | GLM |
| `docs/VERIFICATION.md` | MiniMax |
| `docs/VERIFICATION_ROUND2.md` | GLM / MiniMax |
| `docs/pseudocode/CUSTOM_PATH.md` | DeepSeek |
| `docs/pseudocode/SPHERICAL_TO_CARTESIAN.md` | DeepSeek |
| `docs/pseudocode/PATH_SIMPLIFY.md` | GLM |

---

## 第三方组件

本仓库包含的第三方组件及其作者：

- **JUCE** 9.0.4 — JUCE authors（AGPLv3 分支）
- **Steam Audio** 4.8.1 — Valve Corporation
- **VST3 SDK** 3.8.0 — Steinberg Media Technologies
- **CIPIC / SADIE HRTF** — University of California / University of York
- **Noto Sans SC** — Google；**Inter** — The Inter Project Authors

完整声明见 [`THIRD_PARTY.md`](THIRD_PARTY.md)。

---

## 原版作者

CROSSAXIS ANCHOR 1.0.0 的原作者保留其对原版二进制与其中资源的全部权利。
本仓库包含的原版二进制与许可证文件**未作任何修改**。
