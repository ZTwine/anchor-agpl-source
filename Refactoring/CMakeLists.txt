cmake_minimum_required(VERSION 3.16)
project(anchor_refactor CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# ⚠️ 禁 fast-math：原版位模式断言（0xBE99999A 等）依赖 IEEE 754 精确语义
add_compile_options(-O2 -fno-fast-math -ffp-contract=off)

# Steam Audio 头文件路径（只用类型定义，函数走 dlopen，不链接）
set(PHONON_INCLUDE "${CMAKE_CURRENT_SOURCE_DIR}/../steam-audio-4.8.1/fmod/include")

# ── M0：dsp 纯函数静态库（零 JUCE 依赖）──
add_library(anchor_dsp STATIC
    src/dsp/distance.cpp
    src/dsp/clip.cpp
    src/dsp/coords.cpp
    src/dsp/comb.cpp
    src/dsp/biquad.cpp
)
target_include_directories(anchor_dsp PUBLIC src)

# ── M1：phonon dlopen 桥 ──
add_library(anchor_phonon STATIC src/phonon/Phonon.cpp)
target_include_directories(anchor_phonon PUBLIC src "${PHONON_INCLUDE}")
target_link_libraries(anchor_phonon PUBLIC ${CMAKE_DL_LIBS})

# ── M2：snapshot（依赖 M0 坐标转换）──
add_library(anchor_snapshot STATIC src/snapshot/Snapshot.cpp)
target_include_directories(anchor_snapshot PUBLIC src)
target_link_libraries(anchor_snapshot PUBLIC anchor_dsp)

# ── M3：motion（依赖 M0 坐标转换）──
add_library(anchor_motion STATIC
    src/motion/easing.cpp
    src/motion/custom_path.cpp
    src/motion/advance.cpp
    src/motion/trajectory.cpp
    src/motion/recording.cpp
)
target_include_directories(anchor_motion PUBLIC src)
target_link_libraries(anchor_motion PUBLIC anchor_dsp)

# ── M4：spatial（依赖 M0）──
add_library(anchor_spatial STATIC src/spatial/Spatial.cpp)
target_include_directories(anchor_spatial PUBLIC src)
target_link_libraries(anchor_spatial PUBLIC anchor_dsp)

# ── M7：真实 phonon binaural 渲染器（依赖 M1 phonon + M4 spatial）──
add_library(anchor_binaural STATIC src/phonon/BinauralRenderer.cpp)
target_include_directories(anchor_binaural PUBLIC src "${PHONON_INCLUDE}")
target_link_libraries(anchor_binaural PUBLIC anchor_phonon anchor_spatial ${CMAKE_DL_LIBS})

# ── M5：engine 输出链（依赖 M0）──
add_library(anchor_engine STATIC src/engine/OutputChain.cpp)
target_include_directories(anchor_engine PUBLIC src)
target_link_libraries(anchor_engine PUBLIC anchor_dsp)

# ── M6：shell（纯计算/结构定义，不依赖 JUCE）──
add_library(anchor_paramids STATIC src/shell/ParamIDs.cpp)
target_include_directories(anchor_paramids PUBLIC src)

add_library(anchor_state STATIC src/shell/StateFormat.cpp)
target_include_directories(anchor_state PUBLIC src)

# ── 测试 ──
enable_testing()
add_subdirectory(tests)
