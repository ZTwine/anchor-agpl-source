# Steam Audio 4.8.1 — Linux 构建可行性与依赖勘察报告

**源码根**：`steam-audio-4.8.1/core/`
**勘察方式**：纯只读（grep / read / head）。**未执行**任何 configure / cmake / make / install。磁盘占用 0 增量。

---

## 0. 核心结论（TL;DR）

| 问题 | 结论 |
|---|---|
| Linux 上能否构建 phonon？ | **能**。`IPL_OS_LINUX` 是官方支持的一等平台，`core/doc/build-instructions.rst:50-54` 明确列出 Linux 编译要求。 |
| 能否只做 Binaural + Direct（不走路径化/反射）？ | **能，且非常干净**。Embree / RadeonRays / OpenCL / TrueAudioNext 在 Linux 上全部**不在 CMake 源文件列表里**（不是 stub 编译，而是根本不参与构建），`simulation_manager` 只在 `enableIndirect`/`enablePathing` 分支才触碰它们。 |
| 最小依赖集 | **libmysofa + zlib + FlatBuffers + PFFFT**（4 个必须）+ 可选 Intel IPP。Embree/ISPC/FFTS/RadeonRays/OpenCL/TAN **全部可关**。 |
| 产物名 | `libphonon.so`（`BUILD_SHARED_LIBS=ON` 时）。`core/src/core/library.cpp:52-58` 的 `gLoadingBinaryNames` 里写死 `"libphonon.so"`，与之一致。 |
| HRTF 数据 | **自带全部 3 个**：`cipic_124.sofa` / `sadie_d1.sofa` / `sadie_h12.sofa` 都在 `core/data/hrtf/`。但注意：内嵌进 `.so` 的不是 `.sofa`，是转换后的二进制 blob `cipic_124.inl`。 |

**推荐 Linux 最小构建配置（供后续实际构建时使用）：**
```
-DSTEAMAUDIO_ENABLE_EMBREE=OFF
-DSTEAMAUDIO_ENABLE_RADEONRAYS=OFF
-DSTEAMAUDIO_ENABLE_TRUEAUDIONEXT=OFF
-DSTEAMAUDIO_ENABLE_IPP=OFF        # 或 ON（Linux 有 IPP 预编译）
-DSTEAMAUDIO_ENABLE_FFTS=OFF
-DSTEAMAUDIO_BUILD_TESTS=OFF -DSTEAMAUDIO_BUILD_BENCHMARKS=OFF -DSTEAMAUDIO_BUILD_SAMPLES=OFF
-DBUILD_SHARED_LIBS=ON
```
这与官方 `core/build/build.py:155-165` 的 `--minimal` 路径完全一致。

---

## 1. 构建系统

### 1.1 `core/CMakeLists.txt`（424 行）—— 顶层

**结构**：
| 行号 | 内容 |
|---|---|
| `15-17` | `cmake_minimum_required(VERSION 3.17)` / `project(Phonon VERSION 4.8.1)` |
| `26-42` | OS 探测 → `IPL_OS_WINDOWS` / `IPL_OS_LINUX` / `IPL_OS_MACOS` / `IPL_OS_ANDROID` / `IPL_OS_IOS` / `IPL_OS_WASM` |
| `44-76` | CPU 探测 → `IPL_CPU_X86` / `IPL_CPU_X64` / `IPL_CPU_ARMV8` / `IPL_CPU_ARMV7` |
| `83-118` | **全部 `option()` 定义**（见下表） |
| `126-201` | 各平台编译/链接 flags（Linux 段在 `160-168`） |
| `204-310` | 依赖查找（`find_package`）与优雅降级 |
| `312-320` | 可选的 `CMakeListsInternal.txt`（Valve 内部版；开源版不存在） |
| `322-357` | 由 option 推导 `-DIPL_*` 宏 |
| `364-385` | `add_subdirectory(src/core)` + tests/itest/benchmarks/samples/docs |
| `392-424` | CPack 打包配置 |

**`grep -n "option("` 全部结果**（`core/CMakeLists.txt`）：

```
84:option(BUILD_SHARED_LIBS "Build shared libraries instead of static." ON)
87:option(STEAMAUDIO_ENABLE_OCTAVE_BANDS "Enable octave band support (experimental)." OFF)
89:option(STEAMAUDIO_BUILD_TESTS "Build unit tests." ON)
90:option(STEAMAUDIO_BUILD_BENCHMARKS "Build benchmarks." ON)
91:option(STEAMAUDIO_BUILD_SAMPLES "Build samples." ON)
94:    option(STEAMAUDIO_BUILD_ITESTS "Build interactive tests." ON)
95:    option(STEAMAUDIO_BUILD_DOCS "Build documentation." ON)
99:option(STEAMAUDIO_STATIC_RUNTIME "Statically link against the C/C++ runtime library." ON)
102:    option(STEAMAUDIO_ENABLE_AVX "Enable AVX intrinsics." ON)
106:    option(STEAMAUDIO_ENABLE_IPP "Enable Intel IPP for FFT and vector math operations." ON)
107:    option(STEAMAUDIO_ENABLE_MKL "Enable Intel MKL support for linear algebra operations." OFF)
108:    option(STEAMAUDIO_ENABLE_EMBREE "Enable Intel Embree support for ray tracing." ON)
112:    option(STEAMAUDIO_ENABLE_FFTS "Enable FFTS for FFT operations." OFF)
116:    option(STEAMAUDIO_ENABLE_RADEONRAYS "Enable AMD Radeon Rays support for GPU-accelerated ray tracing." ON)
117:    option(STEAMAUDIO_ENABLE_TRUEAUDIONEXT "Enable AMD TrueAudio Next support for GPU-accelerated convolution." ON)
```

**重要**：这些 option 有**平台条件包裹**。在 Linux 上实际生效的是：
- `STEAMAUDIO_ENABLE_IPP`（`105` 行条件含 `IPL_OS_LINUX`）→ 默认 **ON**
- `STEAMAUDIO_ENABLE_EMBREE`（`105` 行条件含 `IPL_OS_LINUX`）→ 默认 **ON**（需 Embree+ISPC 存在，否则 `250-257` 行自动关掉）
- `STEAMAUDIO_ENABLE_MKL` → 默认 OFF
- `STEAMAUDIO_ENABLE_AVX`（`101` 行含 Linux）→ 默认 **ON**
- `STEAMAUDIO_ENABLE_FFTS`（`111` 行 **仅 Android**）→ Linux 上**该 option 根本不存在**
- `STEAMAUDIO_ENABLE_RADEONRAYS`（`115` 行 **仅 `IPL_OS_WINDOWS AND IPL_CPU_X64`**）→ **Linux 上该 option 不存在**
- `STEAMAUDIO_ENABLE_TRUEAUDIONEXT`（同 `115` 行条件）→ **Linux 上该 option 不存在**

> **不存在 `STEAMAUDIO_BUILD_PHONON` / `STEAMAUDIO_STATIC_LIB` / `STEAMAUDIO_LINUX_*`** 这类 option。静态库用标准的 `BUILD_SHARED_LIBS=OFF` 控制；Linux 相关行为全部由 `IPL_OS_LINUX` 硬编码分支决定。

### 1.2 `core/src/core/CMakeLists.txt`（1030 行）—— 库本体

| 行号 | 内容 |
|---|---|
| `21-22` | `configure_file` 生成 `phonon_version.h` / `phonon.rc` |
| `29-65` | FlatBuffers schema 编译（13 个 `.fbs`）+ `fbschemas` target |
| `72-121` | ISPC 内核（**仅 Embree 开启时**），产出 `ispckernels` STATIC lib |
| `128-140` | OpenCL kernel 嵌入（**仅 RadeonRays 开启时**） |
| `147-171` | `hrtf2sh` 工具（**仅 Windows x64**） |
| `178-179` | `add_library(hrtf OBJECT hrtf.cpp)` —— 内嵌 HRTF blob |
| `186-459` | `add_library(core OBJECT ...)` —— 全部核心源文件清单 |
| `461-591` | 条件性 `target_sources`：IPP/FFTS/PFFFT/AVX/Embree/RR/TAN |
| `593-642` | include 目录 + `target_link_libraries` |
| `657-661` | **phonon 目标定义**（SHARED / STATIC） |
| `663` | `target_link_libraries(phonon PRIVATE core hrtf)` |
| `677-679` | Linux 链接选项 `-Wl,--exclude-libs,ALL` |
| `685-694` | Linux x86/x64：POST_BUILD 抽取调试符号（`objcopy`/`strip`） |
| `701-978` | POST_BUILD 拷贝到 fmod / wwise / unity / unreal |
| `985-1028` | install 规则 |

---

## 2. phonon 库的产物

### 2.1 目标定义 —— `core/src/core/CMakeLists.txt:657-663`

```cmake
if (BUILD_SHARED_LIBS AND NOT IPL_OS_IOS)
    add_library(phonon SHARED pch.cpp)
else()
    add_library(phonon STATIC pch.cpp)
endif()

target_link_libraries(phonon PRIVATE core hrtf)
```

**Linux 下会生成 `.so`**：`BUILD_SHARED_LIBS` 默认 `ON`（`core/CMakeLists.txt:84`），且 `IPL_OS_LINUX` 不等于 `IPL_OS_IOS`，所以走 `add_library(phonon SHARED ...)` → CMake 默认前缀 `lib` + 后缀 `.so` → **`libphonon.so`**。

### 2.2 三层目标结构

| 目标 | 类型 | 内容 | 位置 |
|---|---|---|---|
| `core` | `OBJECT` | ~330 个 .cpp/.h（真正干活的代码） | `CMakeLists.txt:186-459` |
| `hrtf` | `OBJECT` | `hrtf.cpp`（含 `cipic_124.inl` 内嵌 HRTF） | `CMakeLists.txt:178-179` |
| `phonon` | `SHARED`（Linux） | 只含 `pch.cpp`，链接 `core` + `hrtf` | `CMakeLists.txt:658,663` |

> `phonon` 目标本身只编译一个 `pch.cpp`（预编译头 TU），真正的符号来自 `core` 与 `hrtf` 两个 OBJECT 库。

### 2.3 交叉验证 —— `core/src/core/library.cpp:40-60`

```c
#elif defined (IPL_OS_MACOSX)
const char* gLoadingBinaryNames[] = { "libphonon.dylib", ... };
#else
const char* gLoadingBinaryNames[] = {
    "libphonon.so",
    "phonon_test",
    "phonon_perf",
};
```
Linux 分支明确写死 `"libphonon.so"`。

### 2.4 Linux 专属链接设置

`core/src/core/CMakeLists.txt:597-605, 640-642`：
```cmake
elseif (IPL_OS_LINUX)
    target_link_libraries(core PUBLIC m dl pthread)
...
if (IPL_OS_LINUX)
    target_link_libraries(core PUBLIC -Wl,--start-group)
...
if (IPL_OS_LINUX)
    target_link_libraries(core PUBLIC -Wl,--end-group)
```
以及 `core/CMakeLists.txt:160-168`：
```cmake
if (IPL_OS_LINUX)
    add_compile_options(-fPIC -g -fvisibility=hidden -Wl,--no-undefined)
    if (IPL_CPU_X86)
        add_compile_options(-m32 -mfpmath=sse -march=native)
    endif()
    if (STEAMAUDIO_ENABLE_AVX)
        add_compile_options(-fabi-version=6)
    endif()
endif()
```
注意 `-fvisibility=hidden` —— 公开 API 靠 `IPLAPI __attribute__((visibility("default")))`（`core/src/core/phonon.h:34`）导出。

### 2.5 无 SOVERSION / VERSION 属性

`grep -n "set_target_properties\|OUTPUT_NAME"` 结果中，`phonon` 目标**没有** `SOVERSION`/`VERSION`/`OUTPUT_NAME` 设置（只有 `phonon_bundle` 有 `OUTPUT_NAME phonon`，`CMakeLists.txt:667-668`）。所以 `libphonon.so` 无版本号后缀。

---

## 3. 平台条件编译 —— Linux 支持情况

### 3.1 平台宏定义 —— `core/src/core/platform.h:21-42`

```c
#if defined(_WIN32)
#define IPL_OS_WINDOWS
#elif defined(__linux__)
#if defined(__ANDROID__)
#define IPL_OS_ANDROID
#else
#define IPL_OS_LINUX
#endif
#elif defined(__APPLE__)
...
```
整个 core 源码中 **`__linux__` 只在此处出现一次**（`grep -rn "__linux__"` 唯一命中）。**没有 `JUCE_LINUX`**（Steam Audio core 不依赖 JUCE；JUCE 只在 `unity/` 集成层）。

### 3.2 三个加速器在 Linux 上的真实状态 —— **不是 stub，是根本不编译**

这是本报告最重要的一节。关键点在 `core/src/core/CMakeLists.txt`：

**Embree**（`527-541`）：
```cmake
if (STEAMAUDIO_ENABLE_EMBREE)
    target_sources(core PRIVATE
        embree_device.h  embree_device.cpp
        embree_static_mesh.h  embree_static_mesh.cpp
        embree_instanced_mesh.h  embree_instanced_mesh.cpp
        embree_scene.h  embree_scene.cpp
        embree_reflection_simulator.h  embree_reflection_simulator.cpp
        embree_reflection_simulator.ispc)
endif()
```

**OpenCL**（`543-552`）：
```cmake
if (STEAMAUDIO_ENABLE_RADEONRAYS OR STEAMAUDIO_ENABLE_TRUEAUDIONEXT)
    target_sources(core PRIVATE
        opencl_device.h  opencl_device.cpp
        opencl_buffer.h  opencl_buffer.cpp
        opencl_kernel.h  opencl_kernel.cpp)
endif()
```

**RadeonRays**（`554-572`）：`radeonrays_device.*`, `radeonrays_static_mesh.*`, `radeonrays_scene.*`, `opencl_energy_field.*`, `radeonrays_reflection_simulator.*`, `opencl_impulse_response.*`, `opencl_reconstructor.*`

**TrueAudioNext**（`574-581`）：`tan_device.*`, `tan_convolution_effect.*`

> **在 Linux 上**：`STEAMAUDIO_ENABLE_RADEONRAYS` / `STEAMAUDIO_ENABLE_TRUEAUDIONEXT` 的 option **压根不存在**（`core/CMakeLists.txt:115-118` 限定 `IPL_OS_WINDOWS AND IPL_CPU_X64`），所以 `IPL_USES_OPENCL` / `IPL_USES_RADEONRAYS` / `IPL_USES_TRUEAUDIONEXT` 三个宏**永不被定义**（`core/CMakeLists.txt:343-353`）。
>
> → **`opencl_device.cpp` / `radeonrays_device.cpp` / `tan_device.cpp` 在 Linux 上根本不参与编译**。这比 stub 更干净：不存在 `#include <Windows.h>` 之类的 Linux 编译错误。
>
> 佐证：`core/src/core/opencl_device.cpp:21` 有 `#include <Windows.h>`（Windows-only 头），若该文件在 Linux 上真被编译会直接报错。它被排除在 Linux 构建之外，所以无碍。

### 3.3 Embree 在 Linux 上：**可用**（不是被 stub）

Embree 的 option 在 `core/CMakeLists.txt:105` 明确包含 Linux：
```cmake
if ((IPL_OS_WINDOWS AND (IPL_CPU_X86 OR IPL_CPU_X64)) OR (IPL_OS_LINUX AND (IPL_CPU_X86 OR IPL_CPU_X64)) OR IPL_OS_MACOS)
    option(STEAMAUDIO_ENABLE_EMBREE "Enable Intel Embree support for ray tracing." ON)
```
`core/build/dependencies.json` 中 `embree` 的 `platforms` 列表包含 `linux-x86`, `linux-x64`。`core/build/embree-linux-x86-simd.patch` 说明上游有专门的 Linux x86 SIMD 补丁。

Embree 在 Linux 上**有真实实现**（受 `IPL_USES_EMBREE` 宏保护）：

`core/src/core/embree_device.h:19-58`：
```c
#if defined(IPL_USES_EMBREE) && (defined(IPL_CPU_X86) || defined(IPL_CPU_X64))
#define EMBREE_STATIC_LIB
#include <rtcore.h>
#include <rtcore_ray.h>
namespace ipl {
class EmbreeDevice { public: EmbreeDevice(); ~EmbreeDevice(); RTCDevice device() const { return mDevice; }
private: RTCDevice mDevice; };
}
#else
namespace ipl {
class EmbreeDevice {};     // ← stub 分支
}
#endif
```

`core/src/core/embree_device.cpp:17-51`：
```c
#if defined(IPL_USES_EMBREE) && (defined(IPL_CPU_X86) || defined(IPL_CPU_X64))
...
EmbreeDevice::EmbreeDevice() {
    mDevice = rtcNewDevice(nullptr);
    ...
    gLog().message(MessageSeverity::Info, "Initialized Embree v%lld.%02lld.%02lld.", major, minor, patch);
}
```

**所以 Embree 有两重保护**：
1. **构建层**：Linux 上默认 ON，需要 Embree 4 + ISPC 1.12；`core/CMakeLists.txt:250-257` 在找不到时自动 `set(STEAMAUDIO_ENABLE_EMBREE OFF)` 并打印 "Disabling Embree"。
2. **源码层**：即使 `IPL_USES_EMBREE` 定义了但 CPU 不是 x86/x64，`embree_device.h` 会退化到空类 stub。

**结论**：Embree 在 Linux x64 上**真实可用**（Intel Embree 4 是 Apache-2.0）。对"只要 Binaural+Direct"的需求，**主动关掉它能省掉 ISPC + Embree 两个重量级依赖的编译**。

### 3.4 `simulation_manager.cpp` 是否依赖 embree/radeonrays？

**间接依赖，不阻塞。** `core/src/core/simulation_manager.cpp` 中：
- `simulation_manager.cpp:87` 调用 `ReflectionSimulatorFactory::create(sceneType, ...)`
- `simulation_manager.cpp:56` 构造函数签名带 `shared_ptr<RadeonRaysDevice> radeonRays` 参数

但 `core/src/core/reflection_simulator_factory.cpp:49-58`：
```c
#if defined(IPL_USES_EMBREE) && (defined(IPL_CPU_X86) || defined(IPL_CPU_X64))
case SceneType::Embree:
    return ipl::make_unique<EmbreeReflectionSimulator>(...);
#endif
#if defined(IPL_USES_RADEONRAYS)
case SceneType::RadeonRays:
    return ipl::make_unique<RadeonRaysReflectionSimulator>(...);
#endif
```
→ Linux 上这两个 case 消失，`SceneType::Default` 走 CPU 版 `ReflectionSimulator`。

`simulation_manager.cpp:389, 549, 577, 594` 的 `#if defined(IPL_USES_OPENCL)` / `IPL_USES_TRUEAUDIONEXT` 块在 Linux 上全部编译为空。

`simulation_manager.h:19-31` 的 include 链里虽然有 `opencl_device.h` / `tan_device.h` / `scene_factory.h`，但这些头文件在无宏时**自己退化为空 stub 类**：
- `core/src/core/opencl_device.h:171-180`：`#else namespace ipl { class OpenCLDevice {}; } #endif`
- `core/src/core/tan_device.h` 末尾：`#else namespace ipl { class TANDevice {}; } #endif`
- `core/src/core/radeonrays_device.h:99-108`：`#else namespace ipl { class RadeonRaysDevice {}; } #endif`

`scene_factory.cpp:46-54` 同样用宏保护 Embree/RR case。

### 3.5 ★ 结论：Linux 上"只要 Binaural + Direct"能完全绕过这些依赖吗？

**能，而且路径非常清晰。**

**Binaural 路径**（`core/src/core/binaural_effect.cpp`）：
- `BinauralEffect::apply` → `HRTFDatabase::nearestHRTF` / `interpolatedHRTF` → `OverlapAddConvolutionEffect::apply`
- 依赖链：`hrtf_map.cpp`（默认 HRTF）/ `sofa_hrtf_map.cpp`（SOFA）+ `overlap_add_convolution_effect.cpp`（FFT 卷积）
- **零** embree / radeonrays / opencl 引用 ✅

**Direct 路径**（`core/src/core/direct_effect.cpp`）：
- `DirectEffect::apply` → `EQEffect`（3 段 EQ）+ `GainEffect`
- **零** embree / radeonrays / opencl 引用 ✅

**模拟器**：只有开了 `IPL_SIMULATIONFLAGS_DIRECT` 才需要 `DirectSimulator`，而 `core/src/core/direct_simulator.cpp` **完全不 include** embree/radeonrays/opencl（`grep -n "embree\|radeonrays\|opencl" direct_simulator.h direct_simulator.cpp` → 0 命中）。`direct_simulator.h:19-26` 只 include `air_absorption.h` / `distance_attenuation.h` / `directivity.h` / `propagation_medium.h` / `sampling.h` / `scene.h`。

**关键路径**：`core/src/core/simulation_manager.cpp:74-79`
```c
if (enableDirect)
{
    mDirectSimulator = make_unique<DirectSimulator>(maxNumOcclusionSamples);
}
if (enablePathing || enableIndirect)   // ← 只有开反射/路径化才需要 ProbeManager / ReflectionSimulator
{
    mProbeManager = make_unique<ProbeManager>();
}
if (enableIndirect)                     // ← 只有开反射才需要 ReflectionSimulator / Reconstructor
{
    mReflectionSimulator = ReflectionSimulatorFactory::create(...);
}
```

> **因此**：`IPL_SIMULATIONFLAGS_DIRECT` 单独开启（`IPL_SIMULATIONFLAGS_REFLECTIONS` / `IPL_SIMULATIONFLAGS_PATHING` 关闭）时，`SimulationManager` **完全不实例化** `ReflectionSimulator` / `Reconstructor` / `ProbeManager` / `PathSimulator`，Linux 上缺失的加速器 100% 无关。

---

## 4. 依赖库

### 4.1 libmysofa —— **external，源码分发中不含，必须自行构建**

**CMake 引用**（`core/CMakeLists.txt:247`）：
```cmake
find_package(MySOFA REQUIRED)
```
**链接**（`core/src/core/CMakeLists.txt:624`）：
```cmake
target_link_libraries(core PUBLIC MySOFA::MySOFA)
```
**查找逻辑**（`core/build/FindMySOFA.cmake:20-37`）：
```cmake
set(ZLIB_ROOT ${CMAKE_HOME_DIRECTORY}/deps/zlib/lib/${IPL_BIN_SUBDIR}/release)
find_package(ZLIB REQUIRED)
find_path(MySOFA_INCLUDE_DIR NAMES mysofa.h PATHS ${CMAKE_HOME_DIRECTORY}/deps/mysofa/include)
find_library(MySOFA_LIBRARY NAMES mysofa PATHS ${CMAKE_HOME_DIRECTORY}/deps/mysofa/lib/${IPL_BIN_SUBDIR}/release)
```
**导入目标**（`FindMySOFA.cmake:44-53`）：`MySOFA::MySOFA` UNKNOWN IMPORTED，并 `target_link_libraries(MySOFA::MySOFA INTERFACE ZLIB::ZLIB)` → **libmysofa 依赖 zlib**。

**来源**（`core/build/dependencies.json` → `mysofa`）：
```json
{"type": "required",
 "fetch": {"git": "https://github.com/hoene/libmysofa.git",
           "tag": "dd315a8ec1fee7193d40e4a59b12c5590a4a918c"},
 "depends": ["zlib"],
 "configure": {"cmake": [{"flags": ["-DBUILD_SHARED_LIBS=FALSE", "-DBUILD_TESTS=FALSE"]},
   {"platforms": ["linux-x64","linux-arm64","android-armv7","android-arm64","android-x86","android-x64"],
    "flags": ["-DCMAKE_C_FLAGS=-fPIC","-DCMAKE_CXX_FLAGS=-fPIC"]}, ...]}}
```
→ **static lib（`BUILD_SHARED_LIBS=FALSE`）+ PIC**，Linux x64 支持。

**`deps/` 目录当前不存在**（`ls deps` → No such file or directory），必须先跑 `core/build/get_dependencies.py --platform linux`（`core/doc/build-instructions.rst:70-78`）。这一步骤会 fetch + 编译 zlib / mysofa / pffft / flatbuffers / embree / ispc，**会占用磁盘**（根分区只剩 28G，需要注意）。

### 4.2 pffft —— **external，REQUIRED，Linux 首选 FFT**

**CMake**（`core/CMakeLists.txt:234-237`）：
```cmake
if (NOT FFT_LIBRARY)
    find_package(PFFFT REQUIRED)
    set(FFT_LIBRARY PFFFT)
endif()
```
**链接**（`core/src/core/CMakeLists.txt:620-622`）：
```cmake
elseif (FFT_LIBRARY STREQUAL "PFFFT")
    target_link_libraries(core PUBLIC PFFFT::PFFFT)
```
**查找**（`core/build/FindPFFFT.cmake:20-33`）：`deps/pffft/include/pffft.h` + `deps/pffft/lib/linux-x64/release/libpffft.a`。
**来源**：`https://github.com/marton78/pffft.git` tag `e0bf595c98ded55cc457a371c1b29c8cab552628`，Linux x64 用 `-DTARGET_C_ARCH=sandybridge`。

### 4.3 ffts —— **Android 专用，Linux 完全无关**

**CMake**（`core/CMakeLists.txt:111-113`）：
```cmake
if (IPL_OS_ANDROID)
    option(STEAMAUDIO_ENABLE_FFTS "Enable FFTS for FFT operations." OFF)
endif()
```
**查找**（`core/build/FindFFTS.cmake:20-28`）：`deps/ffts/include/ffts.h`。
**来源**（`dependencies.json` → `ffts`）：`"platforms": ["android-armv7","android-armv8","android-x86","android-x64"]` —— **不含 linux**。
**源码**（`core/src/core/ffts_fft.cpp:17`）：`#if defined(IPL_OS_ANDROID)` 整体包裹。

> **结论**：Linux 上 FFTS 既没有 option、没有依赖包、也不编译。**完全无关**。

### 4.4 `ffts_fft.cpp` vs `pffft_fft.cpp` —— 何时用哪个

两者实现同一个 `FFT` 类（`core/src/core/fft.h`），通过 CMake 三选一：

`core/src/core/CMakeLists.txt:489-506`：
```cmake
if (FFT_LIBRARY STREQUAL "IPP")
    target_sources(core PRIVATE ipp_fft.cpp)
    if (IPL_OS_MACOS)
        target_sources(core PRIVATE vdsp_fft.cpp)
    endif()
elseif (FFT_LIBRARY STREQUAL "FFTS")
    target_sources(core PRIVATE ffts_fft.cpp)
elseif (FFT_LIBRARY STREQUAL "PFFFT")
    target_sources(core PRIVATE pffft_fft.cpp)
endif()
```

选择逻辑（`core/CMakeLists.txt:214-237`）：
```
STEAMAUDIO_ENABLE_IPP=ON 且找到 IPP  → FFT_LIBRARY = IPP
STEAMAUDIO_ENABLE_FFTS=ON 且找到 FFTS → FFT_LIBRARY = FFTS
否则                                 → FFT_LIBRARY = PFFFT（必需）
```

| 文件 | 实现 | 何时用 |
|---|---|---|
| `core/src/core/ffts_fft.cpp` | `ffts_init_1d_real()` / `ffts_init_1d()`（`ffts_fft.cpp:48-66`） | **仅 Android**。`#if defined(IPL_OS_ANDROID)` (`:17`)。FFTS 是 ARM 上的可 JIT 代码 FFT。 |
| `core/src/core/pffft_fft.cpp` | `pffft_new_setup(size, PFFFT_REAL/PFFFT_COMPLEX)`（`:49`） | **Linux / Windows / macOS 默认**。PFFFT = Portable Fast Fourier Transform，基于 FFTPack，无 JIT、跨平台、有 SIMD。 |
| `core/src/core/ipp_fft.cpp` | `IppsFFTSpec_R_32f` / `IppsFFTSpec_C_32fc`（`:34-38`） | 找到 Intel IPP 时。 |

**Binaural 路径确实需要 FFT**（不是可选的）：
- `core/src/core/hrtf_database.h:100-101`：
  ```c
  FFT mFFTInterpolation; // FFT for interpolation and min-phase conversion.
  FFT mFFTAudioProcessing; // FFT for audio processing.
  ```
- `core/src/core/overlap_add_convolution_effect.cpp:35,74,99`：`mFFT.applyForward/applyInverse`

→ **PFFFT（或 IPP）是 Binaural 功能的硬依赖**，不能省。

### 4.5 Intel IPP 在 Linux 上的 fallback —— **有，完整**

**构建层 fallback**（`core/CMakeLists.txt:214-222`）：
```cmake
if (STEAMAUDIO_ENABLE_IPP)
    find_package(IPP)
    if (IPP_FOUND)
        set(FFT_LIBRARY IPP)
    else()
        message(STATUS "Disabling IPP")
        set(STEAMAUDIO_ENABLE_IPP OFF)
    endif()
endif()
```
`core/build/FindIPP.cmake:25-38` 查找 `deps/ipp/lib/linux-x64/{ippcoremt,ippvmmt,ippsmt}.a`。找不到 → 自动关闭。

**源码层 fallback**（向量数学）：
- `core/src/core/ipp_array_math.cpp:17`：`#if defined(IPL_ENABLE_IPP) && (defined(IPL_OS_WINDOWS) || defined(IPL_OS_LINUX) || ...)`
- `core/src/core/array_math.cpp:17`：`#if !defined(IPL_ENABLE_IPP) || (defined(IPL_OS_MACOSX) && defined(IPL_CPU_ARM64))` → **无 IPP 时用自带的 SSE/NEON 实现**（`array_math.cpp:32-40` 用 `float4::load/store/add` 手动向量化）。
- CMake 分发（`core/src/core/CMakeLists.txt:474-487`）：
  ```cmake
  if (STEAMAUDIO_ENABLE_IPP AND (IPL_OS_WINDOWS OR IPL_OS_LINUX OR IPL_OS_MACOS))
      target_sources(core PRIVATE ipp_array_math.cpp)
      if (IPL_OS_MACOS)
          target_sources(core PRIVATE array_math.cpp)     # macOS 需要双份
      endif()
  else()
      target_sources(core PRIVATE array_math.cpp)          # ← Linux 无 IPP 时走这里
  endif()
  ```

**源码层 fallback**（FFT）：
- `core/src/core/ipp_fft.cpp:17` 有同样的 `IPL_ENABLE_IPP` 守卫；无 IPP 时 CMake 改用 `pffft_fft.cpp`（见 4.4）。

**官方文档确认**（`core/doc/build-instructions.rst:119-121`）：
> **Intel Integrated Performance Primitives (IPP)**. … This is an **optional** dependency, and Steam Audio will fall back to using built-in vector math implementations, and PFFFT for FFT implementations.

> **结论**：Linux 上 IPP **完全可以不装**。关掉 IPP → 用 `array_math.cpp`（自研 SIMD）+ `pffft_fft.cpp`（PFFFT）。功能完整，仅性能略低。

### 4.6 其他依赖一览（`core/build/dependencies.json` 顶层 key）

`flatbuffers`(required, tool `flatc`)、`ispc`、`doxygen`、`pffft`(required)、`ffts`(android only)、`ipp`(optional, linux-x64 supported)、`zlib`(required)、`mysofa`(required)、`embree`、`opencl`、`radeonrays`、`trueaudionext`、`catch`(tests)、`glfw`/`imgui`/`implot`/`portaudio`/`drwav`(itest, Windows-only anyway)

**Linux + Binaural/Direct 最小必需集**：`zlib` + `mysofa` + `pffft` + `flatbuffers`（头文件 + `flatc` 工具）

---

## 5. HRTF 数据

### 5.1 `core/data/hrtf/` 全部文件 —— **3 个都在**

```
steam-audio-4.8.1/core/data/hrtf/cipic_124.sofa    3,602,890 bytes
steam-audio-4.8.1/core/data/hrtf/sadie_d1.sofa   36,591,729 bytes
steam-audio-4.8.1/core/data/hrtf/sadie_h12.sofa   8,753,320 bytes
```

> **★ 原版 ANCHOR 插件内嵌的 3 个 HRTF，Steam Audio 4.8.1 源码里全部自带** ✅

其他数据目录：
- `core/data/audio/`：`abcd.wav`, `counting.wav`, `impulse.wav`, `ozymandias.wav`, `pinknoise.wav`
- `core/data/meshes/`：`boxroom.{obj,mtl}`, `simplescene.{obj,mtl}`, `smallbox.{obj,mtl}`, `sphere.{obj,mtl}`, `sponza.{obj,mtl}`

**注意**：这 3 个 `.sofa` **只是测试/benchmark 数据**，不参与 phonon 库的构建（`core/src/core/CMakeLists.txt` 里没有任何对 `data/hrtf/` 的引用）。使用方式见 `core/src/test/BinauralEffect.test.cpp:136`：
```c
hrtfParams.sofaFileName = "../../data/hrtf/sadie_d1.sofa";
```
以及 `core/src/benchmark/benchmark_binauralrenderer.cpp:72`：
```c
IPLHRTFSettings hrtfParams{ IPL_HRTFTYPE_SOFA, "../../data/hrtf/sadie_d1.sofa", nullptr, 0, 1.0f, IPL_HRTFNORMTYPE_NONE };
```

### 5.2 `core/src/core/cipic_124.inl` 是什么？

**这是 CIPIC HRTF 转换后的二进制 blob，被编译进 phonon 库的默认 HRTF。**

`core/src/core/cipic_124.inl` 只有 2 行：
- 第 1 行：`ipl::byte_t gDefaultHrtfData[] = {`
- 第 2 行：约 **19 MB 字符**的十进制字节列表

**解析其头部**（只读解析，未修改文件）：
```
FOURCC = 'HRTF'      (0x48 0x52 0x54 0x46)
version = 3
numHRIRs = 1250
sampling rates: 44100 Hz → 200 samples
                 48000 Hz → 218 samples
                 24000 Hz → 109 samples
total blob size = 5,347,532 bytes
```
布局格式由 `core/src/core/hrtf_map.cpp:33-62` 注释权威说明：
```
HEADER:  FOURCC 'HRTF' (int32) | format version (int32)
METADATA: #HRIR directions (int32)
          for each: elevation(float) azimuth(float)
          #sampling rates (int32)
          for each: sampling rate (int32), #HRIR samples N (int32)
HRIR DATA: for each rate: for each direction: L-ear N×float, R-ear N×float
```

`core/src/core/hrtf.cpp:17-25`（整个文件）：
```c
#include <types.h>
// This is the default HRTF used by Phonon.
#include "cipic_124.inl"

ipl::byte_t hrtfStub()
{
    return gDefaultHrtfData[0];
}
```

> **重要含义**： phonon.so 内嵌的默认 HRTF 是 **CIPIC 124**，不是 SADIE。而 ANCHOR 内嵌的是 CIPIC + SADIE_D1 + SADIE_H12。要在 Linux 上复现 ANCHOR 的 HRTF 行为，必须**运行时用 `IPL_HRTFTYPE_SOFA` 加载 `sadie_d1.sofa` / `sadie_h12.sofa`**，或自行生成 CIPIC 的 `.hrtf` blob 替换 `cipic_124.inl`。

### 5.3 HRTF 加载机制

**工厂**（`core/src/core/hrtf_map_factory.cpp:29-46`）：
```c
unique_ptr<IHRTFMap> HRTFMapFactory::create(const HRTFSettings& hrtfSettings, int samplingRate)
{
    switch (hrtfSettings.type)
    {
    case HRTFMapType::Default:
        return make_unique<HRTFMap>(samplingRate, hrtfSettings.hrtfData);

#if !defined(IPL_DISABLE_SOFA)
    case HRTFMapType::SOFA:
        return make_unique<SOFAHRTFMap>(hrtfSettings, samplingRate);
#endif
    default:
        throw Exception(Status::Initialization);
    }
}
```

**两条路径**：
1. **Default（内嵌）**：`core/src/core/hrtf_map.cpp:64-77`
   ```c
   HRTFMap::HRTFMap(int samplingRate, const uint8_t* hrtfData /* = nullptr */)
   {
       const byte_t* readPointer = (hrtfData) ? hrtfData : gDefaultHrtfData;
       verifyDataHeader(readPointer);
       loadNumHRIRs(readPointer);
       loadDirections(readPointer);
       auto bytesToSkipAfter = loadNumSamplesForSamplingRate(readPointer, samplingRate);
       loadHRIRs(readPointer);
       readPointer += bytesToSkipAfter;
       loadAmbisonicsHRIRs(readPointer, samplingRate);
   }
   ```
   → **不读文件**，读编译进二进制的 `gDefaultHrtfData`。
   → 采样率不匹配会抛异常（`hrtf_map.cpp:293-298`）：只支持 44100 / 48000 / 24000 Hz。

2. **SOFA（读文件 / 读内存）**：`core/src/core/sofa_hrtf_map.cpp:29-56`
   ```c
   if (hrtfSettings.sofaFileName)
       mSOFA = mysofa_open_no_norm(hrtfSettings.sofaFileName, static_cast<float>(samplingRate), &mNumSamples, &status);
   else if (hrtfSettings.sofaData)
       mSOFA = mysofa_open_data_no_norm(reinterpret_cast<const char*>(hrtfSettings.sofaData), hrtfSettings.sofaDataSize, ...);
   ```
   → 用 **libmysofa** 解析。`sofa_hrtf_map.cpp:129-149, 242-246` 用 `mysofa_neighborhood()` 做邻域插值。

**API 层**（`core/src/core/api_hrtf.cpp:44-63`）：
```c
HRTFSettings _hrtfSettings{};
_hrtfSettings.type = static_cast<HRTFMapType>(hrtfSettings->type);
_hrtfSettings.sofaFileName = hrtfSettings->sofaFileName;
if (Context::isCallerAPIVersionAtLeast(4, 2)) {
    _hrtfSettings.sofaData = hrtfSettings->sofaData;
    _hrtfSettings.sofaDataSize = hrtfSettings->sofaDataSize;
    _hrtfSettings.volume = Loudness::gainToDB(hrtfSettings->volume);
}
if (Context::isCallerAPIVersionAtLeast(4, 3)) {
    _hrtfSettings.normType = static_cast<HRTFNormType>(hrtfSettings->normType);
}
```
**校验**（`api_hrtf.cpp:96-99`）：
```c
if (hrtfSettings->type == IPL_HRTFTYPE_SOFA && hrtfSettings->sofaFileName == nullptr && hrtfSettings->sofaData == nullptr)
    return IPL_STATUS_FAILURE;
```
**公开结构**（`core/src/core/phonon.h:1404-1425`）：`IPLHRTFSettings { type, sofaFileName, sofaData, sofaDataSize, volume, normType }`

**数据库层**（`core/src/core/hrtf_database.cpp:29-62`）：构造时做 `fourierTransformHRIRs()`、`extractPeakDelays()`、`decomposeToMagnitudePhase()`，并 `precomputeAmbisonicsHRTFs()`。

> **若不需要 SOFA**：可以用 `-DIPL_DISABLE_SOFA` 去掉 SOFA 支持（`hrtf_map_factory.cpp:20,38`），但 **libmysofa 仍是 REQUIRED**（`core/CMakeLists.txt:247` 的 `find_package(MySOFA REQUIRED)` 和 `core/src/core/CMakeLists.txt:624` 的 `target_link_libraries(core PUBLIC MySOFA::MySOFA)`），因为 `core/src/core/pch.h:108` 无条件 `#include <mysofa.h>`。**想彻底摆脱 libmysofa 需要改 CMake（把 `find_package(MySOFA REQUIRED)` 改 `OPTIONAL` + 给 `sofa_hrtf_map.cpp` 加 `IPL_DISABLE_SOFA` 守卫 + 从 pch.h 移除 include）**。

---

## 6. 关键 API 实现

### 6.1 `iplBinauralEffectApply` / `iplCreateBinauralEffect`

**公开签名**（`core/src/core/phonon_interfaces.h:1373-1382`）：
```c
IPLAudioEffectState IPLCALL iplBinauralEffectApply(IPLBinauralEffect effect,
                                           IPLBinauralEffectParams* params,
                                           IPLAudioBuffer* in,
                                           IPLAudioBuffer* out)
```
**声明**（`core/src/core/phonon.h:1607+`）：
```c
IPLAPI IPLerror IPLCALL iplCreateBinauralEffect(IPLContext context, IPLAudioSettings* audioSettings,
                                                IPLBinauralEffectSettings* effectSettings, IPLBinauralEffect* effect);
```

**`IPLBinauralEffectParams`**（`core/src/core/phonon.h:1586-1605`）：
```c
typedef struct {
    /** Unit vector pointing from the listener towards the source. */
    IPLVector3 direction;
    /** The interpolation technique to use. */
    IPLHRTFInterpolation interpolation;
    /** Amount to blend input audio with spatialized audio. ... */
    IPLfloat32 spatialBlend;
    /** The HRTF to use. */
    IPLHRTF hrtf;
    /** Base address of an array into which to write the left- and right-ear peak delays ... Can be NULL ... */
    IPLfloat32* peakDelays;
} IPLBinauralEffectParams;
```

> **★ 参数澄清**：`direction` 确实是 `IPLVector3`（float[3]），但它**不是** "方向+距离+gain" 的三参数结构 —— **没有 `distance` 字段，也没有 `gain` 字段**。`direction` 是**单位向量**（listener→source）。距离衰减和增益由 **`iplDirectEffect`** 负责（见 6.2）。这是 ANCHOR 复现时的关键点。
>
> `IPLVector3` 定义（`core/src/core/phonon.h`）：`{ float x, y, z; }`。
>
> `IPLHRTFInterpolation`（`core/src/core/phonon.h:1569-1578`）：`IPL_HRTFINTERPOLATION_NEAREST` / `IPL_HRTFINTERPOLATION_BILINEAR`。

**API 层实现**（`core/src/core/api_binaural_effect.cpp:101-128`）：
```c
IPLAudioEffectState CBinauralEffect::apply(IPLBinauralEffectParams* params, IPLAudioBuffer* in, IPLAudioBuffer* out)
{
    ...
    BinauralEffectParams _params{};
    _params.direction = reinterpret_cast<const Vector3f*>(&params->direction);
    _params.interpolation = static_cast<HRTFInterpolation>(params->interpolation);
    _params.spatialBlend = params->spatialBlend;
    _params.hrtf = _hrtf.get();
    if (Context::isCallerAPIVersionAtLeast(4, 1)) {
        _params.peakDelays = params->peakDelays;
    }
    return static_cast<IPLAudioEffectState>(_effect->apply(_params, _in, _out));
}
```

**HRTF 插值机制**（`core/src/core/binaural_effect.cpp:44-125`）：
```c
const complex_t* hrtfData[] = { nullptr, nullptr };
int peakDelayInSamples[] = { 0, 0 };
auto enableSpatialBlend = (in.numChannels() == 2 && params.spatialBlend < 1.0f);

if (params.interpolation == HRTFInterpolation::NearestNeighbor) {
    _hrtf.nearestHRTF(*params.direction, hrtfData, params.spatialBlend, params.phaseType,
                       mInterpolatedHRTF.data(), peakDelayInSamples);
    ...
} else if (params.interpolation == HRTFInterpolation::Bilinear) {
    _hrtf.interpolatedHRTF(*params.direction, mInterpolatedHRTF.data(), params.spatialBlend,
                            params.phaseType, peakDelayInSamples);
    hrtfData[0] = mInterpolatedHRTF[0];
    hrtfData[1] = mInterpolatedHRTF[1];
}
```
- **Nearest**：直接取最近测量点（`hrtf_map.cpp:79-95`，`nearestNeighbor()` 查方位角/仰角表）。
- **Bilinear**：4 点（默认 HRTF）或 8 点（SOFA）双线性加权。`hrtf_database.cpp:127-156`：
  ```c
  int indices[8] = {0,...};
  float weights[8] = {0.0f,...};
  mHRTFMap->interpolatedHRIRWeights(direction, indices, weights);
  interpolateHRIRs(indices, weights, spatialBlend, phaseType, direction);
  ```
  `hrtf_map.cpp:97-119` 的 `interpolatedHRIRWeights` 先做**坐标系转换**：
  ```c
  // The input direction is in canonical spherical coordinates, but the HRTF data was measured in interaural
  // spherical coordinates. So we convert.
  auto interauralDirection = InterauralSphericalVector3f(direction);
  auto phi   = interauralDirection.azimuth   / Math::kDegreesToRadians;
  auto theta = interauralDirection.elevation / Math::kDegreesToRadians;
  ```
  然后 `lowerAndUpperBound()` 找方位角区间、仰角区间，`hrtf_map.cpp:170` 注释：`Calculate bilinear interpolation weights between the four sample values`。
- **方向计算辅助**：`iplCalculateRelativeDirection`（`core/src/core/api_geometry.cpp:32-57`）：
  ```c
  auto _listenerRight = Vector3f::unitVector(Vector3f::cross(_listenerAhead, _listenerUp));
  auto listenerToSource = _sourcePosition - _listenerPosition;
  _relativeDirection.x() = (Vector3f::dot(listenerToSource, _listenerRight));
  _relativeDirection.y() = (Vector3f::dot(listenerToSource, _listenerUp));
  _relativeDirection.z() = (-Vector3f::dot(listenerToSource, _listenerAhead));
  ```
  → 坐标系：**+X 右，+Y 上，-Z 前**。

**卷积**：`OverlapAddConvolutionEffect`（`core/src/core/overlap_add_convolution_effect.cpp`），FFT overlap-add，`mFFT.applyForward` → 频域乘 `params.fftIR[i]` → `applyInverse`。

### 6.2 `iplDirectEffectApply` / `iplCreateDirectEffect`

**公开签名**（`core/src/core/phonon_interfaces.h:1849-1858`）：
```c
IPLAudioEffectState IPLCALL iplDirectEffectApply(IPLDirectEffect effect,
                                         IPLDirectEffectParams* params,
                                         IPLAudioBuffer* in,
                                         IPLAudioBuffer* out)
```
**`IPLDirectEffectParams`**（`core/src/core/phonon.h:2345-2367`）：
```c
typedef struct {
    /** Flags indicating which direct path effects to apply. */
    IPLDirectEffectFlags flags;
    /** Mode of applying transmission effect ... */
    IPLTransmissionType transmissionType;
    /** Value of distance attenuation, between 0 and 1. */
    IPLfloat32 distanceAttenuation;
    /** 3-band EQ coefficients for air absorption, each between 0 and 1. */
    IPLfloat32 airAbsorption[IPL_NUM_BANDS];
    /** Value of directivity term, between 0 and 1. */
    IPLfloat32 directivity;
    /** Value of occlusion factor, between 0 and 1. */
    IPLfloat32 occlusion;
    /** 3-band EQ coefficients for transmission, each between 0 and 1. */
    IPLfloat32 transmission[IPL_NUM_BANDS];
} IPLDirectEffectParams;
```
**`IPLDirectEffectSettings`**（`core/src/core/phonon.h:2339-2343`）：`{ IPLint32 numChannels; }`
**`IPLDirectEffectFlags`**（`core/src/core/phonon.h:2310-2328`）：
```
IPL_DIRECTEFFECTFLAGS_NONE = 0
IPL_DIRECTEFFECTFLAGS_DISTANCEATTENUATION = 1 << 0
IPL_DIRECTEFFECTFLAGS_AIRABSORPTION     = 1 << 1
IPL_DIRECTEFFECTFLAGS_APPLYDIRECTIVITY   = 1 << 2
IPL_DIRECTEFFECTFLAGS_APPLYOCCLUSION     = 1 << 3
IPL_DIRECTEFFECTFLAGS_APPLYTRANSMISSION  = 1 << 4
```

> **★ 方向→增益的映射**：**`iplDirectEffect` 本身完全不含方向参数**。它只接受已经算好的标量（`distanceAttenuation`、`directivity`、`occlusion`）和 3 段 EQ 系数。方向的映射分两层：
> 1. **HRTF 方向响应** → `iplBinauralEffect`（`direction` 单位向量）
> 2. **距离/指向性** → 由调用方用 `iplDistanceAttenuationCalculate()` + `iplDirectivityCalculate()` 预先算出标量，再填进 `IPLDirectEffectParams`

**API 层实现**（`core/src/core/api_direct_effect.cpp:96-121`）：
```c
DirectEffectParams _params{};
_params.directPath.distanceAttenuation = params->distanceAttenuation;
for (auto iBand = 0; iBand < Bands::kNumBands; ++iBand)
    _params.directPath.airAbsorption[iBand] = params->airAbsorption[iBand];
_params.directPath.directivity = params->directivity;
_params.directPath.occlusion = params->occlusion;
for (auto iBand = 0; iBand < Bands::kNumBands; ++iBand)
    _params.directPath.transmission[iBand] = params->transmission[iBand];
_params.flags = static_cast<DirectEffectFlags>(params->flags);
_params.transmissionType = static_cast<TransmissionType>(params->transmissionType);
```

**增益合成**（`core/src/core/direct_effect.cpp:81-140`）：
```c
void DirectEffect::calculateGainAndEQ(const DirectSoundPath& directPath, DirectEffectFlags flags,
                                      TransmissionType transmissionType, float& overallGain, float* eqCoeffs)
{
    // Apply distance attenuation.
    overallGain = (flags & ApplyDistanceAttenuation) ? directPath.distanceAttenuation : 1.0f;

    // Apply air absorption.
    for (auto i = 0; i < Bands::kNumBands; ++i)
        eqCoeffs[i] = (flags & ApplyAirAbsorption) ? directPath.airAbsorption[i] : 1.0f;

    // Apply directivity.
    if (flags & ApplyDirectivity)
        overallGain *= directPath.directivity;

    // Apply occlusion and transmission.
    if (flags & ApplyOcclusion) {
        if (flags & ApplyTransmission) {
            if (transmissionType == TransmissionType::FreqIndependent) {
                auto averageTransmissionFactor = .0f;
                for (auto i = 0; i < Bands::kNumBands; ++i)
                    averageTransmissionFactor += directPath.transmission[i];
                averageTransmissionFactor /= Bands::kNumBands;
                overallGain *= directPath.occlusion + (1 - directPath.occlusion) * averageTransmissionFactor;
            } else if (transmissionType == TransmissionType::FreqDependent) {
                for (auto i = 0; i < Bands::kNumBands; ++i)
                    eqCoeffs[i] *= directPath.occlusion + (1 - directPath.occlusion) * directPath.transmission[i];
            }
        } else {
            overallGain *= directPath.occlusion;
        }
    }
}
```
**EQ 频段**（`core/src/core/bands.cpp:35-38`，`IPL_ENABLE_OCTAVE_BANDS` 关闭时 = 3 段）：
```c
const float kLowCutoffFrequencies[kNumBands]  = {  0.0f,  800.0f,  8000.0f };
const float kHighCutoffFrequencies[kNumBands] = { 800.0f, 8000.0f, 22000.0f };
```
→ 3 段：**低架 (0-800Hz) / 带通峰值 (800-8000Hz) / 高架 (8000-22000Hz)**（`core/src/core/eq_effect.cpp:130-141`）。
→ `IPL_NUM_BANDS = 3`（`core/src/core/bands.h:29-33`）。

**距离衰减**（`core/src/core/distance_attenuation.cpp:47-57`）：
```c
float DistanceAttenuationModel::evaluate(float distance) const
{
    if (callback) return callback(distance, userData);
    else return 1.0f / std::max(distance, minDistance);   // minDistance 默认 1.0
}
```

**指向性**（`core/src/core/directivity.cpp:39-49`）：
```c
float Directivity::evaluate(const Vector3f& direction) const
{
    if (callback) return callback(direction, userData);
    else {
        auto cosine = -direction.z();
        return powf(fabsf((1.0f - dipoleWeight) + dipoleWeight * cosine), dipolePower);
    }
}
```
→ 默认 `dipoleWeight = 0, dipolePower = 0` → `powf(1.0, 0) = 1.0`（全向）。

### 6.3 `iplAirAbsorptionCalculate`

**公开签名**（`core/src/core/phonon_interfaces.h:2448-2458`）：
```c
void IPLCALL iplAirAbsorptionCalculate(IPLContext context,
                               IPLVector3 source,
                               IPLVector3 listener,
                               IPLAirAbsorptionModel* model,
                               IPLfloat32* airAbsorption)
```
**声明**（`core/src/core/phonon.h:4316`）：
```c
IPLAPI void IPLCALL iplAirAbsorptionCalculate(IPLContext context, IPLVector3 source, IPLVector3 listener,
                                               IPLAirAbsorptionModel* model, IPLfloat32* airAbsorption);
```

**实现**（`core/src/core/api_advanced_simulation.cpp:75-106`）：
```c
void CContext::calculateAirAbsorption(IPLVector3 source, IPLVector3 listener,
                                      IPLAirAbsorptionModel* model, IPLfloat32* airAbsorption)
{
    if (!model || !airAbsorption) return;
    auto _source   = *reinterpret_cast<Vector3f*>(&source);
    auto _listener = *reinterpret_cast<Vector3f*>(&listener);

    AirAbsorptionModel _model{};
    switch (model->type) {
    case IPL_AIRABSORPTIONTYPE_DEFAULT:      _model = AirAbsorptionModel{}; break;
    case IPL_AIRABSORPTIONTYPE_EXPONENTIAL:  _model = AirAbsorptionModel(model->coefficients, nullptr, nullptr); break;
    case IPL_AIRABSORPTIONTYPE_CALLBACK:     _model = AirAbsorptionModel(nullptr, model->callback, model->userData); break;
    }

    auto distance = (_source - _listener).length();
    for (auto i = 0; i < Bands::kNumBands; ++i)
        airAbsorption[i] = _model.evaluate(distance, i);
}
```

**核心公式**（`core/src/core/air_absorption.cpp:72-83`）：
```c
float AirAbsorptionModel::evaluate(float distance, int band) const
{
    if (callback)
        return callback(distance, band, userData);
    else
        return expf(-coefficients[band] * distance);      // ★ 指数衰减
}
```

**默认系数**（`core/src/core/air_absorption.cpp:41`）：
```c
const float AirAbsorptionModel::kDefaultCoefficients[Bands::kNumBands] = { 0.0002f, 0.0017f, 0.0182f };
```
（3 段，对应 0-800 / 800-8000 / 8000-22000 Hz）

**模型类型**（`core/src/core/phonon.h:3703-3714`）：
```
IPL_AIRABSORPTIONTYPE_DEFAULT      // 指数衰减，系数来自物理属性
IPL_AIRABSORPTIONTYPE_EXPONENTIAL  // 指数衰减，系数可自定义
IPL_AIRABSORPTIONTYPE_CALLBACK     // 任意回调
```

**`IPLAirAbsorptionModel` 结构**（`core/src/core/phonon.h:3813-3835`）：`{ type, coefficients[IPL_NUM_BANDS], callback, userData }`

> ### ★★ 重要修正：**Steam Audio 4.8.1 没有"湿度/温度/气压"参数**
>
> 我在整个 `steam-audio-4.8.1/` 目录下执行 `grep -rni "humidity|temperature|pressure|atmospher"`，**唯一命中是 `core/THIRDPARTY.md:67,77` 里 PFFFT 版权声明中的 "Atmospheric Research" 字样**——与空气吸收无关。
>
> **Steam Audio 4.x 的空气吸收模型中没有湿度/温度/气压输入。** 它只有：
> - `distance`（米）
> - 每频段衰减系数 `coefficients[band]`（默认 `{0.0002, 0.0017, 0.0182}`）
> - 或自定义回调
>
> **核心公式**（唯一的衰减模型）：
> ```
> airAbsorption[band] = expf(-coefficients[band] * distance)
> ```
>
> `IPL_AIRABSORPTIONTYPE_DEFAULT` 的系数就是上面那 3 个硬编码值（`air_absorption.cpp:41`），**并不由温湿压推导**。
>
> 如果 ANCHOR 里有"根据湿度/温度算衰减"的逻辑，那是 **ANCHOR 自己的代码**，不是 Steam Audio 的。复现时需自行实现：把温湿压映射成 `coefficients[3]`，再调 `iplAirAbsorptionCalculate`（或直接手算 `expf(-c*d)`）。
>
> 参考：物理上常用 ISO 9613-1 / 公式 `m = 1.84e-11 * (p/T)^0.5 * (T/T0)^-2.5 * exp(f0/T * (-1.0/T - 2.0/T0))`，但 Steam Audio 里**没有**这段代码。

**相关：距离衰减 API**（`core/src/core/phonon.h:4306`）：
```c
IPLAPI IPLfloat32 IPLCALL iplDistanceAttenuationCalculate(IPLContext context, IPLVector3 source, IPLVector3 listener,
                                                           IPLDistanceAttenuationModel* model);
```
实现见 `core/src/core/api_advanced_simulation.cpp:44-69`（`DistanceAttenuationModel::evaluate(distance)` = `1/max(d, minDistance)`）。

**声速**（`core/src/core/propagation_medium.h:22-25`）：`kSpeedOfSound = 340.0f`（用于延迟换算，不是空气吸收）。

---

## 7. LICENSE

### 7.1 主许可证 —— **Apache-2.0**

`steam-audio-4.8.1/LICENSE.md`（11,358 bytes）开头：
```
                                 Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/
```
每个源文件头部也是 Apache-2.0（如 `core/CMakeLists.txt:1-14`、`core/src/core/api_binaural_effect.cpp:1-15`）。

**注意**：`core/LICENSE.md` 这个文件**不存在**。LICENSE.md 在**仓库根** `steam-audio-4.8.1/LICENSE.md`。`core/` 下只有 `THIRDPARTY.md`。

`core/CMakeLists.txt:392`：`install(FILES ${CMAKE_HOME_DIRECTORY}/THIRDPARTY.md DESTINATION root)` —— THIRDPARTY.md 随库一起分发。

另有 `steam-audio-4.8.1/TRADEMARK_RIGHTS.md`（商标限制）。

### 7.2 `core/THIRDPARTY.md`（35,656 bytes）章节索引

```
core/THIRDPARTY.md:3    ## Intel Integrated Performance Primitives (IPP)
core/THIRDPARTY.md:30   ## FFTS
core/THIRDPARTY.md:61   ## PFFFT
core/THIRDPARTY.md:100  ## MySOFA
core/THIRDPARTY.md:133  ## Intel Embree
core/THIRDPARTY.md:338  ## AMD RadeonRays
core/THIRDPARTY.md:360  ## AMD TrueAudio Next
core/THIRDPARTY.md:384  ## CIPIC HRTF Database
core/THIRDPARTY.md:425  ## Google Spherical Harmonics Library
```

### 7.3 各依赖的许可证与关键约束

| 依赖 | 许可证 | 关键约束 |
|---|---|---|
| **Steam Audio core** | **Apache-2.0** | 允许商用、修改、闭源分发，只需保留版权声明 + NOTICE + 变更说明。**无 copyleft 传染性**。 |
| **libmysofa**（`THIRDPARTY.md:100-131`） | **BSD 3-clause**（Symonics GmbH, Christian Hoene, 2016-2017） | 条件：(1) 源码分发保留版权声明；(2) **二进制分发必须在文档/材料中复制版权声明和免责声明**；(3) 不得用作者名做背书。**"AS IS" 无担保。** → **不是 LGPL**，是宽松 BSD。 |
| **PFFFT**（`THIRDPARTY.md:61-98`） | **UCAR 风格 BSD**（NCAR / Julien Pommier / Hayati Ayguen / Dario Mambro） | 条件：不得用 NCAR/CISL 等名字背书；源码分发保留声明；**二进制分发必须复制版权声明和免责声明**。→ **不是 LGPL**，BSD 类。 |
| **FFTS**（`THIRDPARTY.md:30-59`） | **BSD 3-clause**（Anthony M. Blake, 2012-2013） | 保留声明 + 不得背书。**仅 Android 使用。** |
| **Intel IPP**（`THIRDPARTY.md:3-29`） | **Intel Simplified Software License (Oct 2022)** | 非 OSI 开源。禁止用 Intel 名字背书；"no other licenses"；无支持义务。**但 IPP 是可选依赖 —— 关掉它就没这个问题。** |
| **Intel Embree**（`THIRDPARTY.md:133+`） | **Apache-2.0** | 宽松，可商用。 |
| **CIPIC HRTF Database**（`THIRDPARTY.md:384-423`） | **UC  Regents 专有条款**（非标准开源许可） | UC 授予"教育、研究或商业"使用许可，但**每次复制任何部分必须包含版权声明**；商用产品需致谢（courtesy acknowledgment）。**不是 OSI 开源许可，但允许商用。** |
| **Google Spherical Harmonics Library**（`THIRDPARTY.md:425+`） | **Apache-2.0** | 宽松。 |
| **zlib** | zlib license（未在 THIRDPARTY.md 单列，但 `dependencies.json` 有 `zlib.patch`） | 宽松，随 libmysofa 传递。 |
| **FlatBuffers** | Apache-2.0 | 宽松。 |

### 7.4 关键合规结论（针对 ANCHOR 复现）

1. **核心 Apache-2.0 → 可以闭源商用**，只需在发行物中附带 Apache-2.0 声明。
2. **libmysofa / PFFFT 是 BSD 类**（非 LGPL，非 GPL）→ **静态链接进 `libphonon.so` 不会引入 copyleft 义务**。只需在文档中复制其版权声明与免责声明（`THIRDPARTY.md` 已包含，直接附上即可）。
3. **CIPIC HRTF 需注意**：`cipic_124.inl`（内嵌进 `.so`）与 `data/hrtf/cipic_124.sofa` 属于 UC 条款。**商用需致谢**。`sadie_d1.sofa` / `sadie_h12.sofa` **不在 THIRDPARTY.md 中列出**（只有 CIPIC 一节），使用时需自行确认 SADIE 数据库的授权条款。
4. **若开启 IPP → 引入 Intel Simplified Software License**，是三者中最"不友好"的。**只做 Binaural+Direct 时建议关掉 IPP**（用 PFFFT + 自研 SIMD），规避此约束。
5. `THIRDPARTY.md` 由 `core/CMakeLists.txt:392` 安装到 `root` 目录 → **分发 `libphonon.so` 时应一并分发 `THIRDPARTY.md`**。

---

## 8. 附加发现（对 ANCHOR 复现有直接影响）

### 8.1 公开 API 的导出方式

`core/src/core/phonon.h:30-38`：
```c
#if defined(_WIN32)
#define IPLAPI __declspec(dllexport)
#elif defined(__GNUC__) || defined(__clang__)
#define IPLAPI __attribute__((visibility("default")))
#else
#define IPLAPI
#endif
```
配合 Linux 的 `-fvisibility=hidden`（`core/CMakeLists.txt:161`），`libphonon.so` **只导出 `IPLAPI` 标记的符号**。ANCHOR 若用 `dlopen` + `dlsym` 加载 `libphonon.so`，需要用**精确的导出符号名**。

`core/src/core/library.cpp:40-60` 的 `gLoadingBinaryNames` 里 `"libphonon.so"` 是**自检用的名字**（Steam Audio 会检查是否被 `phonon_test` 等加载）。

### 8.2 API 版本门控

`core/src/core/api_binaural_effect.cpp:122-125`：
```c
if (Context::isCallerAPIVersionAtLeast(4, 1)) { _params.peakDelays = params->peakDelays; }
```
`api_hrtf.cpp:49-58`：`4.2` 门控 `sofaData`/`volume`，`4.3` 门控 `normType`。
→ **调用方必须先 `iplContextCreate` 并设置 `context->apiVersion`**，否则 `sofaData`（内存 SOFA）会被静默忽略。

### 8.3 `api_validation_layer.cpp` 会拦截所有调用

`core/src/core/api_validation_layer.cpp` 里所有 `CContext`/`C*Effect` 方法都有 validation 重写（如 `:1250` `calculateAirAbsorption`）。**开着 validation layer 会有额外开销**，ANCHOR 生产环境通常关闭。

### 8.4 `core/src/core/CMakeLists.txt:685-694` 的 Linux POST_BUILD 会改产物

```cmake
if (IPL_OS_LINUX AND BUILD_SHARED_LIBS AND (NOT IPL_CPU_ARMV8))
    add_custom_command(
        TARGET phonon POST_BUILD
        COMMAND objcopy --only-keep-debug $<TARGET_FILE_NAME:phonon> $<TARGET_FILE_NAME:phonon>.dbg
        COMMAND strip --strip-debug --strip-unneeded $<TARGET_FILE_NAME:phonon>
        COMMAND objcopy --add-gnu-debuglink=$<TARGET_FILE_NAME:phonon>.dbg $<TARGET_FILE_NAME:phonon>
        COMMENT "Extracting debug symbols...")
endif()
```
→ 产物被 strip，且额外生成 `libphonon.so.dbg`（`CMakeLists.txt:1008-1013` 安装到 `symbols/linux-x64`）。**需要 binutils（objcopy/strip）**。

### 8.5 `hrtf` OBJECT 库只被 `phonon` 链接

`core/src/core/CMakeLists.txt:663`：`target_link_libraries(phonon PRIVATE core hrtf)`。
`hrtf` 库提供 `gDefaultHrtfData`（`cipic_124.inl`）。**它必须被链接进去，否则默认 HRTF 符号缺失。**

### 8.6 SOFA 采样率限制

`core/src/core/sofa_hrtf_map.cpp:37`：`mysofa_open_no_norm(hrtfSettings.sofaFileName, static_cast<float>(samplingRate), &mNumSamples, &status)` —— **libmysofa 会按目标采样率重采样 SOFA**。内嵌 CIPIC blob 则只支持 44100/48000/24000（`hrtf_map.cpp:293-298` 抛异常）。

---

## 9. 风险与注意事项

1. **磁盘**：`core/build/get_dependencies.py --platform linux` 会 fetch 并编译 zlib/mysofa/pffft/flatbuffers/embree/ispc。embree + ispc 编译很重。**若只要 Binaural+Direct，建议手动只构建 zlib/mysofa/pffft/flatbuffers 四个**（或临时改 `dependencies.json` 移除 embree/ispc），可省下大量磁盘和时间。根分区只剩 28G。
2. **`deps/` 目录当前不存在** —— 必须先跑 get_dependencies.py 或手工放置。
3. **无 CI 参考**：`.github/workflows/` 只有 `stale.yml` 和 `static.yml`，**没有 Linux 构建 CI**，无法直接参考官方构建产物。
4. **无预编译 Linux 二进制**：仓库里 `unity/.../Binaries/Linux/x86_64/libphonon.so.meta` 只是 Unity 的 `.meta` 元数据文件，**实际 `.so` 二进制不在仓库中**。
5. **`hrtf2sh` 工具仅 Windows**（`core/src/core/CMakeLists.txt:147`：`if (IPL_OS_WINDOWS AND IPL_CPU_X64)`）。若要生成自定义 CIPIC `.hrtf` blob 替换 `cipic_124.inl`，**在 Linux 上得自己编译这个工具**（它 `target_compile_definitions(hrtf2sh PRIVATE IPL_DISABLE_SOFA)`，`CMakeLists.txt:169`，不依赖 libmysofa）。

---

## 10. 最终结论

**能在 Linux 上构建出只支持 Binaural + Direct 的 phonon。** 关键理由：

1. **平台支持是官方一等公民**：`IPL_OS_LINUX` 分支齐全（编译 flags、链接 `m dl pthread`、`--start-group/--end-group`、objcopy 剥符号），`core/doc/build-instructions.rst:50-54` 有明确说明。

2. **加速器依赖在 Linux 上被完整剥离**：
   - RadeonRays / TrueAudio Next 的 option 在 Linux 上**不存在** → `IPL_USES_OPENCL` / `IPL_USES_RADEONRAYS` / `IPL_USES_TRUEAUDIONEXT` 永未定义 → `opencl_device.cpp` / `radeonrays_device.cpp` / `tan_device.cpp` **不参与编译**。
   - Embree 在 Linux 上**可用**但**可选**（默认 ON，找不到自动关；主动 `-DSTEAMAUDIO_ENABLE_EMBREE=OFF` 可完全剔除，同时省掉 ISPC）。
   - `simulation_manager.cpp` 的反射/路径化分支（`enableIndirect` / `enablePathing`）在只开 `IPL_SIMULATIONFLAGS_DIRECT` 时**完全不被实例化**。

3. **最小依赖集可精简到 4 个**：zlib + libmysofa + PFFFT + FlatBuffers（+ 可选 IPP）。全部有 Linux x64 支持（`core/build/dependencies.json`），且 PFFFT/libmysofa 都是 **BSD 类宽松许可**，静态链接无 copyleft 传染。

4. **Binaural 路径无加速器依赖**：`BinauralEffect → HRTFDatabase → HRTFMap/SOFAHRTFMap → OverlapAddConvolutionEffect(FFT)`，链路里零 embree/opencl/radeonrays 引用。

5. **Direct 路径无加速器依赖**：`DirectEffect → EQEffect + GainEffect`，且 `DirectSimulator` 只依赖 air_absorption / distance_attenuation / directivity / propagation_medium。

6. **HRTF 数据齐全**：`cipic_124.sofa` + `sadie_d1.sofa` + `sadie_h12.sofa` 全在 `core/data/hrtf/`；同时 `cipic_124.inl` 提供已内嵌进库的默认 HRTF（1250 个测量点 × 3 个采样率：44100/48000/24000 Hz）。

7. **⚠️ 两个必须注意的 API 事实**（影响 ANCHOR 复现的准确性）：
   - **`iplBinauralEffectApply` 的 `direction` 是纯单位向量**，不含 distance / gain。距离衰减与指向性由 `iplDirectEffectApply` 的独立标量参数承担。
   - **Steam Audio 4.8.1 的空气吸收没有湿度/温度/气压输入**，唯一模型是 `expf(-coefficients[band] * distance)`，默认系数 `{0.0002, 0.0017, 0.0182}`。若 ANCHOR 有温湿压逻辑，那是 ANCHOR 自己的实现，需自行映射到 `coefficients[3]`。

---

*（本报告全部内容基于只读勘察。未执行 configure / cmake / make / install，未修改任何文件，磁盘零消耗。）*
