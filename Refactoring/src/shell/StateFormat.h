// M6 · 状态格式定义（不依赖 JUCE 的结构与默认值，可独立测试）
//
// 依据：docs/pseudocode/STATE_FORMAT_FINAL.md + 子代理 m6-state IDA 实证
//
// 外层二进制头（copyXmlToBinary，IDA 汇编铁证）：
//   [0..3]   magic = 0x21324356 (LE)
//   [4..7]   length = totalSize - 9 (LE)
//   [8..N-2] XML 字节
//   [N-1]    '\0'
// XML：`<?xml version="1.0" encoding="UTF-8"?> <WONDRIFT ...`，头后恰好一个空格
//       （newLineChars==null → JUCE 用单空格分隔；标准 copyXmlToBinary 天然一致）
//
// ⭐ 结论：直接用 JUCE AudioProcessorValueTreeState + copyXmlToBinary 即可逐字节对齐，
//    本模块只定义 22 个 state key 的类型/默认值/clamp，供 JUCE 壳读写。
#pragma once

#include <cstdint>

namespace anchor::shell
{

constexpr uint32_t kStateMagic = 0x21324356;
constexpr int kStateHeaderOverhead = 9;   // 8 (magic+len) + 1 ('\0')
constexpr int kDspVersion = 10;

// state key 类型
enum class ValueKind { Int, Double, Bool, String };

struct StateKeyDef
{
    const char* name;
    ValueKind kind;
    double defNum;       // int/double/bool 默认值（bool 用 0/1）
    double lo, hi;       // clamp 范围（ NaN = 不钳位 ）
    const char* defStr;  // string 默认值
};

// 22 个 state key（getStateInformation 实测表 + setStateInformation 默认值表）
// 顺序与 STATE_FORMAT_FINAL.md §5 一致
extern const StateKeyDef kStateKeys[22];
constexpr int kStateKeyCount = 22;

// get/set 不对称陷阱：
//   motionTravel / motionDirectionPhase 的 get 读实时源、set 写镜像副本
//   （processBlock 每 block 把实时源镜像回副本）→ set 后立即 get 丢一次更新
//   JUCE APVTS 用参数处理可自然规避

// 从二进制 MemoryBlock 读 magic / length（供测试验证字节布局）
struct StateHeader
{
    uint32_t magic;
    uint32_t length;
};
StateHeader read_state_header(const uint8_t* data, int size);

} // namespace anchor::shell
