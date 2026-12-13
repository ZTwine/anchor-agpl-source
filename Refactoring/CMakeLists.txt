cmake_minimum_required(VERSION 3.16)
project(anchor_refactor CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# ⚠️ 禁 fast-math：原版位模式断言（0xBE99999A 等）依赖 IEEE 754 精确语义
add_compile_options(-O2 -fno-fast-math -ffp-contract=off)

# ── M0：dsp 纯函数静态库（零 JUCE 依赖）──
add_library(anchor_dsp STATIC
    src/dsp/distance.cpp
    src/dsp/clip.cpp
    src/dsp/coords.cpp
    src/dsp/comb.cpp
    src/dsp/biquad.cpp
)
target_include_directories(anchor_dsp PUBLIC src)

# ── 测试 ──
enable_testing()
add_subdirectory(tests)
