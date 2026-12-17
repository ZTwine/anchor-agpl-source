# M6 · ANCHOR VST3 插件独立构建
#
# 不修改主 Refactoring/CMakeLists.txt（保持 M0-M5 纯测试构建不变）。
# 构建：
#   cmake -S plugin -B plugin/build -DCMAKE_BUILD_TYPE=Release
#   cmake --build plugin/build --config Release -j
# 产物：plugin/build/ANCHOR_artefacts/Release/VST3/ANCHOR.vst3

cmake_minimum_required(VERSION 3.22)

project(ANCHOR VERSION 1.0.0 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "" FORCE)
endif()

# 禁 fast-math：原版位模式断言依赖 IEEE 754 精确语义
add_compile_options(-fno-fast-math -ffp-contract=off)

# ── JUCE（相对 Refactoring/plugin → ../.. = ANCHOR.vst3）──
set(ANCHOR_JUCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../JUCE-9.0.4")
add_subdirectory("${ANCHOR_JUCE_DIR}" "${CMAKE_BINARY_DIR}/JUCE")

# ── 插件目标 ──
juce_add_plugin(ANCHOR
    VERSION                   1.0.0
    COMPANY_NAME              "CROSSAXIS"
    PLUGIN_MANUFACTURER_CODE  "Cros"
    PLUGIN_CODE               "Anch"
    FORMATS                   VST3
    PRODUCT_NAME              "ANCHOR"
    BUNDLE_ID                 "com.crossaxis.anchor"
    IS_SYNTH                  FALSE
    NEEDS_MIDI_INPUT          FALSE
    NEEDS_MIDI_OUTPUT         FALSE
    IS_MIDI_EFFECT            FALSE
    EDITOR_WANTS_KEYBOARD_FOCUS FALSE
    COPY_PLUGIN_AFTER_BUILD   FALSE
    VST3_CATEGORIES           "Fx Spatial"
    NEEDS_CURL                FALSE
    NEEDS_WEB_BROWSER         FALSE
)

# ── 源文件：M6 壳 + M0-M5 模块实现 ──
set(ANCHOR_SRC "${CMAKE_CURRENT_SOURCE_DIR}/..")

target_sources(ANCHOR PRIVATE
    # M6 shell
    "${ANCHOR_SRC}/src/shell/PluginProcessor.cpp"
    # M8 全中文 UI 编辑器
    "${ANCHOR_SRC}/src/shell/PluginEditor.cpp"
    "${ANCHOR_SRC}/src/shell/ParamIDs.cpp"
    "${ANCHOR_SRC}/src/shell/StateFormat.cpp"
    # M0 dsp
    "${ANCHOR_SRC}/src/dsp/distance.cpp"
    "${ANCHOR_SRC}/src/dsp/clip.cpp"
    "${ANCHOR_SRC}/src/dsp/coords.cpp"
    "${ANCHOR_SRC}/src/dsp/comb.cpp"
    "${ANCHOR_SRC}/src/dsp/biquad.cpp"
    # M1 phonon 桥（只用 dlopen，不链接 libphonon）
    "${ANCHOR_SRC}/src/phonon/Phonon.cpp"
    # M7 真实 phonon binaural 渲染器
    "${ANCHOR_SRC}/src/phonon/BinauralRenderer.cpp"
    # M2 snapshot
    "${ANCHOR_SRC}/src/snapshot/Snapshot.cpp"
    # M3 motion
    "${ANCHOR_SRC}/src/motion/easing.cpp"
    "${ANCHOR_SRC}/src/motion/custom_path.cpp"
    "${ANCHOR_SRC}/src/motion/advance.cpp"
    "${ANCHOR_SRC}/src/motion/trajectory.cpp"
    "${ANCHOR_SRC}/src/motion/recording.cpp"
    # M4 spatial
    "${ANCHOR_SRC}/src/spatial/Spatial.cpp"
    # M5 engine
    "${ANCHOR_SRC}/src/engine/OutputChain.cpp"
)

target_include_directories(ANCHOR PRIVATE
    "${ANCHOR_SRC}/src"
    "${CMAKE_CURRENT_SOURCE_DIR}/../../steam-audio-4.8.1/fmod/include"
)

target_compile_definitions(ANCHOR PUBLIC
    JUCE_WEB_BROWSER=0
    JUCE_USE_CURL=0
    JUCE_VST3_CAN_REPLACE_VST2=0
    JUCE_DISPLAY_SPLASH_SCREEN=0
    JUCE_REPORT_APP_USAGE=0
)

target_link_libraries(ANCHOR PRIVATE
    juce::juce_audio_processors
    juce::juce_audio_basics
    juce::juce_core
    juce::juce_data_structures
    juce::juce_events
    juce::juce_gui_basics
    juce::juce_graphics
    PUBLIC
    juce::juce_recommended_config_flags
    juce::juce_recommended_lto_flags
    juce::juce_recommended_warning_flags
    ${CMAKE_DL_LIBS}
)

# ── M9 处理器级测试（参数映射 + 音频冒烟）──
# 复用插件共享代码静态库（含 JUCE 模块），避免重复编译 JUCE
option(ANCHOR_BUILD_PROCESSOR_TESTS "Build ANCHOR processor tests" ON)
if(ANCHOR_BUILD_PROCESSOR_TESTS)
    add_executable(test_processor_params
        "${ANCHOR_SRC}/tests/test_processor_params.cpp"
    )
    target_include_directories(test_processor_params PRIVATE
        "${ANCHOR_SRC}/src"
        "${CMAKE_CURRENT_SOURCE_DIR}/../../steam-audio-4.8.1/fmod/include"
    )
    target_compile_definitions(test_processor_params PRIVATE
        JUCE_WEB_BROWSER=0
        JUCE_USE_CURL=0
        JUCE_VST3_CAN_REPLACE_VST2=0
        JUCE_DISPLAY_SPLASH_SCREEN=0
        JUCE_REPORT_APP_USAGE=0
    )
    target_link_libraries(test_processor_params PRIVATE
        ANCHOR
        juce::juce_audio_processors
        juce::juce_audio_basics
        juce::juce_core
        juce::juce_data_structures
        juce::juce_events
        juce::juce_gui_basics
        juce::juce_graphics
        juce::juce_recommended_config_flags
        juce::juce_recommended_lto_flags
        ${CMAKE_DL_LIBS}
    )
    enable_testing()
    add_test(NAME processor_params COMMAND test_processor_params
             WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../..")
endif()
