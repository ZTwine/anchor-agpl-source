# release/ — GitHub Release 资产

本目录的 `.tar.gz` **不进 git**（见 `.gitignore`），需手动上传到 GitHub Release。

> **状态（2026-12-13）**：归档已上传至 `v1.0.0` Release（220,788,019 bytes，已有下载记录），
> **本地副本已清理**。如需重建，见本文末「重新生成归档」。

## 文件

| 文件 | 大小 | 进 git | 说明 |
|---|---|---|---|
| `ANCHOR-1.0.0-IDA-database.tar.gz` | 211 MB | ❌ | IDA Pro 9.4 数据库（原始 1074 MB）—— **已上传，本地已删** |
| `SHA256SUMS` | 99 B | ✅ | 校验清单 |
| `README.md` | 本文件 | ✅ | 说明 |

## 上传步骤

### 方式一：GitHub CLI（推荐）

```bash
cd "."

# 先推代码（见根 README）
git push -u origin main

# 创建 release 并上传归档
gh release create v1.0.0 \
  release/ANCHOR-1.0.0-IDA-database.tar.gz \
  --title "ANCHOR 1.0.0 — 逆向工程与 AGPLv3 源码重建" \
  --notes-file <(cat <<'NOTES'
## 逆向成果

- **743 / 743** ANCHOR 私有函数 100% 覆盖（489,649 字节机器码）
- **759** 个伪代码文件 / **109,624** 行
- **26** 个深度解析文档 + **31** 个反汇编
- **68** 条公式经反汇编逐指令验证
- **47** 个常量精确位模式

## 本 Release 资产

`ANCHOR-1.0.0-IDA-database.tar.gz`（211 MB）— IDA Pro 9.4 分析数据库

解压到 `Contents/x86_64-win/` 后用 IDA Pro 9.4 打开 `ANCHOR.vst3.i64`，
可复核 `docs/pseudocode/` 中每条结论对应的地址。

SHA256: `5f1094d2b5325f62a3ad06c35fa75e23eebf56f2d0a6763b777074eed6b64ecf`

## 许可证

本仓库逆向成果以 **AGPL-3.0** 发布。原始二进制与许可证文件未作修改。
第三方组件（JUCE 9.0.4 / Steam Audio 4.8.1 / VST3 SDK / HRTF 数据 / 字体）
各自许可证见 `THIRD_PARTY.md`。
NOTES
)
```

### 方式二：网页上传

1. 推送代码后打开 `https://github.com/ZTwine/anchor-agpl-source/releases/new`
2. Tag 填 `v1.0.0`，标题填 `ANCHOR 1.0.0 — 逆向工程与 AGPLv3 源码重建`
3. 把 `release/ANCHOR-1.0.0-IDA-database.tar.gz` 拖进 "Attach binaries"
4. 粘贴上面的说明文字
5. 点 **Publish release**

## 校验

下载后验证：

```bash
sha256sum -c SHA256SUMS
# 预期：ANCHOR-1.0.0-IDA-database.tar.gz: OK
```

## 重新生成归档

若 IDA 数据库有更新：

```bash
cd "Contents/x86_64-win"
tar -czf ../../release/ANCHOR-1.0.0-IDA-database.tar.gz \
  ANCHOR.vst3.i64 ANCHOR.vst3.id0 ANCHOR.vst3.id1 \
  ANCHOR.vst3.id2 ANCHOR.vst3.nam ANCHOR.vst3.til 'ANCHOR.vst3.$$$'
cd ../../release && sha256sum ANCHOR-1.0.0-IDA-database.tar.gz > SHA256SUMS
```

## 归档内文件 MD5（与工作区原件一致）

| 文件 | MD5 |
|---|---|
| `ANCHOR.vst3.i64` | `d0f6fba86dd6eef04b12e40c2126bcc7` |
| `ANCHOR.vst3.id0` | `66f689d5696e86a9f387f82438004ca3` |
| `ANCHOR.vst3.id1` | `b052859798da776b22b651f0ddbcf864` |
| `ANCHOR.vst3.id2` | `20080f11d0bd81f706e5c525ad7b5cb0` |
| `ANCHOR.vst3.nam` | `fc50cdbd0aa3fa389173acf1d203abbf` |
| `ANCHOR.vst3.til` | `31b3ec65c5103adb3bfaeeee8e74c9e7` |
| `ANCHOR.vst3.$$$` | `4a7cdf3a3d1b5ae537b5401dc26698f2` |
