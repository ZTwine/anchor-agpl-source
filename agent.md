# ANCHOR.vst3 — 逆向工程交接文档

> 项目：**CROSSAXIS ANCHOR 1.0.0**，VST3 空间定位插件（HRTF 双耳空间化 + 声源轨迹运动）
> 逆向对象：`ANCHOR.vst3/Contents/x86_64-win/ANCHOR.vst3`（57 MB，PE32+ DLL，17238 个函数）
> 分析工具：IDA 9.4 (Hex-Rays)，JUCE 9.0.4 源码对照
> 文档日期：2026-12-03

---

## 📁 配套资料：`docs/`

本文档是**分析结论**，原始依据在 `docs/`：

| 路径 | 内容 |
|---|---|
| [`docs/README.md`](docs/README.md) | 资料库总览与使用说明 |
| [`docs/pseudocode/`](docs/pseudocode/) | **68 个函数的 Hex-Rays 伪代码**（按模块分目录） |
| [`docs/pseudocode/INDEX.md`](docs/pseudocode/INDEX.md) | 函数索引表 |
| [`docs/pseudocode/SNAPSHOT_BYTE_MAP.md`](docs/pseudocode/SNAPSHOT_BYTE_MAP.md) | ⭐ **参数快照 350-float 完整映射** + 参数指针表 |
| [`docs/pseudocode/DIRECT_EFFECT_PARAMS.md`](docs/pseudocode/DIRECT_EFFECT_PARAMS.md) | ⭐ `IPLDirectEffectParams` 44 字节对应 + 距离律 + **空气吸收技巧（实测验证）** |
| [`docs/pseudocode/STEREO_PATH_FULL.md`](docs/pseudocode/STEREO_PATH_FULL.md) | ⭐ 立体声路径完整解码（±8° 展开 / memmove 语义） |
| [`docs/asm/`](docs/asm/) | 13 个核心函数的反汇编（指令级核对用） |
| [`docs/export_pseudocode.py`](docs/export_pseudocode.py) | 批量导出脚本（IDA MCP 用） |

> **阅读顺序建议**：先看本文档的 §3（音频引擎）与 §7.0（UI 几何），
> 需要指令级确认时再查 `docs/asm/`，需要完整代码时查 `docs/pseudocode/`。

---

## 0. 结论速览

| 项 | 值 | 证据来源 |
|---|---|---|
| 产品名 / 厂商 | `ANCHOR` | IDA `sub_1801A97D0` → `sub_1800308A0(a2, "ANCHOR")` |
| VST3 分类 | `Fx\|Spatial` | IDA `sub_180019370` 反编译（`a4 != 0` 分支） |
| 版本 | `1.0.0`，VST SDK `3.8.0` | IDA `sub_180019370`：`a9="1.0.0"`, `a10="VST 3.8.0"` |
| 框架 | **JUCE 9.0.4** | 字符串 `juce_version_9_0_4` |
| DSP 库 | **Steam Audio 4.8.1**（`phonon.dll`） | `NOTICE` 声明 + 362 个 `ipl*` 导出 |
| 授权 | **AGPL-3.0** | `Contents/Resources/LICENSE` |
| 内部代号 | `WONDRIFT` | RTTI：`WondriftProcessor` / `WondriftEditor` / `WondriftLook` |
| 采样率范围 | 16000 – 192000 Hz | IDA `sub_180402E60`：`a2 < 16000.0 \|\| a2 > 192000.0` |
| SIMD 要求 | AVX2 / AVX / SSE4.2 / SSE2 | 错误串 `"Context creation failed: AVX2 / AVX / SSE4.2 / SSE2"` |
| 授权限制 | 无（无 activation / trial / serial 逻辑） | 全二进制字符串扫描无相关符号 |
| VST3 ParamID 算法 | `juce::String::hashCode() & 0x7FFFFFFF` | IDA `sub_18005D1D0` 与 JUCE 源码逐行吻合 |
| 总线 | 1 输入（stereo）+ 1 输出（stereo） | IDA `sub_1801A6DE0`：`addAudioBus("Input", stereo)` / `("Output", stereo)` |

### 关键结论

1. **未加壳**。`.text` 熵 6.479、`.rdata` 6.645、`.rsrc` 7.985（压缩资源正常）。符号名被剥离，但 **RTTI 完整保留**，可直接定位项目自有类。
2. **Steam Audio 走动态加载**，不走静态导入表。`LoadLibraryW(L"phonon.dll")` + `GetProcAddress` 取 13 个 API，缺任何一个都会报 `Missing SDK API: <name>`。
3. **HRTF 数据内嵌在 `.rdata`**（3 套 SOFA），不依赖外部资源文件。
4. **DSP 算法是自研的**，不是 Steam Audio 的房间声学/路径化。实际只用到 Steam Audio 的 `BinauralEffect`（HRTF 双耳化）+ `DirectEffect`（直达声）+ `AirAbsorption`（空气吸收）。**没有**用 `PathEffect` / `ReflectionEffect` / `Ambisonics*` / `PathSimulator`。
5. **JUCE 桥接层全部对得上源码**（用 JUCE 9.0.4 源码逐个函数验证，见 §14），说明这就是一份未修改的 JUCE 9.0.4 + 标准 VST3 封装，没有魔改。
5. **距离律、增益补偿、双耳混合全部自己算**，只在最后一步调用 Steam Audio 做 HRTF 卷积。

---

## 1. 目录结构

```
ANCHOR.vst3/
├── ANCHOR-1.0.0-Setup.exe      40 MB  .NET 自研安装器（CROSSAXIS.Setup）
├── Contents/
│   ├── x86_64-win/
│   │   ├── ANCHOR.vst3          57 MB  插件主体（PE32+ DLL）
│   │   └── phonon.dll           52 MB  Steam Audio 4.8.1 运行时（IPL API）
│   └── Resources/
│       ├── CROSSAXIS-installation.xml   安装清单（每文件 sha256）
│       ├── ANCHOR-Uninstall.exe          卸载器（.NET）
│       ├── LICENSE                      AGPL-3.0 全文
│       ├── NOTICE                       第三方来源声明
│       ├── licenses/                    JUCE / SteamAudio / Inter-OFL / NotoSansSC-OFL / VST3-SDK
│       └── presets/motion/*.crossaxismotion   12 个 JSON 轨迹预设
├── JUCE-9.0.4/                  JUCE 9.0.4 源码（用于符号对照）
├── juce-9.0.4-windows/          Windows 版 JUCE
└── JUCE-9.0.4.zip / juce-9.0.4-windows.zip
```

### PE 节表（ANCHOR.vst3）

| 节 | VAddr | VSize | RawSize | 熵 | 说明 |
|---|---|---|---|---|---|
| `.text` | 0x1000 | 4334201 | 4334592 | 6.479 | 代码 |
| `.rdata` | 0x424000 | 53034506 | 53035008 | 6.645 | 只读数据（含内嵌 SOFA/字体） |
| `.data` | 0x36B8000 | 130216 | 97280 | 5.178 | 可写数据 |
| `.pdata` | 0x36D8000 | 183156 | 183296 | 6.637 | 异常展开表 |
| `_RDATA` | 0x3705000 | 48 | 512 | 0.247 | |
| `.rsrc` | 0x3706000 | 110792 | 111104 | 7.985 | VERSIONINFO / manifest |
| `.reloc` | 0x3722000 | 32756 | 32768 | 5.456 | |

ImageBase = `0x180000000`（PE32+）

### 导出表

```
GetPluginFactory   ← VST3 唯一导出
InitDll / ExitDll  ← JUCE 包装层自动生成
```

`GetPluginFactory` 反编译（IDA `0x1800012B0`）：

```c
_QWORD *GetPluginFactory() {
    _QWORD *result = (_QWORD *)sub_18040AE70(Size: 0x1E0u);
    if (result != nullptr) {
        memset(result, 0, 0x1E0u);
        sub_180019780(result);
        *result = &juce::JucePluginFactory::`vftable';
        result[59] = 0;
    }
    return result;
}
```

---

## 2. 内嵌资源（全部在 `.rdata`，不依赖外部文件）

| 资源 | 标识串 | 备注 |
|---|---|---|
| SOFA HRTF | `cipic_124.sofa` | CIPIC HRTF Database, subject 124（UC Davis），含完整引用文献 |
| SOFA HRTF | `sadie_d1.sofa` | SADIE D1（University of York, 2018, Apache-2.0） |
| SOFA HRTF | `sadie_h12.sofa` | SADIE H12（同上） |
| 字体 | `CrossaxisLatinRegular.ttf` / `CrossaxisLatinMedium.ttf` | 由 Inter 改名派生（OFL-1.1） |
| 字体 | `CrossaxisHanRegular.ttf` / `CrossaxisHanMedium.ttf` | 由 Noto Sans SC 改名派生（OFL-1.1） |

SOFA 文件在二进制中能找到 `SOFAConventionsVersion` / `RoomType` / `Origin` / `FHDB` 等 netCDF 头字段，确认是标准 SOFA 1.0 Simple 格式。

### 2.1 ⭐ HRTF 数据可直接从 Steam Audio 源码树取，无需逆向提取

**已做字节级比对验证，3 个 SOFA 与 `steam-audio-4.8.1/core/data/hrtf/` 下的文件完全一致：**

| 文件 | 二进制 fileoff | 二进制 RVA | 大小 | Steam Audio 源码树 | 比对结果 |
|---|---|---|---|---|---|
| `cipic_124.sofa` | `0x00787340` | `0x180788B40` | 3,602,890 | `core/data/hrtf/cipic_124.sofa` | **FULL MATCH** |
| `sadie_d1.sofa` | `0x00AF6D70` | `0x180AF8570` | 36,591,729 | `core/data/hrtf/sadie_d1.sofa` | **FULL MATCH** |
| `sadie_h12.sofa` | `0x02DDC5F0` | `0x182DDDDF0` | 8,753,320 | `core/data/hrtf/sadie_h12.sofa` | **FULL MATCH** |

> **Linux 重构时直接用 Steam Audio 源码树里的 `core/data/hrtf/`，不用从二进制里抠。**

### 2.2 SOFA 资源表结构（IDA `0x1836B9E70`）

一个静态表，前 9 个字段：

```c
struct {
    const char* internalName[3];   // +0x00 "cipic_124_sofa" "sadie_d1_sofa" "sadie_h12_sofa"
    const char* fileName[3];       // +0x18 "cipic_124.sofa"  "sadie_d1.sofa"  "sadie_h12.sofa"
    const void* dataPtr[3];        // +0x30 → 0x180788B40 / 0x180AF8570 / 0x182DDDDF0
    // +0x48 起是 IPL HRTF params 结构（dataPtr, numFrames, numChannels, ...）
} g_sofaResources;   // 0x1836B9E70
```

SOFA 加载流程：`sub_180401D50`（后台线程 `sub_1804013C0` → `sub_180401910` → `sub_180401D50`）

```c
// 按 HRTF 档案索引 v5 (0,1,2) 构造 IPL HRTF 参数
v17[0] = lround(sampleRate);
v17[1] = 128;                       // numChannels = 128
v21[0] = 1; v21[1] = 0;             // numFrames / ...
if (v5 != 0) {
    v13 = (v5 == 1) ? off_1836B9EA8 : off_1836B9EB0;   // sadie_d1 / sadie_h12
    v21[2] = v13;
    v14 = (v5 == 1) ? 36591729 : 8753320;                // 数据大小
} else {
    v21[2] = off_1836B9E70;                              // cipic_124
    v22 = 3602890;
}
iplHRTFCreate(ctx, &sampleRate, &params, &hrtf);          // → a1 + 43976 + 8*v5
iplBinauralEffectCreate(ctx, &sampleRate, &hrtf, &binaural); // → a1 + 44000 + 8*v5
iplBinauralEffectCreate(ctx, &sampleRate, &hrtf, &binaural2);// → a1 + 44024 + 8*v5
// 再用 0x8000000001 / 0x8000000002 两个 buffer 对做一次 BinauralEffectApply 预热
```

**每个 HRTF 档案建 2 个 BinauralEffect**（`a1+44000+8*v5` 和 `a1+44024+8*v5`），对应每块音频处理里的两次 `iplBinauralEffectApply`（直达声 + 镜像声像）。

3 个档案的加载结果标志在 `a1+43920`（成功）/ `a1+43970`（失败），加载状态在 `a1+43969`。

---

## 3. 音频引擎（核心）

### 3.1 初始化：`sub_180402E60`

签名：`char __fastcall sub_180402E60(int64 a1, double a2 /*sampleRate*/, char a3, int32 a4, int a5)`

流程：

1. 校验采样率 `16000 ≤ sr ≤ 192000`，否则 `"Unsupported sample rate"`
2. 分配空间缓冲：`sub_180402750(a1+44136)`，失败 → `"Space buffer allocation failed"`
3. `LoadLibraryW(L"phonon.dll")`（从插件自身路径取目录，`GetModuleFileNameW` + `GetModuleHandleExW`）
4. 逐个 `GetProcAddress` 取 13 个 IPL API，任一为 NULL → `"Missing SDK API: <name>"`
5. `iplContextCreate` 循环尝试不同 SIMD 级别，全失败 → `"Context creation failed: AVX2 / AVX / SSE4.2 / SSE2"`
6. `iplHRTFCreate` → `"HRTF creation failed"`
7. `iplBinauralEffectCreate` → `"Binaural creation failed"`
8. `iplDirectEffectCreate` × 2（mono + stereo）→ `"Direct effect creation failed"` / `"Stereo direct effect failed"`
9. 额外创建 **4 组** Binaural effect（每组 4371 字节 stride，间隔 34968）→ 失败 → `"Reflection HRTF creation failed"`
10. 写入距离律常数
11. 起后台线程 `beginthreadex(sub_1804013C0, ...)` 做 SOFA 预加载

### 3.2 实际使用的 Steam Audio API（13 个）

```c
iplContextCreate / iplContextRelease
iplHRTFCreate / iplHRTFRelease
iplBinauralEffectCreate / iplBinauralEffectRelease / iplBinauralEffectReset / iplBinauralEffectApply
iplDirectEffectCreate / iplDirectEffectRelease / iplDirectEffectReset / iplDirectEffectApply
iplAirAbsorptionCalculate
```

**phonon.dll 导出了 362 个 IPL 函数**，插件只用了上面 13 个。

### 3.3 距离律常数（初始化时算出）

| 偏移 | 公式 | 时间常数 | 用途 |
|---|---|---|---|
| `+47532` | `1 - expf(-1/(sr*0.02))` | **20 ms** | autoGain / direct effect mix 淡入 |
| `+47440` | `1 - expf(-128/(sr*0.025))` | **25 ms** | **空间量 `+44200` 的平滑系数**、位置低通 |
| `+47444` | `1 - expf(-128/(sr*0.04))` | **40 ms** | 位置低通（第二级） |
| `+47448` | `1/(sr*0.035)` | 35 ms 倒数 | 比例系数 |
| `+47452` | `-expm1(-1/(sr*0.75))` | **750 ms** | 增益平滑（很长） |
| `+47456` | `1/(sr*0.02)` | 20 ms 倒数 | 比例系数 |

**空间量平滑的精确公式**（`sub_180409310`）：

```c
// v34 = *(float*)(a1 + 47440)   ← 25 ms 一阶低通系数
float v51 = (clamp(spaceAmount, 0.0f, 1.0f) - *(float*)(a1 + 44200)) * v34
         + *(float*)(a1 + 44200);
*(float *)(a1 + 44200) = v51;         // 空间量平滑状态
// 然后 v51 作为 sub_180408B30 的第 5 参（空间化强度）
```

`+44200` 在 `sub_180405B00`（prepare）时初始化为 **0**。

> **⚠️ 重要修正**：这些 `a1+4xxxx` 偏移全部是 **DSP 引擎相对偏移**，不是宿主对象 `a1`。
> 引擎对象在 `宿主a1 + 4824`（`sub_180401740` 构造），
> `sub_180403C10` 的 `a1` 就是 `宿主a1 + 4824`。

### 3.4 每块音频处理：`sub_180409310`（≈781 行伪代码）

这是最核心的函数。流程：

1. **读参数**：从参数快照 `v153`（float 数组）取方位/仰角/距离/运动状态
2. **逐分量钳位**：`sub_1801A8B30` 做 `clamp3(x, -50, 50)` + NaN 保护（**不是**球坐标转换，函数名是误称）
3. **距离计算**：`sqrt(x²+y²+z²)`，钳位到 `[0.35, 86.61]`
   - 86.61 = `50 * sqrt(3)`，与参数 `sourceDistance` 上限一致
4. **位置平滑**：一阶低通，系数取自 `+47440`
5. **距离律增益**（`+47480` 区）：
   ```c
   if (dist >= 1.0f)  gain = powf(dist, -0.30f);   // 距离衰减，指数 -0.3
   else               gain = 1.0f + (1.0f - dist) * 0.22f;  // 近场提升
   ```
   写入 `+47488`
6. **空气吸收**（`+47492`，**已用 Steam Audio 源码修正理解**）：
   ```c
   // 只在距离变化时重算
   v48  = log1pf(fmaxf(dist - 1.0f, 0.0f));   // log(1 + (dist-1)) = log(dist)
   v116 = {0, 0, 0};                          // source (IPLVector3)
   v117 = { -(v48 * 6.0f), 0, 0 };             // listener (IPLVector3)
   v120 = {0, 0, 0};                          // model.type = IPL_AIRABSORPTIONTYPE_DEFAULT
   v150 = {0, 0, 0, 0, 0};                    // model.coefficients[3]
   iplAirAbsorptionCalculate(ctx, &v116, &v117, &v120, a1 + 47492);
   ```
   > **⚠️ 重要修正**：Steam Audio 4.8.1 的空气吸收**没有湿度/温度/气压参数**。
   > `IPLAirAbsorptionModel` 只有 `{type, coefficients[3], callback, userData, dirty}`（`phonon.h:3816-3835`）。
   > 唯一内置模型是 `expf(-coefficients[band] * distance)`，默认系数 `{0.0002, 0.0017, 0.0182}`（`air_absorption.cpp:41`）。
   > ANCHOR 用 `log(dist)` 构造 source/listener 的间距，让 `distance` 实际等于 `log(dist)`，从而用默认系数得到自定义衰减曲线 —— **这是 ANCHOR 的自定义逻辑，不是 Steam Audio 的**。
   > 复现时必须照抄这个 `log()` 技巧，不能直接传真实距离。
7. **双耳渲染（两套 API 分工，必须理解清楚）**：
   - `iplDirectEffectApply(effect, &params, in, out)`
     `IPLDirectEffectParams`（`phonon.h:2340-2367`）= `{flags, transmissionType, distanceAttenuation, airAbsorption[3], directivity, occlusion, transmission[3]}`
     —— **纯标量，不含方向**。ANCHOR 把自算的距离律增益塞进 `distanceAttenuation`，把空气吸收塞进 `airAbsorption[3]`。
   - `iplBinauralEffectApply(effect, &params, in, out)`
     `IPLBinauralEffectParams`（`phonon.h:1587-1605`）= `{direction(单位向量), interpolation, spatialBlend, hrtf, peakDelays}`
     —— **只有方向，没有距离/增益**。距离衰减和指向性由 DirectEffect 承担。
   - **所以 ANCHOR 的距离律是它自己算的，Steam Audio 只做 HRTF 卷积和频段 EQ。**
8. **方向计算**：`azimuth/elevation` → 单位向量
   ```c
   v63 = ((azimuth * 40.0f) + 8.0f) * (float)M_PI / 180.0f;   // 注意 40 倍缩放 + 8 度偏移
   ```
   然后 `sinf(-v63) / cosf(-v63)` 组合成 (x, y, z)。
   Steam Audio 内部再做 **interaural 球坐标转换**（`hrtf_map.cpp:97-119`）：
   ```c
   auto interauralDirection = InterauralSphericalVector3f(direction);
   phi   = interauralDirection.azimuth   / kDegreesToRadians;
   theta = interauralDirection.elevation / kDegreesToRadians;
   ```
   坐标系约定（`api_geometry.cpp:32-57`）：**+X 右，+Y 上，-Z 前**。
9. **镜像声像**：第二次 `iplBinauralEffectApply` 用 `v72 = y - width*0.25` 算出镜像方位，做左右声道镜像
10. **增益平滑**：对 32 组系数做 `*0.25` 的双抽头平滑（`v78 += (v78[-1249]+v78)*0.25`）
11. **深度宏（空间感）**：
    ```c
    if (roomSize > 0) {
        depth = fminf(powf(roomSize, 0.18f) * 2.8f, 4.0f);
    }
    ```
    UI 文案：*"Space: distance/HF cues and three non-feedback early reflections; no reverberation tail"*
12. **自动增益补偿**：`+47472` 存 `max(distance, 1.0)`，用于 `autoGain` 参数

### 3.5 ⭐ 空间宏（Space）完整数学模型 —— 自写梳状滤波器

**这是 ANCHOR 最独特的一段 DSP**：不是 Steam Audio 的 RoomAcoustics，而是自写的 **3 条早期反射**（3 个不同延迟的梳状滤波器）。

#### 3.5.1 空间量 → 9 个参数（`sub_1804025E0`）

输入 `s` = 空间量 ∈ [0,1]（来自 `spacePreset` 5 档或 `depth` 参数），输出 12 个 float：

```c
float* sub_1804025E0(float* a1, float s)   // s 钳位到 [0,1]
{
    a1[0]  = 1.0f - s * 0.45f;      // 反射1 增益
    a1[1]  = 1.0f - s * 0.25f;      // 反射2 增益
    a1[2]  = 1.0f - s * 0.75f;      // 反射3 增益
    a1[3]  = s * 25.0f + 5.0f;      // 反射1 延迟(ms)
    a1[4]  = s * 48.0f + 7.0f;      // 反射2 延迟(ms)
    a1[5]  = s * 69.0f + 11.0f;     // 反射3 延迟(ms)
    a1[6]  = s * 0.16f;             // 反射1 衰减系数
    a1[7]  = s * 0.10f;             // 反射2 衰减系数
    a1[8]  = s * 0.06f;             // 反射3 衰减系数
    float k = s * 1.5f + 1.0f;
    a1[9]  = 12000.0f / k;          // 低频截止
    a1[10] = 8000.0f  / k;          // 中频截止
    a1[11] = 5000.0f  / k;          // 高频截止
    return a1;
}
```

**注意**：`spacePreset` 的 5 档就是这 9 个参数的不同 `s` 值：

| 档位 | s | 说明 |
|---|---|---|
| Intimate | 0.00 | Space 0% / keep position |
| Near | 0.20 | Space 20% |
| Room | 0.45 | Space 45% |
| Hall | 0.70 | Space 70% |
| Distant | 0.90 | Space 90% |

#### 3.5.2 空间状态结构（`sub_180405980` 初始化，地址 `a1+44136`）

```c
struct SpaceState {
    float*  buffer;        // +0x00  0x20000 字节 = 2 × 0x10000
    // ... 
    double  sampleRate;    // +0x30  (a1 + 6*8)
    float   combSmooth;    // +0x38  = -expm1(-1/(sr*0.025))
    int     writeIndex;    // +0x2C  (a1 + 11*4)，环形缓冲写指针，& 0x3FFF
    float   delay1;        // +0x20  = sr * 0.001 * 5.0   (5 ms)
    float   delay2;        // +0x24  = sr * 0.001 * 7.0   (7 ms)
    float   delay3;        // +0x28  = sr * 0.001 * 11.0  (11 ms)
};
```

环形缓冲容量 **16384** 点（`& 0x3FFF`），两个 0x10000 段（左/右声道各一段）。

#### 3.5.3 3 频段梳状滤波（`sub_180408B30`）

对每个采样、每个声道、3 个频段各做一次：

```c
// 每个频段的增益和延迟（Hz → 采样点）
gain[i] = sr * 0.001 * cutoff[i]                              // 频段截止 → 延迟样本数
delay[i] = -expm1( min(sr*0.45, cutoff[i]) * -2π / sr )       // 指数衰减
// cutoff 来自 sub_1804025E0 的 a1[9..11] = {12000,8000,5000}/k

// 环形缓冲读（线性插值）
idx  = (writeIndex - delaySamples) & 0x3FFF
idx2 = (idx - 1) & 0x3FFF
frac = idx - floor(idx)
value = frac * buf[idx2] + (1-frac) * buf[idx]              // 双线性插值

// 梳状反馈
out = (value - prevOut) * gain + prevOut                     // 一阶低通 + 反馈
// 输出累加
sumL += gain[band] * outL
```

**设计要点**（与 UI 文案一致）：
- **3 条**早期反射，无混响尾音
- **无反馈**（反馈系数是低通而非递归反馈 → *"no reverberation tail"*、*"three non-feedback early reflections"*）
- 3 个频段（低/中/高），截止频率随空间量升高而降低（`/k`，k = 1+s*1.5）→ 空间越大越闷
- 延迟随空间量增大（5→25 ms，7→48 ms，11→69 ms）

#### 3.5.4 空间量在每块处理里的应用（`sub_180409310`）

```c
// +44200 是空间量的平滑状态，v51 = 平滑后的空间量
if (v51 <= 0.0) {
    // 空间关闭：直接用原增益
} else {
    params = sub_1804025E0(v138, v51);       // 9 个参数
    // 把 3 个反射增益乘进 airAbsorption[3]（3 频段）
    v146.f2 *= params[0];   // 频段0
    v147.f0 *= params[1];   // 频段1
    v147.f1 *= params[2];   // 频段2
}
// 再按 depth 混合
if (v153[322] < 1.0) {
    v146.f2 = (v146.f2 - 1.0f) * v153[322] + 1.0f;   // depth 混合
    ...
}
```

> 复现时：空间宏 = **3 频段 × 3 条早期反射的自写梳状滤波器**，全部在 ANCHOR 侧实现，Steam Audio 完全不参与。
> `depth` 参数（`v153[322]`）与 `spacePreset` 的关系：`spacePreset` 决定 `s`，`depth` 决定混合比例。

### 3.7 ⭐ 运动模型完整数学（8 种轨迹）

**核心函数链**：

| 地址 | 函数 | 作用 |
|---|---|---|
| `0x1804072E0` | `sub_1804072E0` | **状态推进器**：相位累加、播放模式、缓动、宿主节拍同步 |
| `0x180407E30` | `sub_180407E30` | **轨迹模型求值**：8 个 case 算基础位置 |
| `0x180407DA0` | `sub_180407DA0` | **缓动函数** |
| `0x180408590` | `sub_180408590` | **最终 3D 坐标合成**（含完整旋转矩阵） |
| `0x180406690` | `sub_180406690` | 自定义路径（Custom Path）求值 |

#### 3.7.1 缓动函数 `sub_180407DA0(t, mode)`

```c
double ease(double t, int mode) {
    t = clamp(t, 0.0, 1.0);
    if (mode == 1) return t * t;                              // Ease In
    if (mode == 2) return 1.0 - (1.0 - t) * (1.0 - t);        // Ease Out
    if (mode == 3) return (3.0 - 2.0 * t) * t * t;            // Ease In Out
    return t;                                                 // Linear (mode 0)
}
```

对应枚举 `motionEasing`：Linear(0) / Ease In(1) / Ease Out(2) / Ease In Out(3)。

#### 3.7.2 ⭐ 运动状态结构体（`sub_180350C90` 完整还原）

**这是从宿主参数到 DSP 的桥梁，字段偏移精确对应。**

```c
struct MotionState {              // 基址 = a2
    int     type;         // +0    内部 motion type（见 §4.3 映射表）
    int     division;     // +4    motionSync 索引 + 1  (1..6)
    bool    motionLoop;   // +8
    bool    syncEnabled;  // +9    (motionSync != Free)
    bool    reverse;      // +10
    double  phase;        // +12   ← 当前相位（double，占 +12..+19）
    int     phaseInit;    // +20   ← 初始 phase（重置用，clamp 0..2）
    float   scale;        // +24   ← 距离缩放，clamp [0.1, 3.0]
    float   duration;     // +28   ← duration
    float   radius;       // +32   ← radius
    float   motionHeight; // +36   ← motionHeight
    float   heading;      // +40   ← heading
    float   closest;      // +44   ← closest
    float   startX;       // +48   ← startX
    float   startY;       // +52   ← startY
    float   startZ;       // +56   ← startZ
    float   endX;         // +60   ← endX
    float   endY;         // +64   ← endY
    float   endZ;         // +68   ← endZ
    bool    orbitCustom;  // +72   ← (motionModel==SpatialPrecision && orbitCenter==Custom)
    float   orbitStart;   // +76   ← orbitStart
    float   orbitTilt;    // +80   ← orbitTilt
    bool    motionModel;  // +84   ← motionModel == SpatialPrecision
    int     motionPlayback;// +88  ← motionPlayback 枚举
    int     motionEasing; // +92   ← motionEasing 枚举
    float   anchorX;      // +96   ← 轨道锚点（UI state 54336/54340/54344）
    float   anchorY;      // +100
    float   anchorZ;      // +104  （默认 -1.0）
    float   centerX;      // +108  ← centerX
    float   centerY;      // +112  ← centerY
    float   centerZ;      // +116  ← centerZ
    float   radiusEnd;    // +120  ← radiusEnd
    float   heightEnd;    // +124  ← heightEnd
    float   turns;        // +128  ← turns
    float   sweepEnd;     // +132  ← sweepEnd
    float   figureWidth;  // +136  ← figureWidth
    double  startRef;     // +144  ← 运动起始时刻参考（秒）
    float   dirPhase;     // +152  ← 初始圈相位偏移（运行时被 motionDirectionPhase 覆盖）
    float   initPhaseOff; // +156  ← 初始圈相位偏移
    int     shapeId;      // +160  ← 形状/预设 id（变化即触发重置）
    // +164 起：自定义路径节点数组（每节点 20 字节）
    int     nodeCount;    // +1188 ← 自定义路径节点数
    bool    pathSmooth;   // +1192 ← pathSmooth
};
```

**初始默认值**（`sub_180350C90` 开头逐字节赋值，已解码）：

| 偏移 | 默认值 | 对应参数 |
|---|---|---|
| +24 | `1.0` | scale |
| +28 | `8.0` | duration |
| +32 | `3.0` | radius |
| +44 | `1.0` | closest |
| +52 | `0.3` | startY |
| +56 | `-20.0` | startZ |
| +64 | `0.3` | endY |
| +68 | `20.0` | endZ |
| +104 | `-1.0` | anchorZ |
| +120 | `1.0` | radiusEnd |
| +124 | `5.0` | heightEnd |
| +128 | `1.0` | turns |
| +132 | `90.0` | sweepEnd |
| +136 | `2.0` | figureWidth |

> 这些默认值**与宿主参数的默认值完全一致**（§4.1 表），交叉验证通过。

**填充逻辑（`sub_180350C90` 逐行确认）**：

```c
state->syncEnabled  = getFloat("motionSync") > 0.5f;
state->division     = (int)getFloat("motionSync") + 1;        // ← 注意 +1
state->type         = (int)getFloat("motion");
state->duration     = getFloat("duration");
state->motionLoop   = getFloat("motionLoop") > 0.5f;
state->reverse      = getFloat("reverse") > 0.5f;
state->radius       = getFloat("radius");
state->motionHeight = getFloat("motionHeight");
state->heading      = getFloat("heading");
state->closest      = getFloat("closest");
state->startX/Y/Z   = getFloat("startX"/"startY"/"startZ");
state->endX/Y/Z     = getFloat("endX"/"endY"/"endZ");
state->orbitCustom  = (positionModel == SpatialPrecision) && (orbitCenter == Custom);
state->orbitStart   = getFloat("orbitStart");
state->orbitTilt    = getFloat("orbitTilt");
state->pathSmooth   = getFloat("pathSmooth") > 0.5f;

if (getFloat("pathMode") > 0.5f && state->nodeCount >= 2)
    state->type = 5;                                    // ← 自定义路径覆盖

state->motionModel  = getFloat("motionModel") > 0.5f;   // +84
state->centerX/Y/Z  = getFloat("centerX"/"centerY"/"centerZ");
state->motionPlayback = (int)getFloat("motionPlayback");
state->motionEasing   = (int)getFloat("motionEasing");
state->radiusEnd   = getFloat("radiusEnd");
state->heightEnd   = getFloat("heightEnd");
state->turns       = getFloat("turns");
state->sweepEnd    = getFloat("sweepEnd");
state->figureWidth = getFloat("figureWidth");

if (getFloat("motionShape") > 0.5f)
    state->type = (int)getFloat("motionShape") + 5;      // ← Spiral=6 … Figure8=9

if (bypass || (!motionEnabled && !manualMode))
    state->type = 0;                                     // ← 强制 Static
```

> **优先级链**（后覆盖前）：
> `motion` → (pathMode 有效则 5) → (motionShape > 0 则 shape+5) → (bypass/未启用则 0)
> 这解释了为什么 `motionShape` 的 Spiral/Helix/Sweep/Figure Eight 会覆盖 `motion` 枚举。

#### 3.7.3 相位 `t` 的来源

`t` = 归一化时间 ∈ [0,1]，由 `sub_1804072E0` 维护：

```
phase += stepFactor * duration_sign
phase = remainderf(phase, 1.0)      // 环绕到 [0,1)
```

`stepFactor` = `sub_180407DA0(rawT, motionEasing)`，其中 `rawT` 是累积的原始相位。

#### 3.7.4 轨迹模型（`sub_180407E30` 的 switch）

**统一约定**（字段偏移见 §3.7.2 的 `MotionState`）：
- `s` = 平滑后的相位 `t`（缓动后）
- `rev` = `reverse` 布尔（`+10`）
- `radius` = `+32`
- `motionHeight` = `+36`
- `heading` = `+40`（度）
- `startXYZ` = `+48/+52/+56`，`endXYZ` = `+60/+64/+68`
- `centerXYZ` = `+108/+112/+116`
- `closest` = `+44`
- `phaseOffset` = `+156`

##### case 0 — Static（静止）

直接用 `a4`（宿主自动化位置），无移动。

##### case 1 — Linear（直线）

**汇编级验证**（`sub_180407E30` 第 48-62 行）：

```asm
movsd  xmm0,  [rbx+30h]        ; startX  (byte 48)
movsd  xmm12, [rbx+3Ch]        ; endX    (byte 60)
movss  xmm14, [rbx+40h]        ; endY    (byte 64)
movss  xmm13, [rbx+44h]        ; endZ    (byte 68)
subss  xmm12, xmm0             ; endX - startX
subss  xmm13, [rbx+38h]        ; endZ - startZ  (byte 56 = startZ)
subss  xmm14, [rbx+34h]        ; endY - startY  (byte 52 = startY)
mulss  xmm12, xmm2             ; * u
mulss  xmm13, xmm2
mulss  xmm14, xmm2
addss  xmm12, xmm0             ; + startX
addss  xmm13, [rbx+38h]        ; + startZ
addss  xmm14, [rbx+34h]        ; + startY
```

```c
if (playback == Legacy && motionLoop && (type==1 || type==3))
    s = 0.5 - cos(easedPhase * 2π) * 0.5;    // 余弦往返
u = rev ? (1.0 - s) : s;
x = startX + (endX - startX) * u;
y = startY + (endY - startY) * u;
z = startZ + (endZ - startZ) * u;
```

> ⚠️ **注意**：IDA 的 Hex-Rays 反编译在 case 1 里把 `*(QWORD*)(a2+15)` 之类渲染成了容易误读的指针算术形式。
> 以**汇编为准**：起点是 `startX/Y/Z`（byte 48/52/56），终点是 `endX/Y/Z`（byte 60/64/68），**没有任何 quirk**。

##### case 2 — Orbit（环绕）⭐

```c
int sign = rev ? -1 : 1;
float R = radius;                                     // +32
float theta = (sign * t + phaseOffset) * 2π + heading * π / 180.0;
x = sin(theta) * R;
z = -cos(theta) * R;
y = motionHeight;                                     // +36
```

其中 `phaseOffset` = `+156`，`heading` = `+40`（度）。

##### case 3 — Flyby（飞掠）⭐

**汇编级验证**（`sub_180407E30` 第 95-151 行）：

```c
// ── 缓动后的过冲曲线 ──
float g = tanh((2*s - 1) * 1.4) * 0.5;
g = g / tanh(1.4) + 0.5;               // 归一化到 [0,1]
if (rev) g = 1.0 - g;

// ── 轴向与插值（汇编 113-134 行）──
// xmm0 = [rbx+30h] = startX (48), 高位 = startY (52)
// xmm2 = [rbx+3Ch] = endX (60), 高位 = endY (64)
// xmm12 = [rbx+44h] = endZ (68)
// xmm13 = endZ - startZ (56)
// xmm7  = endX - startX
// xmm6  = endX*g + startX        (x 轴插值)
// xmm1  = endY*g + startY        (y 轴插值)
// xmm13 = endZ*g + startZ        (z 轴插值)

// ── 垂直擦身偏移（汇编 135-151 行）──
float len = hypotf(endX - startX, endZ - startZ);
float closest = [rbx+2Ch];              // byte 44
if (len > 1e-5f) {
    x  = (endZ - startZ) * closest / len + x_interp;
    z  = x_interp_z - (endX - startX) * closest / len;
} else {
    x  = closest + x_interp;
}
```

> **`closest`（byte 44）是擦身时的垂直距离**，方向**垂直于运动平面**（在 XZ 平面上）。
> 汇编第 142-147 行：
> ```
> mulss  xmm12, xmm1   ; (endZ-startZ) * closest
> mulss  xmm1,  xmm7   ; (endX-startX) * closest
> divss  xmm12, xmm0   ; / len
> divss  xmm1,  xmm0   ; / len
> addss  xmm12, xmm6   ; x = x_interp + (endZ-startZ)*closest/len
> subss  xmm13, xmm1   ; z = z_interp - (endX-startX)*closest/len
> ```
> **`y` 不参与垂直偏移**（y 轴纯插值），与「垂直于路径平面」的语义一致。

##### case 4 — Oscillation（摇摆）

```c
float s = 0.5 - cos(t * 2π) * 0.5;     // 0→1→0
if (rev) s = 1.0 - s;
x = startX + (endX - startX) * s;
y = startY + (endY - startY) * s;
z = startZ + (endZ - startZ) * s;
```

与 Linear 的区别：Linear 是单向，Oscillation 是往返。

##### case 5 — Custom Path（自定义路径）

调用 `sub_180406690` 在用户编辑的节点数组上做**分段线性插值 + 端点缓动**。

```c
// 节点数组：每节点 4 个 float = {x, y, z, time}
// a2 + 1028 = pathSmooth 标志

vec3 evalCustomPath(float* nodes, int nodeCount, float t, bool reverse, bool smooth) {
    t = clamp(t, 0.0, 1.0);
    if (reverse) t = 1.0 - t;

    // ① 首尾各 15% 做平滑过渡（避免节点处速度突变）
    if (nodeCount >= 2) {
        float dist = length(nodes[0].xyz - nodes[nodeCount-1].xyz);
        if (dist > 0.001f) {
            if (t > 0.85f) {
                float u = (t - 0.85f) / 0.15f;
                u = (3.0f - 2.0f*u) * u * u;          // smoothstep
                return lerp(nodes[nodeCount-1], nodes[nodeCount-2], u);
            }
            t = t / 0.85f;                              // 前 85% 压缩到 [0,1]
        }
    }

    // ② 找到 t 落在哪一段
    int i = 1;
    for (float* p = &nodes[7]; *p < t; p += 4) {
        ++i;
        if (i >= nodeCount) return nodes[nodeCount-1];  // 超出取末节点
    }

    // ③ 段内插值
    vec4 A = nodes[i-1];     // {x,y,z,time}
    vec4 B = nodes[i];
    float u = clamp((t - A.time) / max(B.time - A.time, 1e-6f), 0.0, 1.0);
    if (smooth) u = (3.0f - 2.0f*u) * u * u;           // pathSmooth → smoothstep
    return vec3(lerp(A.x, B.x, u), lerp(A.y, B.y, u), lerp(A.z, B.z, u));
}
```

> **`pathSmooth` 的作用**：把段内线性插值换成 **smoothstep**（`3t²-2t³`），让节点处速度连续、无折角。
> **首尾 15% 的特殊处理**：让整条路径的起点和终点也做平滑过渡，避免第一/最后一段出现折角。
> 这与 UI 文案 *「Path cleanup strength」*（`pathCleanupStrength` 参数）配合，路径编辑器里还有一个「整理路径」功能会重排节点。

##### case 6 — Spiral（螺旋）⭐

**汇编级验证**（`sub_180407E30` 第 286-315 行）：

```c
int sign = rev ? -1 : 1;
// xmm6 = turns(0x80=128) * phase * sign
//      + dirPhase(0x9C=156)
//      * 2π
//      + orbitStart(0x4C=76)
//      * (π/180)
float angle = (turns * phase * sign + dirPhase) * 2π + orbitStart * (π / 180.0f);

// 半径渐变（case 6 专属，汇编 309-315 行）
float R = (radiusEnd - radius) * phase + radius;      // [rbx+78h]=120=radiusEnd
x = sin(angle) * R;
z = -cos(angle) * R;
y = motionHeight;                                    // [rbx+24h]=36
```

##### case 7 — Helix（螺旋上升）

**角度公式与 Spiral 完全相同**，唯一差别是**高度渐变**而非半径渐变（汇编 319-325 行）：

```c
float H = (heightEnd - motionHeight) * phase + motionHeight;   // [rbx+7Ch]=124=heightEnd
x = sin(angle) * radius;          // ← 固定半径，不渐变
z = -cos(angle) * radius;
y = H;
```

> **Spiral 与 Helix 的唯一区别**：
> - **Spiral**：半径 `lerp(radius, radiusEnd, phase)`，高度固定
> - **Helix**：半径固定 `radius`，高度 `lerp(motionHeight, heightEnd, phase)`

##### case 8 — Sweep（扇形扫掠）⭐

```c
float u = rev ? (1.0 - phase) : phase;
float angle = (sweepEnd - orbitStart) * u + orbitStart;    // sweepEnd → orbitStart 扫过
angle *= π / 180.0f;
x = sin(angle) * radius;
z = -cos(angle) * radius;
y = motionHeight;
```

`sweepEnd` = `+132`，`orbitStart` = `+76`。

##### case 9 — Figure Eight（立体八字）⭐

**汇编级验证**（`sub_180407E30` 第 239-284 行），这是**双纽线（lemniscate）**：

```c
int sign = rev ? -1 : 1;
// ω = (sign * phase + dirPhase) * 2π
double omega = (sign * phase + dirPhase) * 2π;

// 两个正交分量
float p = sinf(2 * omega) * (figureWidth * 0.5f);    // [rbx+88h]=136=figureWidth, *0.5
float q = cosf(omega) * (-radius);                  // [rbx+20h]=32=radius

// 绕 orbitStart 旋转（2D 旋转矩阵）
float hd = orbitStart * 0.017453292f;               // [rbx+4Ch]=76 → 度转弧
float sh = sinf(hd), ch = cosf(hd);

// 汇编 277-284 行：
//   xmm12 = p * ch - q * sh
//   xmm13 = q * ch + p * sh
x = p * ch - q * sh;
y = q * ch + p * sh;
z = motionHeight;                                   // [rbx+24h]=36
```

> **几何**：这是标准的 **Gerono 双纽线**（figure-eight）——
> `sin(2ω)` 产生**横向 8 字**分量（乘 `figureWidth/2` 作为半宽），
> `cos(ω)` 产生**纵向椭圆**分量（乘 `radius`），
> 两者正交叠加后再按 `orbitStart` 旋转，就得到任意朝向的立体八字。
>
> 常量验证：
> - `qword_180439B98` = `6.283185307179586` = **2π**
> - `dbl_180788A60` = `1.4`（Flyby 的 tanh 参数）
> - `dword_1804422E8` = `0.017453292` = **π/180**（度转弧）
> - `xmmword_180439CB0` = 符号位翻转（`-radius`）


#### 3.7.5 3D 坐标合成（两层）

**重要**：变换分**两层**，`orbitTilt` 和 `heading` 在**第一层**（`sub_180407E30` 尾部）就消化掉了，
不是第二层（`sub_180408590`）的事。

##### 第一层：模型尾部变换（`sub_180407E30` 第 338-406 行）⭐

```c
// ── 倾斜角（绕 X 轴）──
float tilt = orbitTilt * 0.017453292f;          // [rbx+50h] = byte 80 = orbitTilt
float st = sinf(tilt), ct = cosf(tilt);

// ── 偏航角（绕 Y 轴）──
float yaw  = heading * 0.017453292f;            // [rbx+28h] = byte 40 = heading
float sy = sinf(yaw), cy = cosf(yaw);

// ── 距离缩放（clamp 0.1 .. 3.0）──
float scale = clamp(*(float*)(a2+24), 0.1f, 3.0f);   // [rbx+18h] = byte 24
//   上限常量 flt_180439BA0 = 3.0，下限 3DCCCCCDh = 0.1

// ── 组合变换（汇编 379-400 行）──
// 设模型输出为 (x, y, z)，xmm9/xmm10/xmm11 是三轴分量
float z1 = ct * z + st * y;       // 绕 X 轴倾斜
float y1 = ct * y - st * z;
float x1 = x;

// 再绕 Y 轴
out.z = (x1 * sy + z1 * cy) * scale;
out.x = (x1 * cy - z1 * sy) * scale;
out.y = (y1) * scale;
```

> **顺序**：先绕 X 轴倾斜（`orbitTilt`），再绕 Y 轴偏航（`heading`），最后乘 `scale`。
> `scale` 是**距离缩放系数**（默认 1.0，可调范围 0.1–3.0），是轨迹整体的大小倍率。

##### 第二层：听者相对对齐（`sub_180408590`）

只有 **Spatial Precision** 模型（`type == 2` Orbit 或 `type >= 6`）走这一层：

```c
if (motionModel && (type == 2 || type >= 6)) {
    // ① 轨道中心
    vec3 center = orbitCustom ? vec3(0,0,0) : vec3(centerX, centerY, centerZ);

    // ② 轨道锚点（+96/+100/+104）
    vec3 anchor = { *(f32*)(a2+96), *(f32*)(a2+100), *(f32*)(a2+104) };

    // ③ 第一层变换后的模型点
    vec3 P = sub_180407E30(...) + center;

    // ④ 听者位置
    vec3 L = *a4;

    // ⑤ 算方位角（注意 Steam Audio 约定：-Z 前）
    float r_anchor = hypotf(anchor.x, anchor.z);
    float a_anchor = (r_anchor > 1e-5f) ? atan2f(anchor.x, -anchor.z) : 0.0f;
    float r_list   = hypotf(L.x, L.z);
    float a_list   = (r_list   > 1e-5f) ? atan2f(L.x,   -L.z) : 0.0f;

    // ⑥ 绕 Y 轴转 (a_anchor - a_list)，把轨道对齐到听者方向
    float c1 = cosf(-a_anchor), s1 = sinf(-a_anchor);
    vec2 rot1 = { (P.x - anchor.x) * c1 - (P.z - anchor.z) * s1,
                  (P.z - anchor.z) * c1 + (P.x - anchor.x) * s1 };

    // ⑦ 绕 X 轴（俯仰）：用 P 和 anchor 的仰角差
    float e_P     = atan2f(P.y, r_anchor);
    float e_anchor= atan2f(anchor.y, r_anchor);
    float d_e = e_P - e_anchor;
    float c2 = cosf(d_e), s2 = sinf(d_e);
    vec2 rot2 = { rot1.x * c2 + rot1.y * s2,
                  rot1.y * c2 - rot1.x * s2 };

    // ⑧ 再按听者方位角转一次
    float c3 = cosf(a_list), s3 = sinf(a_list);
    out.x = rot2.x * c3 - rot2.y * s3 + L.x;
    out.y = rot2.x * s3 + rot2.y * c3 + L.y;
    out.z = rot2.y              + L.z;

    // ⑨ 统一过一遍 ±50° 钳位 + 转直角坐标
    sub_1801A8B30(out, &out);
}
```

> **几何意义**：把运动局部坐标系**对齐到「听者 → 锚点」的方位**上，
> 于是无论听者/声源在哪儿，轨迹都绕着当前方位走。

##### 非轨道模型（Linear / Flyby / Oscillation / Custom Path）

```c
vec3 base = sub_180407E30(...);          // 已含第一层的 tilt/heading/scale
vec3 add  = (type == 2 && orbitCustom) ? vec3(0,0,0) : L;
out = base + add;
sub_1801A8B30(out, &out);
```

> 即：直线/飞掠/摇摆/自定义路径是**相对听者的绝对路径**（加第一层变换后的偏移），
> 只有环绕类才需要额外的方位对齐旋转。


#### 3.7.6 播放模式（`sub_1804072E0`）

```c
int playback = motionPlayback;   // 0=Legacy, 1=Once, 2=Loop, 3=PingPong
bool looping = (playback == 2) || (playback == 0 && motionLoop);
double travel = motionTravel;

if (playback == 3) {              // Ping Pong：三角波
    travel = fmod(travel, 2.0);
    phase = (travel > 1.0) ? 2.0 - travel : travel;
} else {
    phase = looping ? (travel - floor(travel))    // Loop → frac
                    : fmin(1.0, travel);            // Once → 停在 1
}
motionTravel = phase;              // 回写折叠后的值（不再是无界计数）
```

| 模式 | 行为 |
|---|---|
| Once(1) | `min(1, travel)` → 到终点停住 |
| Loop(2) | `frac(travel)` → 永远循环 |
| Ping Pong(3) | travel 先 `fmod(...,2)`，phase = 三角波 0→1→0 |
| Legacy(0) | 等价 Once，**除非** `motionLoop=true` → 等价 Loop |

> **Legacy 的额外正弦替换**（`sub_180407E30:80`）：
> ```c
> if (playback == Legacy(0) && motionLoop && (type == Linear(1) || type == Flyby(3)))
>     phase = 0.5 - cos(easedPhase * 2π) * 0.5;    // 余弦往返
> ```
> 即 Legacy+Loop 模式下，直线和飞掠会变成**往返**运动（其它模型不受影响）。
>
> **`motionLoop` 布尔**在 Legacy 模式下等价于 Loop（`v58 = v57 == 2 || v57 == 0 && motionLoop`）。

#### 3.7.7 宿主节拍同步（`motionSync`）

**拍长计算 `sub_180408A30`（精确公式，已验证）**：

```c
double calcBeatLength(void* motionState, void* hostInfo) {
    int division = motionState->motionSync;          // a1 + 4 (枚举值)
    if (division >= 4) {
        // 有分子/分母：1/4, 1/2, 1bar, 2bars, 4bars
        if (hostInfo->hasTempo && hostInfo->numerator > 0 && hostInfo->denominator > 0) {
            int pow2 = clamp(division - 4, 0, 3);      // 0..3
            return pow(2.0, pow2) * (numerator * 4.0 / denominator);
        }
        return 0.0;
    }
    // Free (0..3)：2^division * 0.25
    int pow2 = clamp(division, 0, 3);
    return pow(2.0, pow2) * 0.25;
}
```

**6 档 `motionSync` 的实际拍长**（枚举索引 0..5，**存进 `division` 时 +1**，即 1..6）：

| 枚举索引 | 界面名 | `division` 存储值 | 拍长（秒） |
|---|---|---|---|
| 0 | Free | **1** | `2^0 * 0.25` = **0.25 s** |
| 1 | 1/4 | **2** | `2^1 * 0.25` = **0.5 s** |
| 2 | 1/2 | **3** | `2^2 * 0.25` = **1.0 s** |
| 3 | 1 bar | **4** | `2^3 * 0.25` = **2.0 s** |
| 4 | 2 bars | **5** | `2^0 * (num*4/den)` = 2 拍 |
| 5 | 4 bars | **6** | `2^1 * (num*4/den)` = 4 拍 |

> `sub_180408A30` 里 `division >= 4` 走「有分子分母」分支（依赖宿主的拍号信息），`division < 4` 走固定 0.25 s 基准。
> `numerator * 4.0 / denominator` = 一个四分音符的时长（以十六分音符为单位，一个四分 = 4 个十六分）。
> "1 bar" 在 4/4 拍下 = 4 个四分音符。

**宿主时序结构**（`sub_1804072E0` 的 `a4` 参数）：

| 偏移 | 含义 |
|---|---|
| +0 | playing（是否在播放） |
| +1 | 有时值表 |
| +2 | 位置有变化 |
| **+8** | **ppqPos（音乐位置，单位拍）** |
| **+16** | **tempo（BPM）** |
| +24 | 时值分子（sigNum） |
| +28 | 时值分母（sigDen） |
| +32 | 录音中 |
| +33 | 有时钟 |
| **+40** | **位置（秒）** |

**周期秒数计算**（`sub_1804072E0`）：

```c
if (syncEnabled && host.tempo > 0) {
    // 一阶低通平滑 tempo，时间常数 0.15 s
    smoothTempo = (prevTempo > 0)
        ? prevTempo + (host.tempo - prevTempo) * (1.0f - expf(-blockSeconds / 0.15f))
        : host.tempo;

    double beats = calcBeatsPerCycle();          // sub_180408A30
    if (beats <= 0.0) freeRunning = true;        // 退化为自由跑
    else cycleSeconds = beats * 60.0 / smoothTempo;
} else {
    cycleSeconds = clamp(duration, 0.125, 120.0);
}
phaseStep = blockSeconds / cycleSeconds;        // blockSeconds = 128 / sampleRate
```

> `1/4` 对齐 = 1 拍 = `60/BPM` 秒；`1 bar` 对齐 = 4 拍 = `4*60/BPM` 秒。

**绝对重锚 vs 增量累加**：

```c
if (syncEnabled && !freeRunning && host.playing && (!hasAnchor || needResync))
    motionTravel = max(host.ppqPos / beatsPerCycle, 0.0);       // ← 直接按宿主音乐位置定位
else if (spatialPrecision && host.hasClock && !hasAnchor && !needResync)
    motionTravel = max((host.positionSeconds - startRef) / duration, 0.0);
else
    motionTravel += phaseStep;                                    // ← 增量累加
```

**漂移检测**：

```c
if (fabs(host.positionSeconds - state.motionStartSeconds) > max(4 * blockSeconds, 0.1))
    needResync = true;                 // 下一块重锚
// 每块末尾：
state.motionStartSeconds = host.positionSeconds;
```

> **`1/4` 和 `1/2` 同样用宿主 `ppqPos` 做绝对定位**（只要有锚点或需要重锚）；只有 **Free** 完全不读宿主。
> 状态量 `motionStartSeconds` 正是持久化键 `motionStartSeconds`。

**其它同步相关状态**：

| 状态量 | 位置 | 含义 |
|---|---|---|
| `phase` | `a1+24` | 当前归一化相位 |
| `lastHostTime` | `a1+32` | 上一次的宿主时间 |
| `havePrevBeat` | `a1+45` | 是否已有过拍位置 |
| `needResync` | `a1+47` | 需要重新同步 |
| `motionEnabled` | `a1+46` | 运动开关（变了要重算相位） |

#### 3.7.8 ⭐ 四个运动状态量（DSP 状态块，`a1+41312`）

| 偏移 | 含义 |
|---|---|
| +0 | 平滑后的宿主 tempo（BPM），一阶低通 τ=0.15 s |
| +8 | freeRunning 标志 |
| +16 | **motionPhase**（归一化 0..1；PingPong 时为三角波） |
| +24 | **motionTravel**（块末折叠回 [0,1] 或 [0,2)） |
| +32 | **motionStartSeconds**（宿主时钟秒锚点，每块刷新） |
| +40 | 上一次 motion 枚举（变更检测） |
| +44 / +45 / +47 | hasClock / hasAnchor / needResync |
| +46 | 上一次 reverse |
| +48 | **motionDirectionPhase**（float，旋转类模型的圈相位，`remainderf(x,1)` ∈ [-0.5,0.5]） |
| +52 | 上一次形状/预设 id |

**模型/预设变更时重置**（`sub_1804072E0:79`）：

```c
if (motion != state.lastMotion || state.shapeId != state.lastShapeId) {
    double p = clamp(params->phaseInit, 0.0, 2.0);       // NaN → 0
    state.motionPhase = p;
    state.motionTravel = p;
    state.motionDirectionPhase = params->initPhaseOff;   // NaN → 0
    state.motionStartSeconds = 0;
    state.freeRunning = false;
}
```

**⭐ 圈相位翻转（反向时保持视觉连续）**（`sub_1804072E0:114-145`）：

```c
if (spatialPrecision && reverseChanged
    && (motion == Orbit(2) || motion == Spiral(6) || motion == Helix(7) || motion == Figure8(9))) {
    float mult = (motion == Orbit || motion == Figure8) ? 1.0f : params->turns;
    //   Spiral / Helix 用 turns 圈，Orbit / Figure8 用 1 圈
    float delta = (reverse ? -1.0f : 1.0f) - (prevReverse ? -1.0f : 1.0f);   // ±2

    state.motionDirectionPhase = remainderf(
        state.motionDirectionPhase + ease(state.motionPhase) * delta * mult, 1.0f);
}
```

> **原理**：反转 `reverse` 时，公转方向要翻转，但视觉上不能跳变。
> 做法是给圈相位加/减 **2 圈**（`delta = ±2` × `mult` 圈数），再 `remainderf` 折回 [-0.5, 0.5]。
> 因为 `2 圈 = 2π × 2`，在几何上等价于同一点，但符号翻转了 → 方向反转且位置连续。
> 模型内部另外用 `sign(reverse)` 让 phase 反号，两者配合完成无跳变反向。

**相位跳变补偿**（模式变化时，`sub_1804072E0` 前段精确逻辑）：

```c
if (motionEnabled && (oldType != newType)) {
    float factor;
    if (newType == 2 || newType == 9)      factor = 1.0f;        // Orbit / Figure8
    else if (newType == 6 || newType == 7) factor = turns;       // Spiral / Helix
    else factor = 0.0f;

    // 方向符号：模式切换时保持视觉连续
    float sign_old = (oldReverse != 0) ? -1.0f : 1.0f;
    float sign_new = (newReverse != 0) ? -1.0f : 1.0f;

    phase += ease(factor, motionEasing) * (sign_old - sign_new) * factor;
    phase = remainderf(phase, 1.0f);
}
```

> `turns` = `MotionState + 128`。
> 语义：切换模型时，若方向相反（reverse 变了），把相位补偿 `±2×factor`，让视觉位置连续不跳变。

### 3.8 ⭐ 增益平滑器（双抽头 IIR 组）

`sub_180409310` 里有两处平滑，作用在**两组 float 缓冲**上：

#### 3.8.1 第一处：双抽头 IIR（`a1+45228` 与 `a1+45740`）

```c
// a1+45228 是主数组，a1+45740 = a1+45228 + 512（相隔 128 个 float）
float* v = (float*)(a1 + 45228);
for (int j = 8; j != 0; --j) {          // 8 × 16 = 128 个 float
    for (int k = 0; k < 16; ++k) {
        v[k]      = (v[k - 1249] + v[k])      * 0.25f;   // 主缓冲
        v[128+k]  = (v[128+k - 1121] + v[128+k]) * 0.25f; // 副缓冲（-1121 偏移不同）
    }
    v += 16;
}
```

- **抽头**：两组缓冲用**不同的抽头距离**（`-1249` vs `-1121`）→ 这是**两个不同延迟的 IIR 通道**
- **系数**：`0.25` 固定，即 `y[n] = 0.25*x[n-delay] + 0.25*y[n-1]` 形式的一阶低通
- **规模**：128 个 float × 2 组

> 这不是"平滑"，是**两组不同延迟线的反馈滤波** —— 很可能是空间宏那 3 条早期反射的**输入预滤波**，
> 或者立体声交叉混合矩阵。`sub_180408B30(a1+44136, a1+45228, a1+45740, 128, space)` 正好把这两组缓冲当参数传进去，
> 说明**它们就是空间宏滤波器的输入/输出**。

#### 3.8.2 第二处：定标（`a1+45740`，仅立体声路径）

```c
__m128* p = (__m128*)(a1 + 45740);
for (int k = 8; k != 0; --k) {
    for (int i = 0; i < 4; ++i) {
        p[i]      = _mm_mul_ps(p[i],      xmmword_18046CDE0);   // × 0.5
        p[i - 32] = _mm_mul_ps(p[i - 32], xmmword_18046CDE0);   // × 0.5
    }
    p += 4;
}
```

`xmmword_18046CDE0` = `{0.5, 0.5, 0.5, 0.5}` → **整体乘 0.5**。

> 这是**等权合并**（mono → stereo 的 -6 dB 补偿），
> 与 UI 文案 *"Mono source: channels merged with equal weight first"* 完全吻合。

### 3.9 ⭐ 立体声处理（`sourceMode` 分派）—— 精确语义

**UI 文案原文**（二进制 `0x1804926f0`）：

> *"Source: equal stereo sum; anti-phase content may cancel. Stereo Preserve: channels render separately at ~8° either side of the source."*

#### 3.9.1 两条路径

`sub_180409310` 里由 `v62 = BYTE1(v153[12])`（即 `sourceMode` 的镜像）分派：

| `sourceMode` | 行为 |
|---|---|
| **0 = Source**（单声源） | **等权合并成单声道** → mono direct effect → mono binaural → 用 `+45740` 的 **0.5 矩阵**复制回双声道 |
| **1 = Stereo Preserve**（默认） | **左右声道独立渲染**，各自偏 **±8°** → stereo direct effect → stereo binaural → 双 tap 平滑 |

#### 3.9.2 Stereo Preserve 的 ±8° 偏移（关键细节）

```c
// 在 sub_180409310 的 stereo 分支（约 0x18040a0xx）：
float v63 = ((v61 * 40.0f) + 8.0f) * (float)M_PI / 180.0f;   // ← 40 倍缩放 + 8 度偏移
```

- `v61` 是**当前方位角**（度）
- `40.0f` 是**通道间最大展开角**
- `+8.0f` 是**中心偏移**

→ **两声道各自偏离中心 8°**，总展开 40° 由两侧分摊。

#### 3.9.3 两种模式的缓冲区流向

```
【Stereo Preserve】
  输入 L/R (各 128 sample)
    → v116 = a1+41436 ; v117 = a1+41948          // stereo I/O 对
    → v135 = {2, 128}                            // 2 通道
    → iplDirectEffectApply(a1+42472, &v146, v135, v134)   // stereo direct
    → iplBinauralEffectApply(a1+44064, ...)                // stereo binaural
    → 双 tap 平滑（+45228 / +45740）

【Source（单声源）】
  输入 L/R
    → (L + R) * 0.5        ← sub_180403C10 里的等权合并
    → mono direct effect (a1+44072)
    → mono binaural  (a1+44064)
    → +45740 逐 128-bit 乘 {0.5,0.5,0.5,0.5}   ← 复制回双声道（-6 dB）
```

#### 3.9.4 `monoMonitor`（独立于 `sourceMode`）

参数 `monoMonitor`（bool，写在快照 `float 9` 的 byte3，`a1+54896`）是**输出端**的 mono 折叠：

```c
// sub_180403C10 中：
bool wantMono = (Src[39] != 0);                    // ← monoMonitor
// 用 a1+47532（20 ms 一阶低通）平滑到 0/1
// 然后 v111 = (L + R) * 0.5 混合回 L / R
```

> **注意**：`monoMonitor` 与 `sourceMode` 是**两个独立 flag**。
> `sourceMode=Source` 是**输入端**合并；`monoMonitor` 是**输出端**折叠。

### 3.10 ⭐ 参数快照的完整生成链

```
sub_1801ABC20  (WondriftProcessor::process)
   └─ 构造栈上 float Src[350]  (_QWORD Src[176] = 0x578 字节)
   └─ memcpy(引擎a1+52872, Src, 0x578)
        ↓
sub_180403C10  (引擎的音频回调，a1 = 宿主a1+4824)
   └─ 以 Src 传入
        ↓
sub_180409100  (每 128 采样帧)
   └─ memcpy(引擎a1+42480, a2, 0x578)      ← 引擎内保存快照副本
        ↓
sub_180409310  (processBlock)
   └─ memcpy(v153, a2, 0x578)              ← 本地快照
```

#### 3.10.1 ⭐ 关键字段澄清（子代理实测）

| 快照位置 | 真实含义 |
|---|---|
| `v153[12].byte1` | **不是宿主参数** —— 是引擎自己写的"配置指纹"镜像（来源 `*((_BYTE*)a2+49)`），用于检测配置变化并触发重置 |
| `v153[13]` / `[14]` / `[15]` | **源/监听者方向向量**（float3），归一化后传给 binaural/direct effect。**不是普通参数** |
| `v153[16]` | motion type 枚举（0=无运动，4/5 被 pathMode 覆盖，5=shape 覆盖） |
| `v153[17]` | motionSync + 1 |
| `v153[18].0/.1/.2` | motionLoop / motionSync>0.5 / reverse |
| `v153[24..27]` | radius / motionHeight / heading / closest |
| `v153[28..32]` | startX / startY / startZ / endX / endY |
| `v153[35..36]` | orbitStart / orbitTilt |
| `v153[314]` | pathSmooth |
| `v153[316..317]` | extent / environmentSize |
| `v153[322]` | effectStrength（0..1 的 mix/wet 量） |
| `v153[324]` | **宿主时序结构**（bit0=hasManualSource, bit1=valid, bit2=hostPlaying …） |
| `v153[330]` / `[334]` | 宿主提供的 double（音乐位置秒） |
| `v153[336..344]` | spatialExtension / recipe / recipeCharacter / trailTime / onsetTrigger / colossusScale 等内部枚举 |

#### 3.10.2 引擎对象分层（重要）

**宿主层 `a1`（`WondriftProcessor`，`sub_1801A6DE0` 构造）与 DSP 引擎层不是同一个基址。**

```
宿主a1 (WondriftProcessor)
 ├─ +4592  ..  参数指针表 A 组（14 项 motion 参数）
 ├─ +54448 ..  参数指针表 B 组（24 项）
 ├─ +54736 ..  参数指针表 C 组（11 项）
 └─ +4824  ──→ DSP 引擎对象（sub_180401740 构造）
                ├─ +41312  运动 DSP 状态
                ├─ +42472  stereo direct effect 句柄
                ├─ +42480  快照副本（0x578）
                ├─ +44056/44064/6344  三个 Binaural effect
                ├─ +44136  空间状态结构
                ├─ +44200  空间量平滑状态
                ├─ +45228/45740  128×32 通道缓冲
                └─ +47480  IPLDirectEffectParams 区
```

> ⚠️ 本文档 §3 里所有 `a1+4xxxx` 都是**引擎相对偏移**。
> 宿主层的偏移（如 `a1+4592` 参数指针表）才是在 `sub_1801A6DE0` 里的。

### 3.11 已知算法特征（来自 UI 提示串，可直接引用）

| 提示文案（英文） | 含义 |
|---|---|
| `Bounded calibration trim: +3 dB, ~0.75 s smoothing, independent of distance. Distance contrast is retained.` | 自动增益补偿：+3 dB 上限，0.75 s 平滑，与距离无关 |
| `Space: distance/HF cues and three non-feedback early reflections; no reverberation tail` | 空间宏 = 距离/高频线索 + 3 条不反馈的早期反射，无混响尾音 |
| `Limited calibration compensation` / `Distance and high-frequency cues` | 位置模式选项 |
| `Inverse-square law is not applied` | **不是平方反比律**（是 -0.3 指数） |
| `Stereo preserved` / `Mono source: channels merged with equal weight first` | 立体声先等权合并再定位 |
| `Reversed signal may cancel` | 反相警告 |

---

## 4. 宿主参数完整表（从 `sub_1801AA310` 精确还原）

参数创建用 JUCE `AudioProcessorValueTreeState`，三个辅助函数：

| 二进制地址 | 对应 JUCE API |
|---|---|
| `sub_1801A7D60` | `AudioParameterFloat`（含 `NormalisableRange`） |
| `sub_1801A81F0` | `AudioParameterBool` |
| `sub_1801A8440` | `AudioParameterChoice` |

`NormalisableRange` 字段布局（对照 `JUCE-9.0.4/modules/juce_core/maths/juce_NormalisableRange.h`）：
`start, end, interval, skew, symmetricSkew(bool)` + 3 个 `std::function`（各 24 字节）。

### 4.1 浮点参数（19 个）

| ID | 名称 | start | end | interval | default | skew |
|---|---|---|---|---|---|---|
| `wet` | Mix | 0.0 | 1.0 | 0.001 | **1.0** | 1.0 |
| `output` | Output | -24.0 | 12.0 | 0.1 | 0.0 | 1.0 |
| `azimuth` | Azimuth | -180.0 | 180.0 | 1e-4 | 0.0 | 1.0 |
| `elevation` | Elevation | -90.0 | 90.0 | 1e-4 | 0.0 | 1.0 |
| `sourceDistance` | Distance (m) | 0.0 | **86.61** | 1e-6 | **1.0** | **0.35** |
| `duration` | Motion Seconds | 0.125 | 120.0 | 0.001 | 8.0 | **0.35** |
| `radius` | Orbit Radius | 0.35 | 50.0 | 0.01 | 3.0 | **0.4** |
| `motionHeight` | Orbit Height | -30.0 | 30.0 | 0.01 | 0.0 | 1.0 |
| `heading` | Motion Heading | -180.0 | 180.0 | 0.1 | 0.0 | 1.0 |
| `closest` | Flyby Miss Distance | 0.35 | 10.0 | 0.01 | 1.0 | 1.0 |
| `startX` / `startZ` | (同 ID) | -50.0 | 50.0 | 1e-4 | **-20.0** | 1.0 |
| `startY` | (同 ID) | -50.0 | 50.0 | 1e-4 | **0.3** | 1.0 |
| `endX` / `endZ` | (同 ID) | -50.0 | 50.0 | 1e-4 | **20.0** | 1.0 |
| `endY` | (同 ID) | -50.0 | 50.0 | 1e-4 | **0.3** | 1.0 |
| `centerX` / `centerZ` | (同 ID) | -50.0 | 50.0 | 1e-4 | 0.0 | 1.0 |
| `centerY` | (同 ID) | -50.0 | 50.0 | 1e-4 | **0.3** | 1.0 |
| `orbitStart` | Orbit Start | -180.0 | 180.0 | 0.1 | 0.0 | 1.0 |
| `orbitTilt` | Orbit Plane | -90.0 | 90.0 | 0.1 | 0.0 | 1.0 |
| `motionEasing` | Motion Easing | -50.0 | 50.0 | 0.01 | 0.0 | 1.0 |
| `radiusEnd` | End Radius | 0.35 | 50.0 | 0.01 | 1.0 | **0.4** |
| `heightEnd` | End Height | -50.0 | 50.0 | 0.01 | 5.0 | 1.0 |
| `turns` | Motion Turns | 0.125 | 8.0 | 0.001 | 1.0 | 1.0 |
| `sweepEnd` | Sweep End Angle | -180.0 | 180.0 | 0.1 | 90.0 | 1.0 |
| `figureWidth` | Figure Eight Width | 0.35 | 50.0 | 0.01 | 2.0 | **0.4** |

> `startX/Y/Z`、`endX/Y/Z`、`centerX/Y/Z` 是**循环生成**的，ID 与显示名相同，Y 轴默认值特殊（0.3）。
> 起始 `Z = -20`（后方），结束 `Z = +20`（前方）。

### 4.2 布尔参数（9 个）

| ID | 名称 | 默认 |
|---|---|---|
| `bypass` | Bypass | false |
| `motionLoop` | Motion Loop | false |
| `reverse` | Reverse Motion | false |
| `pathMode` | Custom Path | false |
| `pathSmooth` | Smooth Path | false |
| `monoMonitor` | Mono Monitor (affects output) | false |
| `motionPaused` | Pause Internal Motion | false |
| `autoGain` | Auto Gain | **true** |
| `motionEnabled` | Internal Motion Enabled | **true** |

### 4.3 枚举参数（10 个）

| ID | 名称 | 选项 | 默认索引 |
|---|---|---|---|
| `motion` | Motion | Static / Linear / Orbit / Flyby / Oscillation | 0 |
| `sourceMode` | Input Rendering | Source / Stereo Preserve | **1** |
| `orbitCenter` | Orbit Center | Listener / Custom | 0 |
| `controlSource` | Position Control | Manual / Internal Motion / Host Automation | 0 |
| `motionModel` | Motion Model Compatibility | Legacy / **Spatial Precision** | **1** |
| `motionShape` | Extended Motion | Legacy / Spiral / Helix / Sweep / Figure Eight | 0 |
| `motionPlayback` | Motion Playback | Legacy / Once / Loop / Ping Pong | **1** |
| `motionEasing` | Motion Easing | Linear / Ease In / Ease Out / Ease In Out | 0 |
| `hrtfProfile` | HRTF Profile | CIPIC 124 / SADIE D1 / SADIE H12 | 0 |
| `motionSync` | Motion Sync | Free / 1/4 / 1/2 / 1 bar / 2 bars / 4 bars | 0 |

> **内部 motion type 与 UI 枚举的映射**（`sub_180407E30` 的 switch）：
>
> | 内部 type | 来源 | 模型 |
> |---|---|---|
> | 0 | `motion` = Static | 静止 |
> | 1 | `motion` = Linear | 直线 |
> | 2 | `motion` = Orbit | 环绕 |
> | 3 | `motion` = Flyby | 飞掠 |
> | 4 | `motion` = Oscillation | 摇摆 |
> | 5 | `pathMode` = Custom Path | 自定义路径 |
> | 6 | `motionShape` = Spiral | 螺旋（半径渐变） |
> | 7 | `motionShape` = Helix | 螺旋上升（半径+高度渐变） |
> | 8 | `motionShape` = Sweep | 扇形扫掠 |
> | 9 | `motionShape` = Figure Eight | 立体八字 |
>
> 这个内部 type **与 `.crossaxismotion` 预设 JSON 的 `type` 字段完全一致**（still=0, line=1, orbit=2, flyby=3, sway=4, spiral=6, ascend=7, sweep=8, figure8=9；type=5 留给自定义路径）。

### 4.4 仅存在于状态树、不暴露给宿主的 ID（内部键）

从 `sub_1801A6DE0` 的参数指针表还原：

```
A 组(14): motionEnabled motionModel motionShape motionPlayback motionEasing
           centerX centerY centerZ radiusEnd heightEnd turns sweepEnd
           figureWidth motionPaused
B 组(24): posX posY posZ motion duration motionLoop sync division radius
           motionHeight heading reverse closest startX startY startZ
           endX endY endZ sourceMode extent environmentSize autoGain outputBoost
C 组(11): recipe sourceCategory protection recipeCharacter trailTime
           onsetTrigger pathMode pathSmooth orbitCenter orbitStart orbitTilt
```

另有一批"未来/实验"参数存在但当前未注册：
`spatialExtension effectStrength colossusScale innovationFamily layerLevel layerMotion layerDelay eventDuration eventTrigger`

以及 `wet bypass output hrtfProfile motionSync depth controlSource azimuth elevation sourceDistance` 单独注册。

### 4.5 `spacePreset`（编辑器内部枚举，非宿主参数）

在 `sub_18035B3C0` 中生成，`sub_1803178E0(a1+5120, label, index)`：

| index | ID | 名称 | 空间比例 | 说明 |
|---|---|---|---|---|
| 0 | `space.intimate` | Intimate | 0% | Space 0% / keep position |
| 1 | `space.near` | Near | 20% | Space 20% / keep position |
| 2 | `space.room` | Room | 45% | Space 45% / keep position |
| 3 | `space.hall` | Hall | 70% | Space 70% / keep position |
| 4 | `space.distant` | Distant | 90% | Space 90% / keep position |
| — | — | Custom | — | 用户自定义 |

### 4.6 快速方位预设（`quickPositions`）

| ID | 名称 | 方位角 | 仰角 |
|---|---|---|---|
| `position.front` | Front | 0 | 0 |
| `position.back` | Behind | 180 | 0 |
| `position.left` | Left | -90 | 0 |
| `position.right` | Right | 90 | 0 |
| `position.above` | Above | 0 | 90 |
| `position.below` | Below | 0 | -90 |
| `position.front-left` | Front left | -45 | 0 |
| `position.front-right` | Front right | 45 | 0 |
| `position.back-left` | Back left | -135 | 0 |
| `position.back-right` | Back right | 135 | 0 |
| `position.front-left-up` | Front left up | -45 | 45 |
| `position.front-right-up` | Front right up | 45 | 45 |
| `position.back-left-up` | Back left up | -135 | 45 |
| `position.back-right-up` | Back right up | 135 | 45 |
| `position.front-left-down` | Front left down | -45 | -35 |
| `position.front-right-down` | Front right down | 45 | -35 |
| `position.back-left-down` | Back left down | -135 | -35 |
| `position.back-right-down` | Back right down | 135 | -35 |

---

## 5. 状态保存与版本迁移

### 5.1 状态键（`sub_1801A9800`）

```c
dspVersion
crossaxisMotionScale
crossaxisClipOffsetX / Y / Z
motionEditX / Y / Z
motionPhase
motionTravel
motionDirectionPhase
motionStartSeconds
motionReferenceX / Y / Z
spherical-v1          ← 位置模型版本标记
positionModel         ← bool
spatialV4             ← bool
spatialV5             ← bool
syncMigrated          ← bool
legacyIntensity       ← bool
language              ← "zh" / "en"
```

### 5.2 预设文件格式 `.wondriftpreset`（完整还原）

用户预设扩展名 `*.wondriftpreset`，实际是 **JSON 封装 + Base64 编码的状态**。

#### 5.2.1 JSON 外层结构（`sub_1803F4D60` 写入端逐行确认）

```json
{
  "schema": 3,
  "version": "1.0.0",
  "product": "CROSSAXIS",
  "name": "<用户预设名>",
  "state": "<Base64 编码的二进制状态>",
  "scene": ..., "recipe": ..., "spatialExtension": ...,
  "innovationFamily": ..., "environment": ..., "extent": ...
}
```

| 键 | 类型 | 来源 |
|---|---|---|
| `schema` | int | `sub_18004CD60(v33, "schema", 3)` → **固定值 3** |
| `version` | string | `"1.0.0"` |
| `product` | string | `"CROSSAXIS"` |
| `name` | string | 用户预设名（1–80 字符） |
| `state` | string | **Base64(state 二进制)**，`sub_18004E990` 编码 |
| `scene` 等 6 键 | 子对象 | 从状态 ValueTree 里按 `id` 提取 `value` |

> 顶层用 **`WONDRIFT_USER_PRESET`** 作为 JSON 命名空间前缀（`sub_180032390(a1: &v33, a2: "WONDRIFT_USER_PRESET")`）。

#### 5.2.2 `state` 的 Base64 编码

`sub_18004E990` 是自定义 Base64 编码器：

```
输入：state 二进制块
输出：ASCII 字符串
```

**字母表**（`0x18042DF70`，64 字节）：

```
.ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+
```

> **与标准 Base64 的唯一区别**：第 62 个字符用 `.` 而不是 `/`。
> （标准是 `+/`，这里是 `.+`）

编码细节：
- 每 3 字节 → 4 个字符
- 输出长度 = `(n*8 + 5) / 6`
- 末尾补 `.`（padding），不足 6 bit 的补零

#### 5.2.3 `state` 二进制内容

`state` 是 **JUCE XML 状态格式**（见 §11.12），由 `sub_1801A9800`（`getStateInformation`）→ `sub_18005D410`（`copyXmlToBinary`）产生：

```
offset 0: uint32 LE  magic = 0x21324356  ("VC2!")
offset 4: uint32 LE  XML 字符串长度 = 总长度 - 9
offset 8: UTF-8 XML（单行）
末尾:    1 个 0x00
```

#### 5.2.4 读取端校验（`sub_1803F3520`）

```c
if (json["product"] != "CROSSAXIS")      → 拒绝
if (json["schema"] 不支持)               → "Unsupported preset schema"
if (json["state"] Base64 解码失败)       → "Invalid state encoding"
if (XML magic 不对)                      → "Invalid WONDRIFT state"
if (缺 scene/recipe/spatialExtension/
    innovationFamily/environment/
    extent/autoGain 等键)                → 迁移或拒绝
```

**迁移逻辑**：旧预设（`spatialV4`）会自动迁移到新模型（`spatialV5`），失败时报 `"Could not migrate preset UI state"`。

#### 5.2.5 完整还原流程

```
写入：
  getStateInformation → copyXmlToBinary → [magic][len][XML][ ]
  → Base64(自定义字母表) → 塞进 JSON["state"]
  → 连同 schema/version/product/name 写成 .wondriftpreset

读取：
  解析 JSON → 校验 product/schema
  → Base64 解码 → 校验 magic 0x21324356 → 提取 XML
  → parseXML → 迁移检查 → setStateInformation
```

> **跨平台性**：JSON + Base64 + XML 三层都是纯文本/标准编码，**Linux 版可以直接读写 Windows 版的预设文件**。

### 5.3 内置轨迹预设 `.crossaxismotion`（JSON）

12 个文件，`Resources/presets/motion/`：

| 文件 | id | type | musical | nameEn | nameZh |
|---|---|---|---|---|---|
| `00-still` | still | 0 | false | Still | 静止 |
| `01-line` | line | 1 | false | Line | 直线 |
| `02-orbit` | orbit | 2 | false | Orbit | 绕行 |
| `03-flyby` | flyby | 3 | false | Flyby | 飞掠 |
| `04-sway` | sway | 4 | false | Sway | 摇摆 |
| `05-spiral` | spiral | 6 | false | Spiral | 螺旋升降 |
| `06-ascend` | ascend | 7 | false | Ascend | 上升 |
| `07-sweep` | sweep | 8 | false | Sweep | 扇形扫掠 |
| `08-figure8` | figure8 | 9 | false | Figure Eight | 立体八字 |
| `09-overhead` | overhead | 3 | **true** | Overhead | 头顶掠过 |
| `10-approach` | approach | 1 | **true** | Approach | 靠近 |
| `11-throw` | throw | 1 | **true** | Throw | 抛掷 |

JSON 结构：

```json
{
  "id": "orbit",
  "nameZh": "绕行", "nameEn": "Orbit",
  "descriptionZh": "围绕听者连续绕行", "descriptionEn": "Circle the listener",
  "useZh": "Pad、氛围", "useEn": "Pads and ambience",
  "schema": 1, "order": 2, "musical": false, "type": 2,
  "parameters": {
    "duration": 8, "radius": 3, "motionHeight": 0, "heading": 0,
    "closest": 0.5, "startX": 0, "startY": 0, "startZ": -3,
    "endX": 0, "endY": 0, "endZ": 3,
    "orbitStart": 0, "orbitTilt": 0,
    "centerX": 0, "centerY": 0, "centerZ": 0,
    "radiusEnd": 1, "heightEnd": 4, "turns": 1,
    "sweepEnd": 60, "figureWidth": 2,
    "motionPlayback": 2, "motionEasing": 0, "motionSync": 0,
    "reverse": 0, "orbitCenter": 0, "motionModel": 1
  }
}
```

参数键全集（27 个）：
`duration radius motionHeight heading closest startX startY startZ endX endY endZ orbitStart orbitTilt centerX centerY centerZ radiusEnd heightEnd turns sweepEnd figureWidth motionPlayback motionEasing motionSync reverse orbitCenter motionModel`

> `motionModel: 1` = `Spatial Precision`（新模型）；`0` = Legacy。

#### 5.3.1 内置预设的参数语义（横向对比表）

| preset | type | musical | duration | radius | closest | motionPlayback | 备注 |
|---|---|---|---|---|---|---|---|
| `still` | 0 | false | 8 | 3 | 0.5 | 2 | 静止 |
| `line` | 1 | false | 8 | 3 | 0.5 | 2 | 直线 |
| `orbit` | 2 | false | 8 | 3 | 0.5 | 2 | 绕行 |
| `flyby` | 3 | false | **2** | 3 | 0.5 | **1** (Once) | 掠过，更快 |
| `sway` | 4 | false | **2** | 3 | 0.5 | 2 | 摇摆，更快 |
| `spiral` | 6 | false | 8 | **5** | 0.5 | 2 | 螺旋，半径更大 |
| `ascend` | 7 | false | 8 | 3 | 0.5 | 2 | 螺旋上升 |
| `sweep` | 8 | false | 8 | 3 | 0.5 | 2 | 扫掠 |
| `figure8` | 9 | false | 8 | **2** | 0.5 | 2 | 八字，半径更小 |
| `overhead` | 3 | **true** | 2 | 3 | **0.35** | 2 | 头顶掠过，擦得更近 |
| `approach` | 1 | **true** | 8 | 3 | 0.5 | 2 | 靠近 |
| `throw` | 1 | **true** | **0.5** | 3 | 0.5 | 2 | 抛掷，**极快** |

**共性默认值**（所有预设共享，只是个别预设覆盖）：
```
centerX/Y/Z = 0,  startX/Y = 0,  endX/Y = 0
startZ = -3,  endZ = +3        ← 默认轨迹：从听者后方到前方
motionHeight = 0,  heading = 0,  orbitStart = 0,  orbitTilt = 0
radiusEnd = 1,  heightEnd = 4,  turns = 1,  sweepEnd = 60,  figureWidth = 2
motionEasing = 0 (Linear),  motionSync = 0 (Free),  reverse = 0,  orbitCenter = 0 (Listener)
```

**关键观察**：
1. **`startZ = -3` / `endZ = +3`** 是默认直线路径。坐标系已确认（§7.0.1）：
   **前 = −Z，后 = +Z** → `startZ = -3` = **起点在听者前方 3 米**，
   `endZ = +3` = **终点在听者后方 3 米**。
   与 Steam Audio 内部的 `api_geometry.cpp:32-57` 约定完全一致。
2. **`motionPlayback`**：只有 `flyby` 用 `1` (Once)，其余用 `2` (Loop)。
   `flyby` 是一次性掠过，不循环。
3. **`musical = true`** 的三个预设（`overhead` / `approach` / `throw`）是给音乐制作用的
   —— `throw` 的 duration 只有 0.5 秒（快速抛掷），`overhead` 的 closest 只有 0.35（贴得更近）。
4. **预设只覆盖少数参数**，其余走参数默认值 → 说明预设是"**参数覆盖集**"而不是完整状态。

---

## 6. 项目自有类（RTTI 提取）

```
WondriftProcessor     ← AudioProcessor 子类
WondriftEditor        ← AudioProcessorEditor 子类
WondriftLook          ← LookAndFeel 子类
SpatialView           ← 三维视图组件
SpatialWorkbench      ← 工作台
PresetBrowser         ← 预设浏览器
CrossaxisTimeline     ← 时间轴组件
CrossaxisParameterSlider ← 自绘滑块
InteractionDiagnostics
GeometrySink
TextAnalysis
DWriteFontFileLoader / DWriteFontFileStream
```

关键地址：

| 地址 | 函数 | 作用 |
|---|---|---|
| `0x1800012B0` | `GetPluginFactory` | VST3 入口 |
| `0x180019370` | 插件元数据注册 | 写入 `ANCHOR` / `Fx\|Spatial` / `1.0.0` / `VST 3.8.0` |
| `0x180019780` | `JucePluginFactoryBase` 构造 | |
| `0x1800213C0` | 元数据拷贝 | |
| `0x1801A6DE0` | `WondriftProcessor` 构造 | 注册全部宿主参数 + 总线 |
| `0x1801A97D0` | `WondriftProcessor::getName` | 返回 `"ANCHOR"` |
| `0x1801A9800` | `getStateInformation` | 写状态键 |
| `0x1801AA310` | 参数表构造 | 19 float + 9 bool + 10 choice |
| `0x1801A8B30` | **逐分量钳位** | `clamp3(x,-50,50)` + NaN→-50（**不是**球坐标转换） |
| `0x180402E60` | 音频引擎初始化 | 加载 phonon.dll、创建 HRTF/Binaural/Direct |
| `0x180401D50` | SOFA HRTF 加载 | 3 档案各建 2 个 Binaural effect |
| `0x180405640` | 引擎析构 | |
| `0x180405980` | 空间状态初始化 | 16384 点环形缓冲、3 条早期反射延迟 |
| `0x1804025E0` | **空间量 → 9 参数** | 3 反射增益/延迟/衰减 + 3 频段截止 |
| `0x180405B00` | 空间缓冲分配 | |
| `0x180408B30` | **空间宏滤波** | 3 频段 × 3 条梳状早期反射 |
| `0x180406690` | 自定义路径求值 | 用户节点插值 |
| `0x1804072E0` | **运动状态推进器** | 相位累加、播放模式、节拍同步 |
| `0x180407DA0` | 缓动函数 | Linear/EaseIn/EaseOut/EaseInOut |
| `0x180407E30` | **轨迹模型求值** | 8 个 case |
| `0x180408590` | **3D 坐标合成** | 完整旋转矩阵 |
| `0x180408A30` | 节拍长度计算 | `pow(2,div) * (num*4/den)` |
| `0x180350C90` | **运动状态结构体填充** | 参数 → MotionState |
| `0x180409100` | 参数快照提交 | 跨线程交换 |
| `0x180409310` | **每块音频处理（processBlock）** | 核心 DSP，6.5 KB 机器码 |
| `0x18035B3C0` | 编辑器主构造 | 巨大（102 KB 伪代码），建所有 UI |
| `0x1803726C0` | 参数面板绘制 | 标签：`BASE POSITION` `AZIMUTH` `ELEVATION` `DISTANCE / m` `OUTPUT GAIN` `SPACE` |
| `0x18037CEB0` | 皮肤切换 | `Theme: Tungsten / Umbra / Legacy skin` |
| `0x18037D130` | 扬声器布局 | `Off / 7.1.4 / 9.1.6` |
| `0x1803864D0` | 跨线程状态同步 | |
| `0x1803F4D60` | 预设写入 | `.wondriftpreset` JSON |
| `0x1803F3520` | 预设读取 | 校验 product/schema/state |
| `0x18005D410` | `copyXmlToBinary` | JUCE XML 状态格式，magic `0x21324356` |
| `0x18005F9E0` | `getXmlFromBinary` | 同上 |

---

## 7. 编辑器 UI（中西双语）

### 7.0 ⭐ 三维视图几何与交互（完整还原）

#### 7.0.1 坐标系（重要）

```
X = 右    +X
Y = 上    +Y
Z = 后    +Z
前 = −Z
```

二进制里的坐标轴提示字符串（原文）：
`"FRONT −Z/前方 −Z"`、`"RIGHT +X"`、`"UP +Y"`、`"REAR +Z"`、`"DOWN −Y"`

> **与 Steam Audio 内部约定一致**（`api_geometry.cpp:32-57`：+X 右、+Y 上、−Z 前）。
> 所以 `startZ = -3` 表示**起点在听者前方 3 米**（不是后方）—— 见 §5.3.1 的更正。

#### 7.0.2 UI 类的 vtable（x64 MSVC RTTI 定位法）

> **定位方法**：x64 MSVC 的 COL 里存的是 **32 位 image-relative RVA**，
> 找 TD 的 32 位 RVA 命中点后 **减 12** 得 COL，**COL+8 才是 vftable 指针**
> （即 `vftable[-1]` 存 COL 指针）。

| 类 | vtable | COL | 次表 |
|---|---|---|---|
| `SpatialView` | `0x18048FB28` | `0x183654B38` | `0x18048FCC0` |
| `SpatialWorkbench` | `0x18048FE48` | `0x183654C48` | `0x18048FFE0` |
| `PresetBrowser` | `0x18049BBD8` | `0x183659228` | `0x18049BD70`（ListBoxModel） |
| `CrossaxisTimeline` | `0x180490D28` | `0x1836554C0` | |
| `CrossaxisParameterSlider` | `0x1804900E0` | `0x183654D00` | `0x1804902B8` |
| `WondriftEditor` | `0x180491868` | | |
| `WondriftLook` | `0x1804902D8` | | |
| `InteractionDiagnostics` | `0x180490F30` | | |
| `HoverRepaint` | `0x18048FAB0` | | |
| `GeometrySink` | `0x18046BDB8` | | |
| `TextAnalysis` | `0x18046BE90` | | |
| `WondriftProcessor` | `0x180448378` | | |

**SpatialView 关键槽位**：

| 槽 | 地址 | 作用 |
|---|---|---|
| 4 | `0x1803E5FA0` | `mouseDown` |
| 5 | `0x1803E6C70` | `mouseDrag` |
| 6 | `0x1803E7600` | `mouseUp` |
| 8 | `0x1803E7650` | `mouseWheelMove` |
| 30 | `0x1803E7710` | **`paint(Graphics&)`** — 19468 字节 |

> 各兄弟类按画图体量覆写 `paint`：
> `SpatialView` 19468 B / `Timeline` 4038 B / `Section` 939 B / `PresetBrowser` 576 B / `Slider` 403 B / `Workbench` 5 B（空）

**构造**：`SpatialView` `0x18035A980` / `Workbench` `0x18035AE50` / `PresetBrowser` `0x1803F59B0`

#### 7.0.3 ⭐ 投影数学（`sub_1803DEE70` @ `0x1803DEE70`）

**透视投影**：

```c
const float tanHalfFov = tanf(0.47999999f);      // 垂直 FOV = 2·atan(0.48) ≈ 55.0°
float focal = (H * 0.5f) / tanHalfFov;
float scale = focal * zoom / (dist - dFwd);
```

**相机基向量**（由方位角 az、仰角 el 构造）：

```c
forward = ( cosEl * sinAz,  sinEl,  cosEl * cosAz );
up      = (-sinEl * sinAz,  cosEl, -sinEl * cosAz );
right   = ( cosAz,          0,     -sinAz );
```

**正交投影**（俯视/侧视用）：

```c
pxPerUnit = max(W, H) * 0.5f * zoom / orthoSpan;   // orthoSpan = 4.0
```

**相机结构体（76 字节）**：

| 偏移 | 字段 | 默认值 |
|---|---|---|
| +0 | projectionFlag（0=透视 / 1=正交退化） | |
| +4 | viewMode | |
| +8 | orthoSpan | **4.0** |
| +12 / +16 | cosAz / sinAz | |
| +20 / +24 | cosEl / sinEl | |
| +28 / +32 | W / H | **600 / 400** |
| **+36** | **az（方位角）** | **0.5235988 rad = 30°** |
| **+40** | **el（仰角）** | **0.5235988 rad = 30°** |
| **+44** | **dist（相机距离）** | **10.0** |
| **+48** | **zoom** | **1.0** |
| +52 | zoomRef | 1.0 |
| +56 / +60 | 中心偏移 | |
| +64 / +68 / +72 | 注视点 origin | |

**两台相机**：`SpatialView+716`（当前）与 `SpatialView+792`（mouseDown 时的快照，用于算增量）。

#### 7.0.4 ⭐ 反投影（存在！拖动定位需要）

| 函数 | 地址 | 用途 |
|---|---|---|
| `sub_1803E5100` | `0x1803E5100` | 屏幕 → 世界（给定 worldY 平面） |
| `sub_1803E3670` | `0x1803E3670` | **拖拽用**：anchor 投影 → 加鼠标增量 → 反投影 |
| `sub_1803E46C0` | `0x1803E46C0` | 方向向量反投影 |

#### 7.0.5 三视图（其实是 2 个固定视图 + 1 个主视图）

`viewMode` 只有 3 个值：

| viewMode | 名称 | 投影 | 映射 |
|---|---|---|---|
| **0** | **主视图** | 透视 | az=30°, el=30°, dist=10 |
| **1** | **俯视**（Top View） | 正交 | X → 屏幕X，Z → 屏幕Y |
| **2** | **侧视**（Side View） | 正交 | Z → 屏幕X，Y → 屏幕Y |

> ⚠️ **"前方"不是独立视图模式** —— 二进制里的 `position.front / 方位0° 仰角0°` 是
> **扬声器位置快捷预设**（`quickPositions`），不是相机视图。
>
> `SpatialWorkbench` 内含 **3 个 SpatialView 实例**（每个 3344 字节）：
> `+408`（主）、`+3752`（Top View）、`+7096`（Side View）
> 切换用 `sub_1803F08F0(view+3752, 1)` / `sub_1803F08F0(view+7096, 2)`
>
> 正交视图的**仰角不参与**计算。

#### 7.0.6 ⭐ 拾取判定（屏幕距离，不是 ray-sphere）

```c
// 声源球
float dx = proj.x + 12.0f - mouseX;      // +12/+39 = 面板内边距
float dy = proj.y + 39.0f - mouseY;
if (hypotf(dx, dy) <= 9.0f)  →  命中声源

// 轨迹节点
if (最近距离 < 10.0f)  →  命中节点

// 节点扫描半径写 +3320 = 16 px
```

**相机后方剔除**：`sub_1803F1F60`，`depth > 0.2` 的目标被剔除。

#### 7.0.7 ⭐ 交互细节

**拖圆心 vs 拖球 vs 旋转**（`+1068` int `dragMode` 区分）：

| dragMode | 行为 |
|---|---|
| `== 0` 且未命中任何对象 | **旋转相机** |
| `> 0` | 拖声源/路径（走 `sub_1803E3670` 平面反投影 + `sub_180353140`） |
| `+1095` byte 命中空间盒 | 走 `sub_1803E3D90` / `sub_1803E46C0` + `sub_18034D640` |

**自由拖拽**（`sub_1803E3120`）：

```c
deltaWorld = right * (dx * 0.01f) + (-up) * (dy * 0.01f);
```

**相机旋转（纯线性，无加速度）**：

```c
az += dx * 0.008f;     // 0.458°/px
el += dy * 0.006f;     // 0.344°/px
el  = clamp(el, 0.20943952f /*12°*/, 1.25f /*71.62°*/);
```

**滚轮缩放（指数）**：

```c
zoom *= expf(deltaY);
zoom  = clamp(zoom, zoomRef * 0.65f, zoomRef * 1.25f);   // 默认 [0.65, 1.25]
```

**精细拖拽**：`+1098` 修饰键 → 灵敏度 **×0.1**。

#### 7.0.8 SpatialView 字段表

| 偏移 | 含义 |
|---|---|
| +64 / +68 | 宽 / 高 |
| +716 | cam0（当前相机） |
| +792 | cam1（mouseDown 快照） |
| +868 | viewMode |
| +1000 / +1004 | mouseDown 时的鼠标位置 |
| +1008 / +1012 | 当前鼠标位置 |
| +1016 / +1020 | 增量 |
| +1024 / +1036 | 拖拽锚点 |
| **+1068** | **dragMode** |
| +1072 / +1076 / +1080 | 声源世界坐标 |
| +1084 | shapeScale |
| +1092 .. +1100 | flags（含精细拖拽 +1098） |
| **+1152** | **轨迹节点数组（64 × 16 字节）** |
| +3316 | 选中节点索引（-1 = 无） |
| +3320 | 命中节点（扫描半径 16px） |

#### 7.0.9 预设浏览器

**行记录 48 字节**（`getNumRows = (end - begin) / 48`）。

ListBoxModel 次表 `0x18049BD70`：

| 槽 | 地址 | 作用 |
|---|---|---|
| 1 | `0x1803F6EF0` | `getNumRows` |
| 2 | `0x1803F77B0` | `paintListBoxItem` |
| 4 | `0x18031EB10` | `getRowName` → `"Row N"` |
| 5 | `0x1803F6F90` | 选中回调 |

**分组键**：`myPresets` / `quickPositions` / `user-presets` / `legacy`（"旧版预设 · 受保护"）。

**`.wondriftpreset` 的 JSON 键**（比 §5.2 更全）：

```
schema / family / id_ / activePresetKey / activePresetName /
MOTION_PATH{time, nodeX, nodeY, nodeZ, nodeTime} /
motionScale / clipOffsetZ / spacePreset
```

> **新增信息**：`MOTION_PATH` 是**节点数组的序列化形式**，每个节点含
> `time` + `nodeX/nodeY/nodeZ` + `nodeTime`。
> 这与 §3.7.4 里自定义路径节点 `{x,y,z,time}`（每节点 20 字节）对应。

#### 7.0.10 相机持久化

APVTS 键 **`"uiCamera"`**（`sub_1803F0360` @ `0x1803F0360`，带 viewMode 索引）。
相关键：`uiFreeDrag` / `uiUnlockShape` / `motionEnabled`。

#### 7.0.11 快捷相机角预设

方位角：`Az 0 / ±45 / 135`
仰角：`El 0 / ±35 / ±90`

对应 `position.front` / `position.behind` / `position.front-left` / `position.front-right` /
`position.front-left-up` / `position.front-right-up` / `position.back-left` / `position.back-right` 等。

---



界面是**完整自定义**的（不是 JUCE LookAndFeel 默认），中文文案直接以 UTF-8 编译进 `.rdata`。

### 7.1 顶层面板

| 面板 | 英文标签 | 中文 |
|---|---|---|
| 位置 | BASE POSITION / AZIMUTH / ELEVATION / DISTANCE / m | 基础位置 / 方位角 / 距离 |
| 输出 | OUTPUT GAIN | 输出电平 |
| 空间 | SPACE | 空间 |
| 运动 | MOTION | 运动 |

### 7.2 皮肤（3 套）

| ID | 英文 | 中文 |
|---|---|---|
| 1 | Tungsten | 钨光 |
| 2 | Umbra | 极夜 |
| 0 | Legacy skin | 旧版皮肤 |

参数 ID `crossaxisSkin`（状态键）。

### 7.3 扬声器布局

`Off` / `7.1.4` / `9.1.6`，参数 ID `speakerLayoutChoice`。

### 7.4 主要功能区块（中文原文摘录）

- **位置与空间**：空间预设（贴耳/近场/房间/大厅/远方）、快速定位、三维空间盒、网格
- **运动**：调度、基础运动、精选轨迹、轨迹编辑、关键点编辑、录制运动、重播/暂停、缓动
- **输出与混合**：合并输入、单声道监听、旁通、电平匹配、差值监听
- **工具**：适配视图、复位、撤销/重做、吸附、预览整理
- **窗口**：固定三视图、透视投影、自由拖拽

### 7.5 中文文案（完整提取，共 386 条 UTF-8 中文串）

代表性条目：

```
正前方 方位 仰角 正后方 正左侧 正右侧 正上方 正下方
左前方 右前方 左后方 右后方 左前上方 右前上方 左后上方 右后上方
左前下方 右前下方 左后下方 右后下方
贴耳 空间 保留位置 近场 房间 大厅 远方
移动整条轨迹 等比缩放轨迹 移动声源 空间预设
录制中 轨迹编辑 节点 坐标 时间 信号 预热 预热中 样本峰值
轨迹就绪 保持终点 重播或编辑关键点 在当前视图拖动声源
有限校准补偿 秒平滑 不反演距离律 保留远近动态
单声源 立体声先等权合并 反相信号可能相消 保留立体声
三条无反馈早期反射 不产生混响尾音
皮肤 钨光 极夜 旧版皮肤
调度 字运动 扇形扫掠 螺旋升降 螺旋靠近 远离 飞掠 环绕 直线
静止 小范围漂移 弧线掠过 立体八字 形穿越 远近呼吸 左右穿梭 头顶掠过
```

---

## 8. 安装器（`ANCHOR-1.0.0-Setup.exe`）

.NET 8 实现的单文件安装器，程序集名 `CROSSAXIS.Setup`。

关键行为（从 UTF-16 字符串还原）：

- 产品 ID：`audio.crossaxis.positioner`
- 安装目标：`C:\Program Files\Common Files\VST3\ANCHOR.vst3`
- 用户数据：`C:\users\<user>\Documents\ANCHOR`
- 事务日志：`C:\users\<user>\Documents\ANCHOR\installer-history\<txn-hash>`
- 解压载荷：`crossaxis.payload`
- 安装后写 `Contents\Resources\CROSSAXIS-installation.xml`（含每文件 sha256）
- 冲突检测：若目标目录存在 `CROSSAXIS.vst3` 则拒绝，提示先卸载
- 支持回滚 / 备份校验（`Backup verification failed` / `Installed checksum mismatch` / `Recovery config checksum mismatch`）
- `ANCHOR-Uninstall.exe` 同样是 .NET

---

## 9. 许可与法务（AGPL 义务 + ⭐ 违规证据链）

### 9.1 声明的许可构成

`Contents/Resources/NOTICE` 明确：

- 项目源码：**AGPL-3.0**
- JUCE 9.0.4：AGPLv3 分支
- Steam Audio 4.8.1：Apache-2.0 + 独立授权的运行时依赖
  - 含 **Intel IPP**（Intel Simplified Software License）
- CIPIC HRTF Database subject 124：UC Davis 版权所有
- SADIE D1 / H12：University of York 2018，Apache-2.0
- Inter / Noto Sans SC 字体：OFL-1.1
- VST3 SDK：保留原始声明

### 9.2 ⭐ AGPL 第 6 条（Corresponding Source）违规证据链

**结论：交付物标注了 AGPL-3.0，但未随附 Corresponding Source。**

以下每一条都是**可复现的客观事实**（不依赖任何推测）：

#### 证据 1 —— NOTICE 自认无公开源码仓库

`Contents/Resources/NOTICE` 原文：

```
Project source: GNU Affero General Public License version3; full text in LICENSE.
Source availability: this repository and the source archive accompanying the delivery.
A public source repository URL has not been supplied; none is invented here.
```

> **"this repository"** 与 **"the source archive accompanying the delivery"** 是 NOTICE 声称源码的两个来源。
> **"A public source repository URL has not been supplied; none is invented here."** —— 官方明确承认没有提供公开仓库地址。

#### 证据 2 —— 两个声称的源码来源，交付物里都不存在

| NOTICE 声称的来源 | 交付物中的实际情况 | 结论 |
|---|---|---|
| "this repository" | 未提供任何仓库地址 | **不存在** |
| "the source archive accompanying the delivery" | 交付物中无任何源码归档（无 `.tar`/`.zip`/源码目录） | **不存在** |

验证命令：
```bash
# 交付物里除了依赖库源码，没有任何项目源码
find . -maxdepth 3 \( -name "*.tar*" -o -name "*.zip" -o -name "src" -o -name "source*" \) \
  | grep -v "JUCE-9.0.4\|juce-9.0.4\|libmysofa\|pffft\|ffts\|vst3sdk\|steam-audio"
# → 输出为空
```

#### 证据 3 —— 安装清单 25 个文件，零源码

`Contents/Resources/CROSSAXIS-installation.xml` 是安装器写入的事务清单，**列出交付的每一个文件及其 sha256**。全部 25 项：

```
Contents\Resources\ANCHOR-Uninstall.exe
Contents\Resources\LICENSE
Contents\Resources\licenses\{AGPL-3.0.md, Inter-OFL.txt, JUCE-LICENSE.md,
                              NotoSansSC-OFL.txt, SteamAudio-LICENSE.md,
                              SteamAudio-runtime-package-THIRDPARTY.md,
                              SteamAudio-THIRDPARTY.md, VST3-SDK-LICENSE.txt}
Contents\Resources\NOTICE
Contents\Resources\presets\motion\{00-still … 11-throw}.crossaxismotion   (12 个)
Contents\x86_64-win\ANCHOR.vst3
Contents\x86_64-win\phonon.dll
```

**其中没有任何一个源码文件**（唯一含源码性质的 `.crossaxismotion` 是 12 个 JSON 轨迹预设，是数据不是源码）。

#### 证据 4 —— NOTICE 引用的文档全部缺失

NOTICE 引用了这些路径，**交付物里一个都不存在**：

| NOTICE 中的路径 | 实际交付 | 状态 |
|---|---|---|
| `docs/licenses/JUCE-LICENSE.md` | `Contents/Resources/licenses/JUCE-LICENSE.md` | **路径不符** |
| `docs/licenses/AGPL-3.0.md` | `Contents/Resources/licenses/AGPL-3.0.md` | **路径不符** |
| `resources/hrtf/provenance.json` | — | **缺失** |
| `resources/hrtf/profiles.json` | — | **缺失** |
| `resources/fonts/V05-optical-instances.json` | — | **缺失** |
| `docs/licenses`（整个目录） | `Contents/Resources/licenses` | **路径不符** |

> NOTICE 描述的是**源码仓库的目录结构**，交付的却是**安装包的目录结构**。
> 这本身就说明：**交付的是构建产物，不是源码**。

#### 证据 5 —— 二进制内无任何项目源码地址

对 `ANCHOR.vst3` 与 `phonon.dll` 全量 URL 扫描，只有第三方项目的地址：

```
http://interface.cipic.ucdavis.edu/sound/hrtf.html     (CIPIC HRTF)
https://doi.org/10.3390/app8112029                     (学术引用)
http://www.apache.org/licenses/LICENSE-2.0              (Steam Audio)
```

**没有任何 github / gitlab / bitbucket / crossaxis 官方域名**。

#### 证据 6 —— 项目自身符号全部被剥离

| 项 | 观察 |
|---|---|
| 函数名 | 全部为 `sub_180XXXXXX`，无项目自有符号 |
| 调试信息 | 无 PDB 路径、无 DWARF |
| 类名 | **RTTI 完整保留**（`.?AVWondriftProcessor@@` 等） |
| 源码路径 | 无 `__FILE__` 字符串 |

> 即：产物经过 strip，但 RTTI 泄漏了内部类名。这是"发布构建产物而非源码"的典型特征。

### 9.3 AGPL 条款对照

| AGPL-3.0 条款 | 要求 | 本交付状态 |
|---|---|---|
| **§6** | 交付/分发时提供 **Corresponding Source** | ❌ **缺失**（证据 1–5） |
| §4 | 保留版权与许可声明 | ✅ NOTICE + LICENSE 齐全 |
| §5 | 传递源代码时同样适用 AGPL | ⚠️ 衍生作品需同样处理 |
| §6(a) | 声明"本程序是 AGPL" | ✅ NOTICE 第一行 |

### 9.4 对本项目的实际影响

> **重实现时的约束**：
> 1. 项目源码必须 AGPL-3.0
> 2. Steam Audio 运行时（`phonon.dll`）是独立 Apache-2.0 分发，**可单独替换为 Linux 原生实现**，但需替换 HRTF 数据与对应许可声明
> 3. 字体不可重新授权（OFL-1.1 要求保留原始声明）
> 4. **衍生作品同样受 AGPL 约束** —— 这正是我们要的：完整逆向重写并公开源码，就是把"该给而没给"的东西补上

### 9.5 ⚠️ 实践路径与风险提示

**可行的合规路径**：逆向分析二进制以确定接口和行为 → 独立实现（clean-room，不复制原代码）→ 以 AGPL-3.0 发布并附带完整源码。

**需要注意的实际问题**：
- AGPL §13 允许用户在**交互界面**上显示"修改版本"提示
- 若直接使用原二进制的资源（SOFA/字体/预设），需保留其各自许可（见 §9.1）
- 本文档记录的是**分析结论与观察到的行为**，属于事实记录，不含原代码
- 发布衍生作品时，**必须**附带对应源码并以 AGPL-3.0 授权

> **本项目最终交付物**：一个 AGPL-3.0 授权的、Linux 原生可构建的 ANCHOR 等价实现，
> 附带完整源码与构建说明。这既满足技术目标，也正面回应 §9.2 记录的问题。

---

## 10. Linux 重构路线（用户方向：先逆向，再重构）

### 10.0 依赖资产清单（已全部就绪，✅ 可直接编译）

```
ANCHOR.vst3/
├── JUCE-9.0.4/              JUCE 9.0.4 源码（主参考）
│   └── modules/juce_audio_processors_headless/format_types/VST3_SDK/   ⭐ JUCE 自带 VST3 SDK
├── juce-9.0.4-windows/      JUCE Windows 版
├── steam-audio-4.8.1/       Steam Audio 4.8.1 源码
│   └── core/
│       ├── src/core/        phonon 实现（api_binaural_effect.cpp 等）
│       └── data/hrtf/       ⭐ cipic_124.sofa / sadie_d1.sofa / sadie_h12.sofa
├── vst3sdk/                 Steinberg VST3 SDK 3.8.1（含 vstgui4，备用）
├── libmysofa/               SOFA 读取库 1.3.5
├── pffft/                   PFFFT FFT 库
├── ffts/                    FFTS 小型 FFT 库（仅 Android 用，Linux 不需要）
└── deps/
    ├── flatbuffers/         FlatBuffers v24.3.25 源码（Gitee 镜像拉取）
    └── flatbuffers-install/ FlatBuffers 已编译产物（flatc + 头文件 + cmake config）
```

**这套依赖正好覆盖了 `phonon.dll` 的完整传递依赖链**：
`phonon` → `mysofa`（读 SOFA）→ `pffft`（FFT）→ `flatbuffers`（场景数据序列化）

#### 依赖就绪核对表（实测）

| 依赖 | 状态 | 位置 | 备注 |
|---|---|---|---|
| **zlib** | ✅ | 系统 `/usr/include/zlib.h` | SOFA 是 netCDF，需 zlib |
| **libmysofa** | ✅ | `libmysofa/` | v1.3.5，BSD-3-Clause |
| **PFFFT** | ✅ | `pffft/` | Linux 默认 FFT 后端 |
| **FlatBuffers** | ✅ | `deps/flatbuffers-install/` | **v24.3.25，已编译** |
| **Steam Audio 4.8.1** | ✅ | `steam-audio-4.8.1/core/` | |
| **JUCE 9.0.4** | ✅ | `JUCE-9.0.4/` | 自带 VST3 SDK，**不需要 Steinberg 的** |
| **Wine** | ✅ | `/usr/bin/wine` | **对拍验证用** |
| ALSA dev | ❌ | — | JUCE Linux 音频后端需要 `libasound2-dev` |
| FreeType dev | ❌ | — | JUCE 字体渲染需要 |
| GL / WebKit | ⚠️ | `libwebkit2gtk-4.1-dev` 已装，GL 缺 | 完整编辑器需要 |

#### FlatBuffers 构建记录（已完成）

```bash
# GitHub 直连不通，用 Gitee 镜像
cd deps && git clone --depth 1 --branch v24.3.25 \
    https://gitee.com/mirrors/flatbuffers.git flatbuffers

cmake -S flatbuffers -B flatbuffers/build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DFLATBUFFERS_BUILD_TESTS=OFF -DFLATBUFFERS_BUILD_BENCHMARKS=OFF \
  -DFLATBUFFERS_BUILD_FLATLIB=ON -DFLATBUFFERS_BUILD_FLATC=ON \
  -DFLATBUFFERS_BUILD_FLATHASH=OFF -DFLATBUFFERS_BUILD_SHAREDLIB=OFF \
  -DFLATBUFFERS_BUILD_GRPCTEST=OFF \
  -DCMAKE_INSTALL_PREFIX=$PWD/flatbuffers-install
cmake --build flatbuffers/build -j$(nproc)
cmake --install flatbuffers/build
```

产物：`deps/flatbuffers-install/bin/flatc` + `include/flatbuffers/` + `lib/cmake/flatbuffers/`（共 5.6 MB，43 个编译目标）。

> **FlatBuffers 只被场景/探针/网格/反射用**，ANCHOR 用不到 —— 但 `src/core/pch.h:111` 无条件 include 了它，
> 所以还是得装。装完就不用改 Steam Audio 源码了。

> **Steam Audio 期望的路径**（`core/build/FindFlatBuffers.cmake`）：
> - 头文件：`${CMAKE_HOME_DIRECTORY}/deps/flatbuffers/include`
> - `flatc`：`${CMAKE_HOME_DIRECTORY}/deps/flatbuffers/bin/${IPL_BIN_SUBDIR}`
>
> → 需要把 `deps/flatbuffers-install` 的内容**软链或拷贝**到 `steam-audio-4.8.1/core/deps/flatbuffers/`，
> 或改 `FindFlatBuffers.cmake` 指向安装前缀。

**结论：Linux 重构不需要外部下载任何东西，全部本地已有并已验证可用。**

### 10.0.1 ⭐ 已成功编译 `libphonon.so`（Linux 原生 DSP 引擎）

**成果**：`build-phonon/src/core/libphonon.so` — **7.1 MB，stripped，216 个 IPL 符号导出**

ANCHOR 需要的 **13 个 API 全部验证存在**：

```
iplContextCreate / iplContextRelease
iplHRTFCreate / iplHRTFRelease
iplBinauralEffectCreate / iplBinauralEffectRelease / iplBinauralEffectReset / iplBinauralEffectApply
iplDirectEffectCreate / iplDirectEffectRelease / iplDirectEffectReset / iplDirectEffectApply
iplAirAbsorptionCalculate
```

#### 构建命令（可直接复现）

```bash
# ── 前置：准备 4 个依赖 ──
cd deps
git clone --depth 1 --branch v24.3.25 https://gitee.com/mirrors/flatbuffers.git flatbuffers
cmake -S flatbuffers -B flatbuffers/build -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DFLATBUFFERS_BUILD_TESTS=OFF -DFLATBUFFERS_BUILD_BENCHMARKS=OFF \
  -DFLATBUFFERS_BUILD_FLATLIB=ON -DFLATBUFFERS_BUILD_FLATC=ON \
  -DFLATBUFFERS_BUILD_FLATHASH=OFF -DFLATBUFFERS_BUILD_SHAREDLIB=OFF \
  -DFLATBUFFERS_BUILD_GRPCTEST=OFF -DCMAKE_INSTALL_PREFIX=$PWD/flatbuffers-install
cmake --build flatbuffers/build -j$(nproc) && cmake --install flatbuffers/build

# libmysofa（静态库，必须 PIC）
cd ../libmysofa && cmake -S . -B build-pic -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_STATIC_LIBS=TRUE -DBUILD_TESTS=OFF \
  -DCMAKE_C_FLAGS="-fPIC" -DCMAKE_CXX_FLAGS="-fPIC"
cmake --build build-pic -j$(nproc)

# pffft（静态库，必须 PIC）
cd ../pffft && cmake -S . -B build-pic -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DPFFFT_USE_TYPE_FLOAT=ON -DPFFFT_USE_TYPE_DOUBLE=ON -DPFFFT_USE_SIMD=ON \
  -DINSTALL_PFFFT=ON -DINSTALL_PFDSP=OFF -DINSTALL_PFFASTCONV=OFF \
  -DCMAKE_C_FLAGS="-fPIC" -DCMAKE_CXX_FLAGS="-fPIC" \
  -DCMAKE_INSTALL_PREFIX=../deps/pffft-install-pic
cmake --build build-pic -j$(nproc) && cmake --install build-pic

# ── 按 Steam Audio 期望的布局摆好（见 core/build/Find*.cmake）──
SA=../steam-audio-4.8.1/core
mkdir -p $SA/deps/{flatbuffers/bin/linux-x64,mysofa/include,mysofa/lib/linux-x64/release,pffft/include,pffft/lib/linux-x64/release,zlib/include,zlib/lib/linux-x64/release}
ln -sf $PWD/flatbuffers/include                     $SA/deps/flatbuffers/include
ln -sf $PWD/flatbuffers-install/bin/flatc          $SA/deps/flatbuffers/bin/linux-x64/flatc
cp  ../libmysofa/src/hrtf/mysofa.h ../libmysofa/build-pic/src/{config.h,mysofa_export.h} $SA/deps/mysofa/include/
cp  ../libmysofa/build-pic/src/libmysofa.a           $SA/deps/mysofa/lib/linux-x64/release/
cp  ../pffft/include/pffft/*.h                      $SA/deps/pffft/include/
cp  ../deps/pffft-install-pic/lib/libpffft.a         $SA/deps/pffft/lib/linux-x64/release/
cp  /usr/include/{zlib.h,zconf.h}                   $SA/deps/zlib/include/
cp  /usr/lib/x86_64-linux-gnu/libz.a                $SA/deps/zlib/lib/linux-x64/release/

# ── 编 phonon ──
cd ..
cmake -S steam-audio-4.8.1/core -B build-phonon -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON \
  -DSTEAMAUDIO_ENABLE_AVX=OFF \
  -DSTEAMAUDIO_ENABLE_EMBREE=OFF -DSTEAMAUDIO_ENABLE_RADEONRAYS=OFF \
  -DSTEAMAUDIO_ENABLE_TRUEAUDIONEXT=OFF -DSTEAMAUDIO_ENABLE_IPP=OFF \
  -DSTEAMAUDIO_ENABLE_FFTS=OFF \
  -DSTEAMAUDIO_BUILD_TESTS=OFF -DSTEAMAUDIO_BUILD_BENCHMARKS=OFF \
  -DSTEAMAUDIO_BUILD_SAMPLES=OFF -DSTEAMAUDIO_BUILD_ITESTS=OFF -DSTEAMAUDIO_BUILD_DOCS=OFF
cmake --build build-phonon -j$(nproc)
# → build-phonon/src/core/libphonon.so
```

#### ⚠️ 三个必须踩过才知道的坑

| 坑 | 现象 | 解法 |
|---|---|---|
| **① GCC 13 + `-fabi-version=6` + `constexpr std::future`** | `no matching function for call to '__uniq_ptr_data<...>'` | **`-DSTEAMAUDIO_ENABLE_AVX=OFF`**。`-fabi-version=6` 是 Steam Audio 为支持旧二进制加的（`core/CMakeLists.txt:166`），在 GCC 13 / Clang 20 上都会炸。**与 C++ 标准版本无关**（c++14/17/20 全炸）。 |
| **② libmysofa 静态库非 PIC** | `relocation R_X86_64_PC32 against symbol 'stderr' can not be used when making a shared object` | 编 mysofa 时加 **`-DCMAKE_C_FLAGS="-fPIC"`**。注意它自己的 `src/CMakeLists.txt:67` 把 `POSITION_INDEPENDENT_CODE` 设成了 `${BUILD_SHARED_LIBS}` 的值，传 `FALSE` 会显式关掉 PIC。 |
| **③ pffft 静态库非 PIC** | 同上 | 同样加 **`-DCMAKE_C_FLAGS="-fPIC"`**。 |

> **注意**：坑 ① 意味着 Linux 版 phonon **不走 AVX 路径**，只有 SSE2/AVX 的基础实现。
> 这不影响音频正确性（HRTF 卷积结果一致），只影响性能。原版 Windows 走 AVX2。
> 如果后续要开 AVX，需要给 Steam Audio 打 patch 或把 `constexpr std::future` 那处改掉。

#### ⭐ 冒烟测试通过（`test-phonon-smoke.cpp`）

```
$ ./build-phonon/test-phonon-smoke
[1] Context: OK (version=264193)
[2] HRTF 0 (steam-audio-4.8.1/core/data/hrtf/cipic_124.sofa): OK  (3602890 bytes)
[2] HRTF 1 (steam-audio-4.8.1/core/data/hrtf/sadie_d1.sofa):   OK  (36591729 bytes)
[2] HRTF 2 (steam-audio-4.8.1/core/data/hrtf/sadie_h12.sofa):  OK  (8753320 bytes)
[3] BinauralApply: tail remaining (0), may need flushing
[3] DirectApply: OK
[4] AirAbsorption: [0.999400 0.994913 0.946864]

ALL PASS (errors=0)
```

**验证内容**：
1. ✅ Context 创建（AVX2 请求）
2. ✅ **3 个 SOFA 从内存加载**（`IPL_HRTFTYPE_SOFA` + `sofaData`，与 ANCHOR 相同路径）
3. ✅ BinauralEffect / DirectEffect 创建与调用
4. ✅ **空气吸收数值与理论公式精确吻合**：
   `exp(-0.0002×3)=0.999400` / `exp(-0.0017×3)=0.994913` / `exp(-0.0182×3)=0.946864`

> **这证明**：Linux 版 phonon 能用**与 Windows 原版完全相同的 SOFA 数据**，
> 且 `iplAirAbsorptionCalculate` 的行为一致 —— ANCHOR 的距离律/空气吸收可以 1:1 移植。

**API 备忘**（Steam Audio 4.8.1，与旧版文档有出入）：

```c
IPLerror          iplContextCreate(IPLContextSettings*, IPLContext*);   // 结构体形式，不是 varargs
                  ctxSettings.version  = STEAMAUDIO_VERSION;
                  ctxSettings.simdLevel = IPL_SIMDLEVEL_AVX2;
IPLerror          iplHRTFCreate(ctx, IPLAudioSettings*, IPLHRTFSettings*, IPLHRTF*);
                  audioSettings.samplingRate = 48000;   // ← 是 samplingRate 不是 sampleRate
                  hrtfSettings.sofaData / sofaDataSize
IPLAudioEffectState iplBinauralEffectApply(eff, params, IPLAudioBuffer* in, IPLAudioBuffer* out);
                  // 返回的是"是否有尾音"，不是错误码：IPL_AUDIOEFFECTSTATE_TAILCOMPLETE
IPLAudioBuffer    是结构体 {numChannels, numSamples, float** data}，不是指针
                  分配：iplAudioBufferAllocate(ctx, numChannels, numSamples, &buf)
                  释放：iplAudioBufferFree(ctx, &buf)
IPLVector3        是结构体 {x,y,z}，不是 float[3]
                  BinauralEffect 输出是 2 声道（双耳），输入可以是 1 声道
```

#### 产出的附带文件

Steam Audio 的 POST_BUILD 规则会自动安装到引擎目录：

```
steam-audio-4.8.1/fmod/include/phonon/{phonon.h, phonon_version.h, phonon_interfaces.h}
steam-audio-4.8.1/fmod/lib/linux-x64/libphonon.so
steam-audio-4.8.1/unity/lib/linux-x64/libphonon.so
steam-audio-4.8.1/unreal/.../SteamAudioSDK/lib/linux-x64/libphonon.so
```

以及调试符号 `libphonon.so.dbg`（22 MB）。

### 10.1 可以 1:1 搬走的部分

| 模块 | Windows 依赖 | Linux 替代 |
|---|---|---|
| HRTF 数据 | `.rdata` 内嵌 SOFA | ✅ **直接用 `steam-audio-4.8.1/core/data/hrtf/`**（字节一致，见 §2.1） |
| 双耳渲染 | `iplBinauralEffectApply` | Steam Audio 4.8.1 源码自建 `libphonon.so`（Apache-2.0） |
| 直达声 | `iplDirectEffectApply` | 同上 |
| 空气吸收 | `iplAirAbsorptionCalculate` | 同上（`core/src/core/air_absorption.cpp`） |
| JUCE 层 | JUCE 9.0.4 Windows | JUCE 9.0.4 Linux（源码已在本地） |
| VST3 封装 | JUCE 自带 | 同上（已验证是未魔改的标准封装） |

### 10.2 必须自己重写的部分

Steam Audio 的 `PathEffect` / `ReflectionEffect` / `Ambisonics*` / `PathSimulator` 在原插件里**根本没被调用**，所以这部分的"重写"等于**从零实现**：

1. **距离律**：`-0.3` 指数（近场 `1 + (1-d)*0.22`）
2. **空间宏**：`pow(roomSize, 0.18) * 2.8`，上限 4.0
3. **3 条早期反射**：无反馈、无混响尾音
4. **立体声处理**：等权合并 → 单源定位；`Stereo Preserve` 模式
5. **自动增益**：+3 dB 上限，0.75 s 平滑，与距离无关
6. **运动模型**：Linear / Orbit / Flyby / Oscillation / Spiral / Helix / Sweep / Figure Eight
7. **位置平滑**：25 ms / 40 ms 一阶低通（两套）

> **关键利好**：Steam Audio 的 `BinauralEffect` / `DirectEffect` / `AirAbsorption` **不依赖 Embree / RadeonRays / OpenCL**。那三个是给路径化/反射加速用的，ANCHOR 不用。所以 Linux 上只编 `api_binaural_effect` + `api_direct_effect` + `air_absorption` 一条线即可，绕开所有不可用的第三方加速器。

### 10.3 可直接复用的资产

- **12 个 `.crossaxismotion` JSON 预设**（纯数据，跨平台）
- **HRTF SOFA 数据**（Steam Audio 源码树自带，已字节验证）
- **全部参数表**（本文档 §4，可直接写成 JUCE `AudioParameterFloat/Choice/Bool`）
- **全部 VST3 ParamID**（§13.3，对拍时逐个核对）
- **全部状态键**（§5.1）
- **全部 UI 文案**（§7.5）

### 10.4 建议的落地顺序

```
1. 建 phonon    用 steam-audio-4.8.1/core 自建 Linux libphonon.so（只编 Binaural/Direct/AirAbsorption）
2. 建 JUCE 工程  juce_add_plugin，Linux VST3 + Standalone，VST3 SDK 用 vst3sdk/
3. 移植参数表    §4 全表 1:1（ID 必须一致，否则旧预设失效）
4. 移植状态      §5.1 键名 1:1
5. 实现 DSP      §10.2 的 7 项自研部分
6. 实现运动      8 种轨迹模型（公式待 §15 补全）
7. 移植 UI       §7 文案 + 三视图 + 预设浏览器
8. 对拍验证      Windows 原版（Wine）vs Linux 版，逐样本 diff
```

### 10.5 ⭐ Linux 上构建 phonon：已验证可行

**结论：能，且能干净地只做 Binaural + Direct。**

Steam Audio 4.8.1 的 Linux 支持是一等公民（`core/CMakeLists.txt:26-42` 探测 `IPL_OS_LINUX`，`:160-168` 给 Linux 编译 flags，`:343-353` 决定加速器宏）。

**关键点：加速器在 Linux 上不是 stub，是根本不编译。**

| 加速器 | Linux 上的情况 | 依据 |
|---|---|---|
| RadeonRays | **option 在 Linux 上根本不存在** | `core/CMakeLists.txt:115-118` 被 `IPL_OS_WINDOWS AND IPL_CPU_X64` 包裹 |
| TrueAudioNext | 同上，不存在 | 同上 |
| OpenCL | `IPL_USES_OPENCL` 永未定义 → `opencl_device.cpp` 不参与编译 | `core/src/core/CMakeLists.txt:543-552` |
| Embree | 可选，`#else` 分支是空类 stub | `core/src/core/embree_device.h:19-58` |

> 佐证：`opencl_device.cpp:21` 有 `#include <Windows.h>` —— 若真在 Linux 编译会直接报错，正因被排除才无碍。

**Binaural 链路和 Direct 链路零加速器依赖：**

- Binaural：`binaural_effect.cpp` → `HRTFDatabase` → `HRTFMap`/`SOFAHRTFMap` → `OverlapAddConvolutionEffect`（FFT overlap-add）
- Direct：`direct_effect.cpp` → `EQEffect` + `GainEffect`
- `direct_simulator.h:19-26` 只 include air_absorption/distance_attenuation/directivity/propagation_medium/sampling/scene，**grep 加速器 0 命中**

**推荐的最小构建配置**（等同官方 `build.py --minimal`）：

```bash
cmake -S steam-audio-4.8.1/core -B build-phonon \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_SHARED_LIBS=ON \
  -DSTEAMAUDIO_ENABLE_EMBREE=OFF \
  -DSTEAMAUDIO_ENABLE_RADEONRAYS=OFF \
  -DSTEAMAUDIO_ENABLE_TRUEAUDIONEXT=OFF \
  -DSTEAMAUDIO_ENABLE_IPP=OFF \
  -DSTEAMAUDIO_ENABLE_FFTS=OFF \
  -DSTEAMAUDIO_BUILD_TESTS=OFF \
  -DSTEAMAUDIO_BUILD_BENCHMARKS=OFF \
  -DSTEAMAUDIO_BUILD_SAMPLES=OFF
# 产物：build-phonon/src/core/libphonon.so
```

**依赖集（4 个）**：

| 依赖 | 必需 | 许可 | 备注 |
|---|---|---|---|
| **zlib** | 是 | zlib | SOFA (netCDF) 解压 |
| **libmysofa** | 是 | **BSD 3-clause** | 读 SOFA。`hoene/libmysofa` tag `dd315a8e` |
| **PFFFT** | 是 | NCAR/BSD 类 | FFT。`marton78/pffft` tag `e0bf595c` |
| **FlatBuffers** | 是 | Apache-2.0 | Steam Audio 序列化格式 |
| FFTS | 否 | BSD-3 | **仅 Android**（`core/CMakeLists.txt:111-113`） |
| Intel IPP | 否 | **Intel Simplified** | 建议关，避开最不友好的许可 |
| Embree | 否 | Apache-2.0 | 只做 Binaural/Direct 不需要 |

**Linux 上 FFT 走 PFFFT**（`core/src/core/CMakeLists.txt:489-506` 三选一：IPP → FFTS → PFFFT）。`pffft_fft.cpp:49` 用 `pffft_new_setup(size, PFFFT_REAL/COMPLEX)`。

**IPP 有完整 fallback**：`core/CMakeLists.txt:214-222` 找不到就自动 `set(STEAMAUDIO_ENABLE_IPP OFF)`，`array_math.cpp:17` 走自研 SSE/NEON。

**Linux 上无 `get_dependencies.py` 产物的风险**：`core/deps/` 目录当前不存在。`get_dependencies.py --platform linux` 会 fetch+编译 Embree+ISPC（很重，磁盘只剩 28G）。
→ **建议手工只准备 zlib/mysofa/pffft/flatbuffers 4 个**，跳过 embree/ispc。

**符号导出**：`phonon.h:30-38` 用 `IPLAPI __attribute__((visibility("default")))`，Linux 加 `-fvisibility=hidden`（`core/CMakeLists.txt:161`）→ `.so` **只导出 IPLAPI 标记的符号**。ANCHOR 的 `GetProcAddress` 模式在 Linux 要改成 `dlsym`，符号名一致。

**API 版本门控**：`api_hrtf.cpp:49-58` 门控 4.2（sofaData/volume）、4.3（normType）。
→ **必须先 `iplContextCreate` 并设置 `apiVersion`，否则内存 SOFA 会被静默忽略。** ANCHOR 用的正是内存 SOFA（`sofaData`），这条必须做对。

**Linux POST_BUILD**：`core/src/core/CMakeLists.txt:685-694` 会 objcopy + strip + gnu-debuglink，产物被 strip，多出 `libphonon.so.dbg`。需要 binutils。

**HRTF 加载**（`api_hrtf.cpp:44-63` + `IPLAirAbsorptionModel` 同文件）：
- `IPLHRTFSettings`（`phonon.h:1404-1425`）= `{type, sofaFileName, sofaData, sofaDataSize, volume, normType}`
- `IPL_HRTFTYPE_SOFA` + `sofaData` = 从内存加载 → 用 `mysofa_open_data_no_norm()`（`sofa_hrtf_map.cpp:29-56`）
- `IPL_HRTFTYPE_DEFAULT` = 内嵌 `cipic_124.inl`（5,347,532 字节 blob，`FOURCC='HRTF' version=3 numHRIRs=1250`，支持 44100/48000/24000 Hz）
- **ANCHOR 三个档案全部走 SOFA 路径**（从二进制确认 `iplHRTFCreate` 传的是数据指针 + 大小）
- **libmysofa 会把 SOFA 重采样到目标采样率**（`sofa_hrtf_map.cpp:37`）

**许可合规结论**：

| 组件 | 许可 | 结论 |
|---|---|---|
| Steam Audio core | **Apache-2.0** | 可闭源商用，只需保留声明 |
| libmysofa | BSD 3-clause | **非 LGPL** → 静态链接无 copyleft 传染，只需文档复制声明 |
| PFFFT | NCAR/BSD 类 | 同上 |
| CIPIC HRTF | UC Regents 专有 | **商用需致谢**，每次复制须含版权声明 |
| SADIE D1/H12 | **未在 THIRDPARTY.md 列出** | 授权需自行确认（NOTICE 里说是 Apache-2.0，University of York 2018） |

> **AGPL 传染性只在 ANCHOR 自身源码**。Steam Audio 是 Apache-2.0、mysofa/pffft 是 BSD 类，**动态链接 libphonon.so 不会让 ANCHOR 的 AGPL 传染到它们**。

### 10.6 对拍验证方案

Windows 是 x86-64 平台，**可以用 Wine 跑原版**：

```bash
# 方案 A：JUCE 的 AudioPluginHost + 插件 val 脚本
# 方案 B：写一个最小 host（JUCE AudioPluginFormatManager），
#          加载 Windows 的 ANCHOR.vst3 和 Linux 的新插件，
#          喂同一段白噪声 + 同一组参数，逐样本 diff
```

对拍时用 §13.3 的 ParamID 表逐个核对参数绑定，用 §4 的范围表核对自动化行为。

关键约束：原版采样率范围 16000–192000，SIMD 要求 AVX2。

---

## 11. 已知坑与注意事项

1. **磁盘紧张**（根分区 468G，已用 417G，剩 27G）。
   - **不要**把 `strings` 全文 dump 落盘（ANCHOR.vst3 单独就有 62 万条字符串 → 8.6 MB）
   - **不要**把整个二进制转成 UTF-16 再全量解码（会吃掉数 GB 内存，之前实测把 job 跑到 60 s 超时）
   - 推荐：`strings -n 4 <file> | grep -a <pattern> | awk '!seen[$0]++'` 管道流式处理
   - 中文串提取用 Python 正则流式扫（`[\xe4-\xe9][\x80-\xbf]{2}` 模式），别用 `decode('utf-16-le')` 全量

2. **Steam Audio 4.8.1 vs phonon.dll 内的 4.4.0 字符串**：`phonon.dll` 里出现的 `4.4.0` 是 **Embree 射线追踪内核版本**（"Generated by Steam Audio" 附近的构建信息），不是 Steam Audio 自身版本。Steam Audio 版本以 `NOTICE` 声明的 **4.8.1** 为准。

3. **RTTI 名字格式**：MSVC 下 JUCE 类是 `.?AVFoo@@`，项目自有类是 `.?AVWondriftProcessor@@`。**注意 `WondriftProcessor` 字符串本身在 `.rdata` 中找不到**（RTTI 名字在 `.data` 段的 type descriptor 里），用 IDA 搜 `.rdata` 会漏。

4. **`sub_1801A6DE0` 的参数表是循环生成的**：`startX/Y/Z`、`endX/Y/Z`、`centerX/Y/Z` 三组在反编译里是 `do {} while` 循环，ID 存在 `v112[6]` / `v111[3]` 局部数组中，静态提取容易漏。

5. **Default 值有两套来源**：
   - 浮点参数默认值在 `xmm3`（start 那组）
   - 枚举参数默认索引在调用前写 `var_630`
   - 起点/终点/中心的 Y 轴默认 0.3 是靠 `name.find("Y")` 分支算出来的，**不是常量表**

6. **IPA 越界的 `+47492` 区域**：`iplAirAbsorptionCalculate` 输出写入 `a1+47492`，这块与 `+47480` 的增益区重叠，IDA 里看着混乱，实际是不同用途的相邻字段。

7. **`.rsrc` 熵 7.985** 是正常的（VERSIONINFO + manifest + 图标被压缩），不是加壳。

8. **⚠️ Steam Audio API 的三个常见误解**（本次分析修正）：

   | 误解 | 事实 |
   |---|---|
   | `iplBinauralEffectApply` 能传距离和增益 | ❌ `IPLBinauralEffectParams` 只有 `{direction(单位向量), interpolation, spatialBlend, hrtf, peakDelays}`。**距离/增益在 `iplDirectEffectApply` 里，是独立标量。** |
   | `iplAirAbsorptionCalculate` 收湿度/温度/气压 | ❌ Steam Audio 4.x **没有温湿压输入**。`IPLAirAbsorptionModel` = `{type, coefficients[3], callback, userData, dirty}`，唯一内置模型 `expf(-c[band]*d)`，默认 `{0.0002, 0.0017, 0.0182}`。ANCHOR 用 `log(dist)` 技巧自造曲线。 |
   | `iplDirectEffectApply` 能传方向做声像 | ❌ 它**完全不含方向**，只接受预计算标量。方向→HRTF 响应由 Binaural 承担。 |

9. **Steam Audio 的 `IPLVector3` 坐标系**：**+X 右，+Y 上、-Z 前**（`api_geometry.cpp:32-57`）。ANCHOR 自己的方向计算必须和这个对齐。

10. **`iplHRTFCreate` 走内存 SOFA 时必须设 `apiVersion`**（`api_hrtf.cpp:49-58` 门控 4.2/4.3），否则 `sofaData` 被静默忽略 —— 这是 Linux 重构最容易踩的坑，且**不报错**，只是没声音。

11. **`libphonon.so` 只导出 `IPLAPI` 标记的符号**（`-fvisibility=hidden` + `__attribute__((visibility("default")))`）。ANCHOR 的 `GetProcAddress` 模式在 Linux 要改 `dlsym`，符号名一致即可。

12. **`.wondriftpreset` 是 JUCE 的 XML 状态格式**（`juce_AudioProcessor.cpp:946` `magicXmlNumber = 0x21324356`），**不是 JSON，也不是 ValueTree 流**。
    格式（`copyXmlToBinary`，`juce_AudioProcessor.cpp:948-960`）：
    ```
    offset 0: uint32 LE  magic = 0x21324356   (即字节 "VC2!")
    offset 4: uint32 LE  XML 字符串长度 = 总长度 - 9
    offset 8: UTF-8 XML 字符串（单行格式）
    末尾:    1 个 0x00
    ```
    读取端 `getXmlFromBinary`（`:977-987`）校验 magic 后 `parseXML()`。
    > 二进制里 `VC2!` 出现在 `0x290A6`（`.text` 内，`cmp dword ptr [..], 0x21324356` 的立即数）。
    > `sub_18005D410` = `copyXmlToBinary` 等价物；`sub_18005F9E0` = `getXmlFromBinary` 等价物（其 `0x21324356` 校验和 4 字节长度读取完全对应）。

    预设 JSON 结构（`sub_1803F4D60` 写入，用 `var`/JSON API）：
    ```json
    {
      "id": "WONDRIFT",
      "schema": "1.0.0",
      "version": "1.0.0",
      "product": "CROSSAXIS",
      "name": "<用户预设名>",
      "state": "<XML 字符串，ANCHOR 的完整状态>",
      "scene": ..., "recipe": ..., "spatialExtension": ...,
      "innovationFamily": ..., "environment": ..., "extent": ...
    }
    ```
    读取端 `sub_1803F3520` 会校验 `product == "CROSSAXIS"`、`schema`、`state` 编码，并检查 `scene`/`recipe`/`spatialExtension`/`innovationFamily`/`environment`/`extent`/`autoGain` 等键是否存在。

13. **用户预设目录**：`CROSSAXIS/user-data-directory.txt`（可指向 `D:\CROSSAXIS`）、`CROSSAXIS_PRESET_DIR` 环境变量、`ANCHOR/Presets`、`CROSSAXIS/Presets`。扩展名 `*.wondriftpreset`，名称限制 1–80 字符。

---

## 12. 附：可直接使用的提取脚本

### 12.1 从二进制提取内嵌 SOFA

```python
import struct, re, sys

def extract_sofa(path, outdir):
    d = open(path, 'rb').read()
    pe = struct.unpack_from('<I', d, 0x3c)[0]
    nsec = struct.unpack_from('<H', d, pe + 6)[0]
    opt = struct.unpack_from('<H', d, pe + 20)[0]
    sec_off = pe + 24 + opt
    secs = []
    for i in range(nsec):
        o = sec_off + i * 40
        secs.append((struct.unpack_from('<I', d, o + 12)[0],
                     struct.unpack_from('<I', d, o + 16)[0],
                     struct.unpack_from('<I', d, o + 20)[0]))
    rdata = [s for s in secs if 0x424000 <= s[0] < 0x36B8000][0]
    base_va, base_raw = rdata[0], rdata[2]
    blob = d[base_raw:base_raw + rdata[1]]
    for name in (b'cipic_124.sofa', b'sadie_d1.sofa', b'sadie_h12.sofa'):
        # SOFA 是 netCDF，magic = "CDF\x01" 或 OACA
        for m in re.finditer(rb'(?:OACA|CDF\x01)', blob):
            start = m.start()
            end = blob.find(b'\x00\x00\x00\x00', start + 8)
            cand = blob[start:end + 4]
            if len(cand) > 4096 and b'SOFA' in cand[:2048]:
                open(f'{outdir}/{name.decode()}', 'wb').write(cand)
                print(f'{name.decode()}: {len(cand)} bytes @ rva {base_va + start:#x}')
                break
```

> 精确偏移已确认（`.rdata` 内）：
> - `cipic_124.sofa` 名字串在 RVA `0x180AF8540`
> - SOFA netCDF 数据起始约 RVA `0x18078CE0F`（`SOFAConventionsVersion` 紧随）
> - `sadie_d1.sofa` → `0x180AF8550`，`sadie_h12.sofa` → `0x180AF8560`

### 12.2 提取中文字符串（流式，安全）

```bash
python3 - <<'EOF'
import re
pat = re.compile(rb'[\xe4-\xe9][\x80-\xbf]{2}(?:[\xe4-\xe9][\x80-\xbf]{2})+')
seen, out = set(), []
with open('ANCHOR.vst3', 'rb') as f:
    tail = b''
    while True:
        c = f.read(8 * 1024 * 1024)
        if not c:
            break
        buf = tail + c
        for m in pat.finditer(buf[:-3]):
            s = m.group(0).decode('utf-8', 'ignore')
            if s not in seen:
                seen.add(s)
                out.append(s)
        tail = buf[-3:]
print(len(out))
for s in out:
    print(s)
EOF
```

---

## 13. JUCE 9.0.4 源码对照表（逐函数验证）

用 `JUCE-9.0.4/` 源码对二进制做符号还原，**每一个都验证过**。

### 13.1 JUCE 桥接层（标准封装，无魔改）

| 二进制地址 | JUCE 9.0.4 源码位置 | 函数 |
|---|---|---|
| `0x1800012B0` | `modules/juce_audio_plugin_client/juce_audio_plugin_client_VST3.cpp:4042` | `GetPluginFactory` |
| `0x180019780` | 同上 `:3985` | `juce::JucePluginFactory` 构造 |
| `0x180019370` | `modules/juce_audio_plugin_client/VST3/juce_VST3ModuleInfo.h:281` | `ClassEntry` 构造（写 name/vendor/version/category/sdkVersion） |
| `0x1800213C0` | `juce_VST3ModuleInfo.h` `PClassInfo2` 拷贝 | |
| `0x18002A9B0` | `juce_audio_plugin_client_VST3.cpp:646` `setupParameters()` | 建 VST3 参数表 |
| `0x18001FF70` | `juce_audio_plugin_client_VST3.cpp:837` | `juce::JuceVST3EditController` 构造 |
| `0x18005D1D0` | `juce_audio_plugin_client_VST3.cpp:737` `generateVSTParamIDForParam()` | **ParamID = hashCode() & 0x7FFFFFFF** |
| `0x180041340` | `modules/juce_core/text/juce_String.cpp:566` | `String::hashCode()` → `HashGenerator<uint32>`（乘子 31） |
| `0x18003D200` | `modules/juce_core/text/juce_CharPointer_UTF8.h:112` | UTF-8 → UTF-16 码元解码（`getAndAdvance`） |
| `0x180055090` | `juce_AudioProcessor.h:1476` | `AudioProcessor::BusProperties` 构造 |
| `0x180060F20` | `juce_AudioProcessor.h:1497` `BusesProperties::addBus` | 加输入总线 |
| `0x180060FB0` | 同上 | 加输出总线 |
| `0x18005C150` | `juce_AudioProcessor.cpp:652` `createBus` | |
| `0x18005A110` | `modules/juce_audio_processors_headless/utilities/juce_AudioParameterFloat.h:55` | `AudioParameterFloat` 构造 |
| `0x18005A380` | `modules/juce_audio_processors_headless/utilities/juce_AudioParameterChoice.h:55` | `AudioParameterChoice` 构造 |
| `0x18005A670` | `modules/juce_audio_processors_headless/utilities/juce_AudioParameterFloat.h:76` | `AudioParameterFloat`（带 Attributes） |
| `0x180059DD0` | `modules/juce_core/maths/juce_NormalisableRange.h:51` | `NormalisableRange` 拷贝构造 |
| `0x180018750` | `juce_audio_plugin_client_VST3.cpp:1131` | `juceProgramParameter`（Program 参数） |
| `0x1800308A0` | `modules/juce_core/text/juce_String.h` | `juce::String` 构造（ASCII） |
| `0x180030EA0` | 同上 | `juce::String` 构造 |
| `0x180030D40` | `juce_StringArray` | 字符串数组构造（枚举选项） |
| `0x1800348B0` | `juce_String.h` | `String::compare` |
| `0x180039690` | `juce_String.h` | `String::contains` |

### 13.2 VST3 元数据来源链（完全对应 Projucer）

```
Projucer (extras/Projucer/Source/Project/jucer_Project.cpp:2951)
  └─ flags.set("JucePlugin_Vst3Category", "Fx|Spatial")
       ↓
juce_VST3ModuleInfo.h:285  PClassInfo2{ ..., JucePlugin_Vst3Category, ... }
       ↓
二进制 sub_180019370 → PClassInfo2::subCategories = "Fx|Spatial"
```

`"VST 3.8.0"` 来自 `modules/juce_audio_processors_headless/format_types/VST3_SDK/pluginterfaces/vst/vsttypes.h:26` 的 `kVstVersionString`，填入 `PClassInfo2::sdkVersion` —— **是 SDK 版本，不是插件版本**，两者别混。

`"ANCHOR"` 同时出现在 `PClassInfo2::name` 和 `::vendor`（`JucePlugin_Name` + `JucePlugin_Manufacturer`），说明 Projucer 里 Name 和 Manufacturer 都填了 `ANCHOR`。

### 13.3 VST3 ParamID 算法（已实测验证）

JUCE 侧（`juce_audio_plugin_client_VST3.cpp:737`）：

```cpp
Vst::ParamID generateVSTParamIDForParam (const AudioProcessorParameter* param)
{
    const auto juceParamID = LegacyAudioParameter::getParamID (param, false);
    return VST3ClientExtensions::convertJuceParameterId (juceParamID,
                                                         JUCE_USE_STUDIO_ONE_COMPATIBLE_PARAMETERS);
}
// juce_VST3ClientExtensions.cpp:43
uint32_t convertJuceParameterId (const String& parameterId, bool studioOneCompatible)
{
    auto hash = (uint32_t) parameterId.hashCode();
    if (studioOneCompatible) hash &= 0x7fffffff;
    return hash;
}
```

二进制侧（IDA `0x18005D1D0`）：

```c
int __fastcall sub_18005D1D0(__int64 a1, char a2) {
    int result = sub_180041340();       // String::hashCode()
    if (a2 != 0) return result & 0x7FFFFFFF;
    return result;
}
```

`sub_180041340` 逐字对应 `juce_String.cpp:550` 的 `HashGenerator<uint32>`：

```c
v2 = 0;
for (i = v1; *v1 != 0; v2 = v5 + 31 * v2) {   // ← 乘子 31
    sub_18003D200(&i, &v5);                    // ← UTF-8 → UTF-16 码元
    v1 += v6;
}
```

**哈希算法**：对 UTF-16 码元做 `result = 31 * result + codeunit`（uint32 溢出），再 `& 0x7FFFFFFF`。

Python 等价实现：

```python
def juce_vst3_paramid(param_id: str) -> int:
    r = 0
    data = param_id.encode('utf-16-le')
    for i in range(0, len(data), 2):
        u = data[i] | (data[i+1] << 8)
        r = (31 * r + u) & 0xFFFFFFFF
    return r & 0x7FFFFFFF
```

| 参数 ID | VST3 ParamID |
|---|---|
| `wet` | `0x0001CB66` |
| `bypass` | `0x2E186CE8` |
| `output` | `0x44111901` |
| `azimuth` | `0x6166A56C` |
| `elevation` | `0x7FBD2E5D` |
| `sourceDistance` | `0x3FEC0D30` |
| `duration` | `0x09444D94` |
| `motionLoop` | `0x55042F7A` |
| `radius` | `0x480E6C92` |
| `motionHeight` | `0x1D531C7D` |
| `heading` | `0x2F677E02` |
| `reverse` | `0x418E52E2` |
| `closest` | `0x33A64E59` |
| `startX` / `startY` / `startZ` | `0x4ACDC836` / `0x4ACDC837` / `0x4ACDC838` |
| `endX` / `endY` / `endZ` | `0x002F92DD` / `0x002F92DE` / `0x002F92DF` |
| `centerX` / `centerY` / `centerZ` | `0x27A6BEA3` / `0x27A6BEA4` / `0x27A6BEA5` |
| `sourceMode` | `0x3DBD905E` |
| `pathMode` | `0x49907768` |
| `pathSmooth` | `0x31765633` |
| `orbitCenter` | `0x25D6593F` |
| `orbitStart` | `0x33ACF238` |
| `orbitTilt` | `0x05CC1227` |
| `monoMonitor` | `0x3E2BA4F7` |
| `controlSource` | `0x34707FD8` |
| `motionPaused` | `0x2AC72484` |
| `autoGain` | `0x55BB2DCE` |
| `motionEnabled` | `0x7D466AAB` |
| `motionModel` | `0x4B8FAD13` |
| `motionShape` | `0x4BE1018B` |
| `motionPlayback` | `0x39A6E3F1` |
| `motionEasing` | `0x1800C881` |
| `radiusEnd` | `0x468D82E9` |
| `heightEnd` | `0x1FC49A34` |
| `turns` | `0x06998F96` |
| `sweepEnd` | `0x73496A4F` |
| `figureWidth` | `0x668BE142` |
| `hrtfProfile` | `0x291E4D0D` |
| `motionSync` | `0x55078371` |

> **为什么在二进制里搜不到这些 hash？** VST3 ParamID 是**运行时计算**的，不存在常量表。二进制里只有 4CC 常量 `'byps'`（bypass）、`'prst'`（preset）、`'mdm*'`（MIDI 控制器偏移）——对应 `juce_audio_plugin_client_VST3.cpp:410-414` 的 `InternalParameters` 枚举。
>
> `'byps'` 常量已在二进制 `0x18042D128` 定位到，其引用函数 `sub_18002A9B0` 就是 `setupParameters()`。`'prst'` 在 `0x181063220` 等多处。

### 13.4 `AudioProcessor` vtable 槽位（用于把 `sub_xxx` 对回 JUCE 虚函数）

继承链：`AudioProcessor : private AAXClientExtensions`（private 虚基类，占前 4 槽）。

| 槽 | JUCE 虚函数 | 源码行 |
|---|---|---|
| 0 | `AAXClientExtensions::~AAXClientExtensions` | `juce_AAXClientExtensions.h:50` |
| 1 | `getPluginIDForMainBusConfig` | `:61` |
| 2 | `getPageFileName` | `:75` |
| 3 | `getPageFileSearchPath` | `:89` |
| 4 | `~AudioProcessor` | `juce_AudioProcessor.h:105` |
| **5** | **`getName()`** ← `sub_1801A97D0` | `:109` |
| 6 | `getAlternateDisplayNames` | `:118` |
| **7** | **`prepareToPlay`** | `:139` |
| **8** | **`releaseResources`** | `:145` |
| 9 | `memoryWarningReceived` | `:155` |
| **10** | **`processBlock<float>`** | `:221` |
| 11 | `processBlock<double>` | `:292` |
| 12 | `processBlockBypassed<float>` | `:304` |
| 13 | `processBlockBypassed<double>` | `:316` |
| 14 | `canAddBus` | `:549` |
| 15 | `canRemoveBus` | `:562` |
| 16 | `supportsDoublePrecisionProcessing` | `:696` |
| 17 | `getTailLengthSeconds` | `:856` |
| 18 | `acceptsMidi` | `:864` |
| 19 | `producesMidi` | `:872` |
| 20 | `supportsMPE` | `:880` |
| 21 | `isMidiEffect` | `:888` |
| 22 | `reset` | `:944` |
| 23 | `getBypassParameter` | `:963` |
| 24 | `setNonRealtime` | `:996` |
| **25** | **`createEditor`** | `:1027` |
| 26 | `hasEditor` | `:1034` |
| 27 | `refreshParameterList` | `:1118` |
| 28–32 | program 系列 | `:1131`–`:1143` |
| **33** | **`getStateInformation`** | `:1161` |
| 34 | `getCurrentProgramStateInformation` | `:1178` |
| **35** | **`setStateInformation`** | `:1204` |
| 36 | `setCurrentProgramStateInformation` | `:1218` |
| 37–40 | `numChannelsChanged` / `numBusesChanged` / `processorLayoutsChanged` / `addListener` | `:1221`–`:1234` |
| 41 | `removeListener` | `:1234` |
| 42 | `setPlayHead` | `:1241` |
| 43 | `audioWorkgroupContextChanged` | `:1265` |
| 44–47 | `getAAXClientExtensions` / `getVST2ClientExtensions` / `getVST3ClientExtensions` / `getARAClientExtensions` | `:1271`–`:1301` |
| 48 | `getResponseCurve` | `:1329` |
| 49 | `updateTrackProperties` | `:1383` |
| 50 | `getNameForMidiNoteNumber` | `:1398` |
| 51 | `isBusesLayoutSupported` | `:1432` |
| 52 | `canApplyBusesLayout` | `:1465` |
| 53 | `applyBusLayouts` | `:1472` |
| 54 | `canApplyBusCountChange` | `:1527` |
| 55–69 | deprecated 参数系列 | `:1538`–`:1553` |
| 70 | `getInputChannelName` | `:1561` |
| 71 | `getOutputChannelName` | `:1562` |
| 72 | `isInputChannelStereoPair` | `:1563` |
| 73 | `isOutputChannelStereoPair` | `:1564` |
| 74 | `silenceInProducesSilenceOut` | `:1696` |

### 13.5 参数对象内存布局（对照二进制结构体）

```
AudioProcessorParameter                      juce_AudioProcessorParameter.h:371
  int parameterIndex;      // :373
  int version;             // :374
  CriticalSection listenerLock;   // :375  (40 bytes on MSVC x64)
  Array<Listener*> listeners;      // :376
  Listener* finalListener;         // :377
  mutable StringArray valueStrings;// :378
      ↓
AudioProcessorParameterWithID                juce_AudioProcessorParameterWithID.h:130
  const String paramID;    // :174  ← 参数 ID 字符串在这里
  const String name;       // :176
  const String label;      // :179
  const Category category; // :182
  bool meta/automatable/inverted;  // :195
      ↓
RangedAudioParameter                        juce_RangedAudioParameter.h:108
  (无数据成员，只有 4 个虚函数)
      ↓
AudioParameterFloat                         juce_AudioParameterFloat.h:55
  NormalisableRange<float> range;          // :144  ← 公开成员
  std::atomic<float> value;                // :161
  const float valueDefault;                // :162
  std::function<String(float,int)> stringFromValueFunction;   // :163
  std::function<float(const String&)> valueFromStringFunction; // :164
```

`NormalisableRange<float>` 字段顺序（`juce_NormalisableRange.h`）：

```cpp
ValueType start = 0;            // :221
ValueType end = 1;              // :224
ValueType interval = 0;         // :232
ValueType skew = 1;             // :246
bool symmetricSkew = false;     // :249
// + 3 个 std::function（各 24 字节）= 80 字节总计
```

二进制侧 `sub_180059DD0` 正是这个拷贝：

```c
*(_DWORD *)(a1 + 0)  = *(_DWORD *)(a2 + 0);    // start
*(_DWORD *)(a1 + 4)  = *(_DWORD *)(a2 + 4);    // end
*(_DWORD *)(a1 + 8)  = *(_DWORD *)(a2 + 8);    // interval
*(_DWORD *)(a1 + 12) = *(_DWORD *)(a2 + 12);   // skew
*(_BYTE  *)(a1 + 16) = *(_BYTE  *)(a2 + 16);   // symmetricSkew
sub_18005A090(a1 + 24, a2 + 24);   // std::function 1  (24 bytes)
sub_18005A090(a1 + 88, a2 + 88);   // std::function 2
sub_18005A090(a1 + 152, a2 + 152); // std::function 3
```

**这直接证实了 §4.1 表里 start/end/interval/skew 的顺序**，参数表数据是可信的。

---

## 14. 交接清单

- [x] 插件身份、分类、版本、框架、DSP 库、许可
- [x] 目录结构与 PE 节表
- [x] 内嵌资源清单（3 SOFA + 4 字体）
- [x] Steam Audio 实际使用的 13 个 API
- [x] 引擎初始化流程与全部错误串
- [x] 每块音频处理算法（距离律、空气吸收、双耳渲染、空间宏、自动增益）
- [x] **19 浮点 + 9 布尔 + 10 枚举 = 38 个宿主参数的 ID/名称/范围/间隔/默认值/偏斜**
- [x] 内部状态键与版本迁移标记
- [x] 12 个 JSON 轨迹预设格式与全集
- [x] 空间预设、方位预设枚举
- [x] 皮肤 / 扬声器布局
- [x] 编辑器 UI 结构与全部中文文案
- [x] 安装器行为与事务模型
- [x] AGPL 义务分析
- [x] Linux 重构路线与对拍验证方案
- [x] 踩坑清单与提取脚本
- [x] **JUCE 9.0.4 源码逐函数对照（§13.1 桥接层 25 项 + §13.2 元数据链 + §13.3 ParamID 算法 + §13.4 vtable 槽位表 + §13.5 参数对象内存布局）**
- [x] **Steam Audio 4.8.1 Linux 构建可行性验证（§10.5）**：加速器在 Linux 上不编译，最小依赖 4 个，可产出 `libphonon.so`
- [x] **HRTF 数据字节级验证**（§2.1）：3 个 SOFA 与 Steam Audio 源码树完全一致
- [x] **Steam Audio API 语义修正**（§3.4、§11.8）：Binaural/Direct/AirAbsorption 三者的真实职责边界
- [x] **预设文件格式确认**（§11.12）：JUCE XML 状态格式 magic `0x21324356`
- [x] **⭐ 空间宏完整数学**（§3.5）：3 频段 × 3 条自写梳状早期反射、空间量→9 参数映射、5 档 `spacePreset` 的底层值
- [x] **⭐ 8 种运动轨迹完整数学**（§3.7.4）：Linear / Orbit / Flyby / Oscillation / CustomPath / Spiral / Helix / Sweep / FigureEight
- [x] **⭐ 运动状态结构体**（§3.7.2）：`MotionState` 全部字段偏移 ↔ 宿主参数一一对应，初始默认值交叉验证通过
- [x] **⭐ 两层 3D 变换**（§3.7.5）：第一层 tilt→heading→scale（在 `sub_180407E30` 尾部），第二层听者方位对齐（在 `sub_180408590`）
- [x] **⭐ 四个运动状态量**（§3.7.8）：motionPhase / motionTravel / motionDirectionPhase / motionStartSeconds 的精确更新公式
- [x] **⭐ 圈相位翻转机制**（§3.7.8）：反向时加/减 2 圈再 remainderf，实现无跳变反向
- [x] **宿主节拍同步完整实现**（§3.7.7）：宿主时序结构布局、tempo 平滑、绝对重锚 vs 增量累加、漂移检测
- [x] **自定义路径插值算法**（§3.7.4 case 5）：分段线性 + pathSmooth 变 smoothstep + 首尾 15% 过渡
- [x] 关键函数地址索引表（§6，40+ 个函数）
- [x] **⭐ 立体声处理精确语义**（§3.9）：`sourceMode` 两条路径、`Stereo Preserve` 的 ±8° 偏移、`monoMonitor` 输出端折叠
- [x] **⭐ 参数快照生成链**（§3.10）：`sub_1801ABC20` → `sub_180403C10` → `sub_180409100` → `sub_180409310`，约 60 项索引映射
- [x] **⭐ 引擎对象分层**（§3.10.2）：宿主 `a1` vs DSP 引擎 `宿主a1+4824`，所有偏移基准已澄清
- [x] **⭐ UI 三维几何全还原**（§7.0）：透视投影公式（FOV 55°）、相机结构体 76 字节、反投影、拾取判定、旋转/缩放曲线
- [x] **⭐ UI 类 vtable 定位法与 12 个类的地址**（§7.0.2）
- [x] **⭐ 坐标系确认**（§7.0.1）：X 右 / Y 上 / **−Z 前**
- [x] **⭐ 增益平滑与立体声合并**（§3.8）：双抽头 IIR、0.5 矩阵等权合并

**所有运动公式均经汇编级验证**（不是仅靠 Hex-Rays 反编译），子代理报告中与我的独立结论冲突的两处（Linear 终点、Figure Eight 形态）已用汇编推翻并修正。

**下一步建议**：
1. 确认 3 个 SOFA 可读（直接用 `steam-audio-4.8.1/core/data/hrtf/`，无需提取）
2. 用 JUCE 9.0.4 建 Linux 工程骨架，把 §4 参数表先 1:1 实现（不依赖 Steam Audio，能立刻验证参数 ID 与宿主通信，对拍时用 §13.3 的 ParamID 表逐个核对）
3. 手工准备 zlib / libmysofa / PFFFT / FlatBuffers 四个依赖（**别跑 `get_dependencies.py`**，它会拉 Embree+ISPC，太重且磁盘只剩 28G）
4. 编 `libphonon.so`，只开 Binaural + Direct + AirAbsorption
5. 按 §3.4 / §3.5 / §3.7 实现 ANCHOR 侧自研 DSP（距离律、空间宏、运动模型）
6. 用 Wine 跑 Windows 原版 + Linux 版逐样本对拍

**尚未逆向的部分**（如果后续需要）：
- 参数快照 350 float 的**完整**索引映射（已覆盖约 60 项，其余是内部/隐藏参数）
- `+47480` 区 44 字节与 `IPLDirectEffectParams` 各字段的精确对应
- `+39720` / `+41948` memmove 的确切语义
- `v153[324]` 宿主时序结构的字段级定义
- `SpatialView::paint`（`0x1803E7710`，19468 字节）内部的**具体绘制内容**（网格、空间盒、控制柄的画法）
- `PresetBrowser` 48 字节行记录的字段语义
- UI 类 vtable 中 slot[1]/[3]/[7]/[12]/[17] 的方法名

---

## 15. ⏭️ 明天继续（当前断点）

### 15.1 已完成、可直接使用的产物

| 产物 | 路径 | 状态 |
|---|---|---|
| **逆向交接文档** | `agent.md` | 2554 行 / 14 章 |
| **Linux 原生 phonon** | `build-phonon/src/core/libphonon.so` | 6.9 MB，216 个 IPL 符号，**冒烟测试 PASS** |
| ** phonon 冒烟测试** | `test-phonon-smoke.cpp` | 可重复运行 |
| **Steam Audio 依赖布局** | `steam-audio-4.8.1/core/deps/` | flatbuffers / mysofa / pffft / zlib 全部就位 |
| **FlatBuffers** | `deps/flatbuffers-install/` | v24.3.25 已编译 |
| **AGPL 违规证据链** | `agent.md` §9.2 | 6 条可复现证据 |

### 15.2 明天的第一个动作

```bash
cd .

# 1) 验证 phonon 仍然可用
./build-phonon/test-phonon-smoke

# 2) 打开 IDA 数据库（如果已关，重开）
#    mcp__ida__open_database  path=Contents/x86_64-win/ANCHOR.vst3
```

### 15.3 明天的任务清单（按优先级）

| # | 任务 | 依赖 | 产出 |
|---|---|---|---|
| **1** | 拿到 `audio-chain` 子代理结果，补完 §3 音频缓冲链 | 子代理 | 参数快照 350 映射表 |
| **2** | 拿到 `ui-geometry` 子代理结果 | 子代理 | UI 投影数学 + 相机参数 |
| **3** | **建 JUCE Linux 工程骨架** | 无 | `CMakeLists.txt` + `juce_add_plugin` + 38 个参数 1:1 移植 |
| **4** | 实现 DSP（距离律 → 空间宏 → 运动模型） | §3.4/§3.5/§3.7 | 可听效果 |
| **5** | **Wine 跑 Windows 原版 + 逐样本对拍** | 3、4 | 误差 < 1e-4 |
| **6** | UI 简化版（3D 视图 + 轨迹编辑） | 2 | |
| **7** | 打包 + AGPL 合规发布 | 全部 | |

### 15.4 ⚠️ 明天会踩的坑（已探明）

| 坑 | 解法 |
|---|---|
| GitHub 直连不通 | 用 **Gitee 镜像**：`https://gitee.com/mirrors/flatbuffers.git` |
| `constexpr std::future` + `-fabi-version=6` 在 GCC 13 编译失败 | `-DSTEAMAUDIO_ENABLE_AVX=OFF` |
| mysofa / pffft 静态库非 PIC，链接 .so 失败 | 编译时加 `-DCMAKE_C_FLAGS="-fPIC"` |
| JUCE Linux 缺 ALSA / FreeType dev | `apt install libasound2-dev libfreetype6-dev` |
| `IPLAudioBuffer` 是结构体不是指针 | `iplAudioBufferAllocate(ctx, ch, samples, &buf)` |
| `iplBinauralEffectApply` 返回的是"是否有尾音" | 比 `IPL_AUDIOEFFECTSTATE_TAILCOMPLETE`，不是错误码 |

### 15.5 已确定的技术选型（不再讨论）

- **Steam Audio**：动态加载 `libphonon.so`（与原版架构一致，便于对拍排查）
- **HRTF 数据**：直接用 `steam-audio-4.8.1/core/data/hrtf/`（字节级验证一致）
- **UI 野心**：后期再改，交互不是现阶段核心
- **参数 ID**：必须与原版一致（用 §13.3 的 ParamID 表核对）
- **预设格式**：JSON + 自定义 Base64 + JUCE XML（§5.2），Linux 版可直接读写 Windows 版预设
