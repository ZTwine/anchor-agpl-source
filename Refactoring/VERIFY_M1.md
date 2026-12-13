# M1 phonon 桥验证报告

**时间**：2026-12-13
**方法**：对照 IDA `sub_180402E60`（引擎初始化，640 行）+ 实测验证
**IDA 库**：`ANCHOR.vst3.i64`（实例 3d3700a68638）
**结论**：M1 的 59 项测试全部通过，与原版加载/生命周期/调用链一致；发现并复现 1 个关键陷阱（volume=1.0）；补上原冒烟测试的 1 个盲点。

---

## 一、原版 phonon 加载链（IDA 逐行确认）

| 环节 | IDA 证据 | M1 实现 | 结果 |
|---|---|---|---|
| 加载库 | 行 158 `L"phonon.dll"`；行 259 `LoadLibraryExW(..., 0x900)` | `dlopen("libphonon.so", RTLD_NOW)` | ✅ 策略一致（运行时加载，非链接期） |
| 函数表 | 行 282-370：13×`GetProcAddress`，槽 `a1+6064..6160` | `PhononLib` 13 个函数指针，`dlsym` 全取 | ✅ 13/13 符号实测齐全 |
| 缺符号处理 | 每个失败设 `"Missing SDK API: xxx"` | `load_all()` 任一失败 → `ok()=false` | ✅ |
| Context 版本 | 行 376 `v84 = 264193` | `STEAMAUDIO_VERSION = 0x40801 = 264193` | ✅ **逐位一致** |
| SIMD | 冒烟测试 AVX2；原版没显式设（默认） | `IPL_SIMDLEVEL_AVX2` | ✅ 行为一致 |

### 13 槽位逐项对照（IDA `a1+偏移`）

```
✅ +6064  ContextCreate       ✅ +6128  DirectCreate
✅ +6072  ContextRelease      ✅ +6136  DirectRelease
✅ +6080  HRTFCreate          ✅ +6144  DirectReset
✅ +6088  HRTFRelease         ✅ +6152  DirectApply
✅ +6096  BinauralCreate      ✅ +6160  AirAbsorptionCalculate
✅ +6104  BinauralRelease
✅ +6112  BinauralReset
✅ +6120  BinauralApply
```

---

## 二、资源池布局对照

| 项 | IDA | M1 | 结果 |
|---|---|---|---|
| Context | `a1+43912` | `Session::ctx_` | ✅ |
| HRTF/Binaural/Direct ×3 | `a1+43976/44000/44024`（循环 `8*v65+`） | `hrtfs_[3]/binaurals_[3]/directs_[3]` | ✅ |
| 反射 Binaural | `a1+6344`（**只有 1 槽**） | `reflection_`（单独 1 个） | ✅ |
| 空气吸收输出 | `a1+47492` | `out[3]` | ✅ |

---

## 三、⭐ 关键陷阱 D-022：volume=1.0

### 原版证据
- IDA 行 413：`v75 = 1`
- IDA 行 442-446：`iplHRTFCreate(ctx, audio, &v75, &hrtf)` —— `&v75` 是 `IPLHRTFSettings`，其 `volume` 字段 = 1.0

### 实测复现（本轮新增）
```
volume=0.0 → peakL = 0.000000  （全静音）
volume=1.0 → peakL = 0.543694  （有声）
```
**⇒ 证实 D-022：`IPLHRTFSettings{}` 零初始化后 volume=0 会静音，M1 显式设 `hs.volume = 1.0f` ✅**

### 补上冒烟测试的盲点
`test-phonon-smoke.cpp` 的 `IPLHRTFSettings{}` 没设 volume，但它的渲染检查在
`if (state == TAILCOMPLETE)` 分支里 —— 实际输出是 `tail remaining (0)`，
**峰值检查从未执行**。所以冒烟测试的 "ALL PASS" 从未验证 HRTF 是否静音。
M1 测试直接跑 apply 并断言峰值差异，补上这个盲点。

---

## 四、空气吸收：Session 走 phonon vs M0 闭式解

原版调用链（IDA `sub_180409310` 行 387/394 + `AIR_ABSORPTION.md`）：

```
source   = (0,0,0)
listener = (0, -6·log1p(max(d-1,0)), 0)
model    = 全零（type = DEFAULT）
```

M1 的 `Session::air_absorption()` 逐字复刻。
测试用 7 个距离 × 3 带与 M0 的闭式解 `d^(-6c)` 交叉验证：**全部通过（误差 < 1e-5）**。

---

## 五、生命周期与多实例

| 项 | 测试 | 结果 |
|---|---|---|
| dlopen 成功 → Context 创建 | Session::ok() / context() != null | ✅ |
| 错误路径 → ok()=false | PhononLib("no-such") | ✅ |
| RAII 逆序释放 + 双实例 | 两个 Session 先后创建析构 | ✅ 无崩溃 |
| 3 profile 独立加载 | cipic/sadie_d1/sadie_h12 | ✅ |
| 反射槽独立 | `reflection_ != binaural(0)` | ✅ |

---

## 六、验证总结

| 组 | 测试数 | 对照依据 | 状态 |
|---|---|---|---|
| 13 符号加载 | 14 | IDA 行 282-370 | ✅ |
| 错误路径 | 2 | IDA "Missing SDK API" 语义 | ✅ |
| 生命周期/RAII | 4 | 原版清理段逆序 | ✅ |
| volume 陷阱 | 4 | IDA v75=1 + 实测 0 vs 0.543694 | ✅ |
| 3 profile + 反射 | 8 | IDA 3 槽 + 单反射槽 | ✅ |
| 空气吸收交叉 | 21 | 7×3 对拍 M0 闭式解 | ✅ |
| Context 版本 | 1 | 264193 = 0x40801 | ✅ |
| **合计** | **59** | | **✅ 全过** |

**实现错误：0。发现盲点：1（冒烟测试峰值检查未执行）。**

### 构建/测试基础设施问题（本轮发现并修复）

首次 `ctest` 失败（2 个测试里 1 个），但直接运行可执行全过 —— 原因是
**ctest 在 build 目录执行，相对路径找不到 `build-phonon/...libphonon.so` 与 SOFA 文件**。
修复：`tests/CMakeLists.txt` 给两个测试设
`WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../.."`（仓库根）。
修复后 `ctest --test-dir Refactoring/build` → **2/2 通过**（2.72 s）。

> 经验：以后所有需要读仓库内资源（SOFA / WAV / dll）的测试，必须显式设工作目录。

---

## 七、与 M0 的联合状态

```
test_formulas: 118/118 ✅
test_phonon:    59/59  ✅
──────────────────────────
合计           177    全过
```

**方法论延续**：本轮同样执行「实现 → 单测 → IDA 汇编/API 对照 → 报告」闭环。
下一轮 M2（snapshot）照此执行，产出 `VERIFY_M2.md`。
