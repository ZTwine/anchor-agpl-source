# docs/ — ANCHOR.vst3 逆向资料库

本目录存放从 `ANCHOR.vst3` 二进制逆向出来的**全部伪代码与反汇编**，
是 `../agent.md`（分析结论）的**原始依据**。

## 目录结构

```
docs/
├── README.md                    ← 本文件
├── export_pseudocode.py         ← 伪代码批量导出脚本（IDA MCP 用）
├── pseudocode/                  ← Hex-Rays 伪代码（68 个函数，按模块分）
│   ├── INDEX.md                 ← 全部函数的索引表
│   ├── meta/                    ← 插件入口、元数据、参数注册、状态保存（11）
│   ├── engine/                  ← DSP 引擎对象、音频回调、processBlock（6）
│   ├── dsp/                     ← 空间宏、球坐标、缓冲分配（4）
│   ├── motion/                  ← 运动状态、8 种轨迹、缓动、节拍（7）
│   ├── preset/                  ← 预设读写、Base64、JSON 辅助（7）
│   ├── ui/                      ← 编辑器、投影、交互、预设浏览器（27）
│   └── phonon/                  ← phonon 动态加载（1）
└── asm/                         ← 核心函数的反汇编（13 个，.asm）
```

## 命名规则

```
pseudocode/<模块>/<16位十六进制地址>_<语义名>.md
asm/<16位十六进制地址>_<语义名>.asm
```

例：`pseudocode/motion/0000000180407E30_trajectory_eval.md`

## 文件格式（伪代码）

每个 `.md` 含：

```markdown
# `函数名`

**地址**：`0x...`
**范围**：`0x...` – `0x...`（N 字节）
**伪代码行数**：N
**模块**：`模块名`
**说明**：中文说明

---

## 伪代码（Hex-Rays）

```c
...
```
```

## 重新导出

IDA 会话失效后，重新打开数据库再跑：

```python
# 1) 打开数据库
mcp__ida__open_database(path="Contents/x86_64-win/ANCHOR.vst3")

# 2) 执行导出脚本
exec(open('docs/export_pseudocode.py').read())
run(db)                                    # 全部
run(db, only=['motion'])                   # 只导 motion 模块
run(db, want_disasm=True)                  # 附带反汇编（体积大）
```

## 规模

| 项 | 数量 | 体积 |
|---|---|---|
| 伪代码文件 | 68 | 1.8 MB |
| 反汇编文件 | 13 | 94 KB |

**最大的三个文件**（阅读时注意分段）：

| 文件 | 行数 | 说明 |
|---|---|---|
| `ui/..._WondriftEditor_ctor.md` | 4396 | 编辑器主构造，建所有 UI |
| `ui/..._SpatialView_paint.md` | 3175 | 三维视图绘制 |
| `ui/..._drawParamPanel.md` | 2518 | 参数面板绘制 |

## 重要提醒

1. **IDA 的伪代码不是源码** —— 变量名是 `v1/v2/...`，类型是推断的。
   结构体字段偏移需要对照 `../agent.md` §3.7.2（MotionState）等章节。
2. **以反汇编为准** —— 遇到 Hex-Rays 渲染歧义（尤其是指针算术 `*(QWORD*)(a2+15)` 这种），
   查 `asm/` 下的反汇编定论。`agent.md` §3.7.4 的 Linear/Flyby 就是靠汇编纠正的。
3. **引擎偏移 vs 宿主偏移** —— 所有 `a1+4xxxx` 是 DSP 引擎相对偏移
   （引擎在 `宿主a1 + 4824`），详见 `agent.md` §3.10.2。
