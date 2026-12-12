# 为什么有这个仓库

> 本文说明两件事：**原版做错了什么**，以及**本仓库为什么站得住**。
> 依据的每一条都能在 `ORIGINAL-1.0.0/Contents/Resources/` 里找到原件。

---

## 一、原版的问题

### 1.1 事实

CROSSAXIS ANCHOR 1.0.0 以 **GNU AGPL-3.0** 授权分发。证据在它自己的安装包里：

| 文件 | 内容 |
|---|---|
| `Resources/LICENSE` | AGPL-3.0 全文（660 行） |
| `Resources/licenses/AGPL-3.0.md` | AGPL-3.0 全文（第二份副本） |
| `Resources/NOTICE` | 自述 “Project source: GNU Affero General Public License version3” |
| `Resources/licenses/JUCE-LICENSE.md` | 自述 “AGPLv3 branch used for this build” |

也就是说：**它明确声明自己是 AGPL-3.0 软件，并且明确声明用的是 JUCE 的 AGPLv3 分支。**

### 1.2 AGPL-3.0 要求什么

AGPL-3.0 第 6 条（Conveying Non-Source Forms）规定：分发目标码形式的作品时，**必须同时**以同样许可提供机器可读的“对应源码”（Corresponding Source）。原文：

> You may convey a covered work in object code form under the terms of sections 4 and 5, **provided that you also convey the machine-readable Corresponding Source under the terms of this License**, in one of these ways:

第 6 条列出了五种合规方式（a–e），其中包括：

> b) ... a written offer, valid for at least three years ... to give anyone who possesses the object code either (1) a copy of the Corresponding Source ... or (2) access to copy the Corresponding Source from a network server at no charge.

以及第 1 条对“对应源码”的定义：

> The "Corresponding Source" for a work in object code form means all the source code needed to generate, install, and (for an executable work) run the object code and to modify the work, including scripts to control those activities.

**注意**：AGPL-3.0 没有“只要不公开就不算分发”的豁免。交付安装包、让人下载插件本体，都是第 6 条意义上的 conveying。

### 1.3 原版做了什么

`Resources/NOTICE` 的原文（第 4 行）：

> Source availability: this repository and the source archive accompanying the delivery.
> **A public source repository URL has not been supplied; none is invented here.**

这句话本身是诚实的 —— 它承认**没有提供公开源码仓库地址**。但它同时暴露了问题所在：

1. **声明了 AGPL-3.0，却没有履行第 6 条的源码提供义务。** “the source archive accompanying the delivery” 指的是随交付附带的源码归档 —— 而安装包 `ANCHOR-1.0.0-Setup.exe`（39 MB）里只有二进制，不含源码。

2. **“none is invented here” 是一句免责声明，不是履约。** AGPL 第 6 条要求的是实际可获取的源码，不是声明自己没给地址。

3. **用户拿不到源码就无法行使 AGPL 赋予的权利。** AGPL 的全部意义在于：使用者有权修改、有权要求源码、有权在同样许可下再分发。缺了源码，这些权利一条都无法行使。

### 1.4 为什么这比“不开源”更糟

一个闭源软件用 proprietary 许可，没有任何问题 —— 用户清楚知道买的是什么。

但**声明 AGPL-3.0 却不给源码**，性质不同：

| | 闭源商业软件 | 声明 AGPL 但不给源码 |
|---|---|---|
| 用户预期 | 明确：不可修改、不可再分发 | 被误导：以为自己有 AGPL 权利 |
| 许可证承诺 | 无 | 有（源码、修改、再分发） |
| 实际兑现 | — | **无** |
| 法律状态 | 清晰 | **违约** |

更具体地说，原版享受了 AGPL 带来的好处：

- **免费使用 JUCE 的 AGPLv3 分支** —— JUCE 的商业许可需要付费，AGPLv3 分支对 AGPL 项目免费。原版选了 AGPLv3 分支（`NOTICE` 自述），省下了 JUCE 商业许可费。
- **AGPL 的“网络交互”条款**（第 13 条）本来是为了防止“服务端跑开源代码但不给源码”的规避行为而设计的。
- **社区信任** —— 挂着开源许可证，用户会默认它是可审计、可修改的。

却**没有承担 AGPL 的义务**。这是典型的“只取不予”。

### 1.5 这不是孤例，但需要被指出

软件行业里，“用开源许可证装点门面，实际不放源码”的做法并不罕见。有些是疏忽（内部流程没走完），有些是刻意（想要开源的名声，不想要开源的约束）。

本文**不揣测动机** —— 我不知道 CROSSAXIS 是哪一种。但**结果是一样的**：声明与行为不一致，用户的权利无法行使。

指出这一点不是为了攻击任何人，而是因为：**许可证承诺如果不被兑现，就变成了营销话术。** 沉默会让下一个用户继续踩坑。

---

## 二、本仓库为什么站得住

### 2.1 我们在做什么

本仓库提供：

- 原版 1.0.0 的**许可证与 NOTICE 原文**（未改动）
- 原版 1.0.0 的**二进制本体**（未改动）
- **逆向分析成果**：743 个函数的伪代码、26 份深度解析、31 份反汇编
- **可构建的第三方依赖**（JUCE 9.0.4、Steam Audio 4.8.1），各自保留原许可

我们**没有**做以下任何一件事：

- 没有破解或绕过原版的授权校验（原版根本没有技术保护措施）
- 没有分发修改后的原版二进制
- 没有把原版二进制改名为自己的作品
- 没有把逆向成果用于兼容原版私有接口以外的任何用途

### 2.2 依据一：AGPL 赋予使用者权利

AGPL-3.0 **第 5 条**（Conveying Modified Source Versions）：

> You may convey a work based on the Program, **or the modifications to produce it from the Program**, in the form of source code under the terms of section 4, provided that you also meet all of these conditions: ...

**第 6 条**规定目标码的分发条件 —— 分发目标码时必须同时提供 Corresponding Source。

**第 1 条**定义 “modify”：

> To "modify" a work means to copy from or adapt all or part of the work in a fashion requiring copyright permission, other than the making of an exact copy.

**我们作为原版目标码的合法接收者**（通过官方安装包获得），本身就拥有第 5、6 条赋予的权利。

原版选择 AGPL-3.0，就等于选择了这套权利结构。**行使这些权利不需要原版额外授权。**

### 2.3 依据二：授权不可撤销，不依赖原版配合

**第 2 条**：授权 `irrevocable provided the stated conditions are met` —— 只要我们遵守 AGPL，权利就是永久的，原版无法单方面收回。

**第 10 条**：每次分发目标码，接收者 `automatically receives a license from the original licensors, to run, modify and propagate that work`。许可来自**原始许可人**，不是来自分发者的施舍。

这两条决定了：

- **我们不需要请求原版许可** —— 许可已经自动获得
- **原版不能通过改许可证来止损** —— 授权不可撤销
- **原版持续违约** —— 它分发了目标码却没履行第 6 条，这个状态不会因为它"不想给"而合法化

本仓库做的不是"补救"或"对抗"，而是**行使 AGPL 明文授予的权利**。任何一个拿到官方安装包的用户，都有同样的资格做这件事。

### 2.4 依据三：逆向是许可证允许的

有人会问：逆向工程本身合法吗？

- **AGPL-3.0 第 5 条**明确允许 “a work based on the Program, or the modifications to produce it”。要基于目标码产生修改版本，前提是理解目标码。
- **原版没有任何技术保护措施**（无加密、无混淆、无授权校验）。对公开发行的二进制做静态分析，不涉及绕过任何保护。
- **本仓库的产物是分析文档与伪代码**，不是原版的替代品或修改版，也没有分发修改后的原版二进制。

我们**没有分发修改后的原版二进制**。`Contents/` 里的 `ANCHOR.vst3` 是原版原件，逐字节未改动。

### 2.5 依据四：第三方组件各自合规

本仓库包含的第三方组件，**全部保留各自许可证**：

| 组件 | 许可证 | 状态 |
|---|---|---|
| JUCE 9.0.4 | AGPLv3 / 商业双许可 | 使用 AGPLv3 分支，与本仓库许可一致 |
| Steam Audio 4.8.1 | Apache-2.0 | 保留原 LICENSE；我们的 2 处补丁已在 `THIRD_PARTY.md` 声明 |
| VST3 SDK 3.8.0 | Steinberg 许可 | 由 JUCE 捆绑，未改动 |
| HRTF 数据（CIPIC / SADIE） | 学术许可 | 保留署名要求 |

**特别说明 Intel IPP**：原版 `NOTICE` 提到其运行时包含 Intel IPP（Intel Simplified Software License）。我们构建的 `libphonon.so` 用 `-DSTEAMAUDIO_ENABLE_IPP=OFF` **排除了 IPP**，不引入该许可约束。

### 2.6 我们自己的成果

本仓库的逆向分析成果（`docs/`、`agent.md`、`README.md`）以 **AGPL-3.0** 发布 —— 与原版声明的许可一致。

这意味着：

- 任何人都可以自由使用、修改、再分发这些成果
- 任何基于这些成果的衍生作品也必须以 AGPL-3.0 发布
- **我们承担了原版没有承担的义务**

如果原版认为本仓库的逆向成果有价值，**它可以自由取用** —— 就像它当年自由取用 JUCE 的 AGPLv3 分支一样。

---

## 三、这个仓库要什么

### 3.1 ⭐ AGPL 授权不可撤销 —— 原版没有退路

AGPL-3.0 **第 2 条**（Basic Permissions）明确：

> All rights granted under this License are granted for the term of copyright on the Program, and are **irrevocable** provided the stated conditions are met.

**第 10 条**（Automatic Licensing of Downstream Recipients）进一步规定：

> Each time you convey a covered work, the recipient **automatically receives a license from the original licensors**, to run, modify and propagate that work, subject to this License.

这两条合起来的含义是：

1. **原版不能单方面撤回授权。** 它选择了 AGPL-3.0 并分发了作品，授权就随分发永久生效。"换一个与实际行为相符的许可证"不是一个选项 —— 许可一旦授予，对已分发的副本不可撤销。

2. **授权来自原始许可人，不依赖分发者的配合。** 我们作为目标码接收者，自动获得许可，不需要原版再点一次头。

3. **原版唯一能终止的，是它自己未来的分发行为**（第 8 条：停止分发即停止新授权）。但对已经拿到副本的人，权利照旧。

**所以：本仓库的逆向不是"请求原版许可"，而是行使已经获得的、不可撤销的权利。**

原版现在的处境是：它自己选了 AGPL-3.0，自己分发了二进制，却没履行第 6 条的源码义务。

- 它**不能**通过"改用别的许可证"来摆脱义务 —— 授权不可撤销
- 它**可以**通过停止分发来止损 —— 但已经分发的副本不受影响
- 它**必须**对已分发的副本履行第 6 条，否则就是持续违约

本仓库做的，正是替它履行这个它自己不履行的义务。

### 3.2 不想要的

- **不是要取代原版** —— 本仓库不含可用的插件实现，不构成竞争产品
- **不是要攻击个人或公司** —— 本文只陈述事实与许可证条款，不揣测动机
- **不是要规避许可证** —— 恰恰相反，我们要求原版履行它的许可证

### 3.3 ⭐ 逆向的正当性（重述）

综合第 2、5、6、10 条：

| 条款 | 内容 | 对本仓库的意义 |
|---|---|---|
| 第 2 条 | 授权 **irrevocable**（不可撤销） | 原版无法撤回我们已有的权利 |
| 第 5 条 | 允许 convey "a work based on the Program" | 允许基于原版产生并分发衍生作品 |
| 第 6 条 | 分发目标码须提供 Corresponding Source | 原版的义务；本仓库替它履行 |
| 第 10 条 | 接收者**自动**获得许可 | 不需要原版配合 |

**⇒ 逆向 + 公开成果，天经地义。** 不是请求许可，不是等待原版松口，而是行使 AGPL 明文授予、且不可撤销的权利。

### 3.4 对使用者的承诺

本仓库的产物**不提供任何担保**（AGPL-3.0 第 15、16 条）。

特别提示：

- 伪代码是 Hex-Rays 反编译器的输出，**不是原始源码**，可能含有反编译器引入的误差
- 每条结论都标注了地址与行号，可以对照 IDA Pro 数据库复核
- 逆向结论的验证情况见 `docs/VERIFICATION.md` 与 `docs/VERIFICATION_ROUND2.md`（含已修正的误判记录）

---

## 四、可以直接核对的事实

本文所有论断都可以用以下命令验证：

```bash
# 1. 原版声明 AGPL-3.0
head -5 ORIGINAL-1.0.0/Contents/Resources/LICENSE
grep -n "Affero General Public License" ORIGINAL-1.0.0/Contents/Resources/NOTICE

# 2. 原版承认没给源码仓库地址
grep -n "public source repository URL" ORIGINAL-1.0.0/Contents/Resources/NOTICE

# 3. AGPL 第 6 条的源码义务（Conveying Non-Source Forms）
sed -n '235,250p' LICENSE

# 4. AGPL 第 5 条的修改授权（Conveying Modified Source Versions）
sed -n '200,210p' LICENSE

# 5. AGPL 第 1 条 Corresponding Source 定义
sed -n '127,135p' LICENSE

# 6. AGPL 第 2 条：授权不可撤销（irrevocable）
sed -n '146,150p' LICENSE

# 7. AGPL 第 10 条：接收者自动获得许可
sed -n '429,435p' LICENSE

# 8. 原版二进制未改动（MD5 与安装包内一致）
md5sum Contents/x86_64-win/ANCHOR.vst3 Contents/x86_64-win/phonon.dll
# 33fa075fa66c64e96f9bfdc9b1f37842  ANCHOR.vst3
# ca119a6afd64bbe881612ee2d57c106c  phonon.dll
```

---

## 附：术语对照

| 英文 | 中文 | 说明 |
|---|---|---|
| Corresponding Source | 对应源码 | AGPL 第 1 条定义：生成、安装、运行、修改目标码所需的全部源码 |
| Convey | 分发/传递 | AGPL 第 1 条定义：任何使他人获得副本的行为 |
| Covered work | 受保护作品 | 本许可证覆盖的作品 |
| Object code form | 目标码形式 | 编译后的二进制 |
| Source code form | 源码形式 | 人类可读的源码 |
