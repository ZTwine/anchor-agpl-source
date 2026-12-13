// M6 · ParamID 算法（不依赖 JUCE，可独立测试）
//
// 依据：docs/PARAMETERS.md §3 + JUCE-9.0.4 String::hashCode
//   VST3 ParamID = (uint32)hashCode(name) & 0x7FFFFFFF
//   hashCode: result = 31*result + char（uint32 回绕）
//   汇编证据：sub_180041340 的 imul edi, 1Fh
//
// 验证：45 个参数名 → ParamID，顺序与 PARAMETERS.md 一致。
// JUCE 的 AudioParameterFloat/Bool/Choice 用同一个算法，
// 因此只要名字相同，ParamID 自动逐位一致（无需 hack）。
#pragma once

#include <cstdint>
#include <string_view>

namespace anchor::shell
{

// JUCE String::hashCode 的 uint32 实现（result = 31*result + code unit）
constexpr uint32_t juce_hash_code(std::string_view s) noexcept
{
    uint32_t result = 0;
    for (char c : s)
        result = result * 31u + static_cast<uint8_t>(c);
    return result;
}

// VST3 ParamID
constexpr uint32_t param_id(std::string_view name) noexcept
{
    return juce_hash_code(name) & 0x7FFFFFFFu;
}

// 45 个宿主参数的注册顺序（与 PARAMETERS.md 逐位一致）
extern const char* const kParamNames[45];
extern const uint32_t kParamIds[45];   // 预计算基准

} // namespace anchor::shell
