#include "shell/StateFormat.h"

#include <cstring>
#include <cmath>

namespace anchor::shell
{

// 22 个 state key（来源：sub_1801A9800 get 表 + sub_1801AD7D0 set 默认值表）
// lo/hi 为 NaN 表示不钳位
const StateKeyDef kStateKeys[22] = {
    { "dspVersion",           ValueKind::Int,    10,   NAN, NAN, nullptr },
    { "crossaxisMotionScale", ValueKind::Double, 1.0,  0.1, 3.0, nullptr },
    { "crossaxisClipOffsetX", ValueKind::Double, 0.0, -50, 50,  nullptr },
    { "crossaxisClipOffsetY", ValueKind::Double, 0.0, -50, 50,  nullptr },
    { "crossaxisClipOffsetZ", ValueKind::Double, 0.0, -50, 50,  nullptr },
    { "motionEditX",          ValueKind::Double, 0.0, -150, 150, nullptr },
    { "motionEditY",          ValueKind::Double, 0.0, -150, 150, nullptr },
    { "motionEditZ",          ValueKind::Double, 0.0, -150, 150, nullptr },
    { "motionPhase",          ValueKind::Double, 0.0, NAN, NAN, nullptr },
    { "motionTravel",         ValueKind::Double, 0.0, 0.0, 2.0, nullptr },  // 缺键默认 = motionPhase
    { "motionDirectionPhase", ValueKind::Double, 0.0, -1.0, 1.0, nullptr },
    { "motionStartSeconds",   ValueKind::Double, 0.0, NAN, NAN, nullptr },
    { "motionReferenceX",     ValueKind::Double, 50.0, -50, 50, nullptr },
    { "motionReferenceY",     ValueKind::Double, 50.0, -50, 50, nullptr },
    { "motionReferenceZ",     ValueKind::Double, 50.0, -50, 50, nullptr },
    { "positionModel",        ValueKind::String, 0.0, NAN, NAN, "spherical-v1" },
    { "spatialV5",            ValueKind::Bool,   1,   NAN, NAN, nullptr },  // get 默认 1，set 缺键 false
    { "syncMigrated",         ValueKind::Bool,   0,   NAN, NAN, nullptr },
    { "spatialV4",            ValueKind::Bool,   1,   NAN, NAN, nullptr },
    { "legacyIntensity",      ValueKind::Bool,   0,   NAN, NAN, nullptr },
    { "language",             ValueKind::String, 0.0, NAN, NAN, "zh" },
    { "sync",                 ValueKind::Double, 0.0, NAN, NAN, nullptr },  // 子树 value，保存前强制 0
};

StateHeader read_state_header(const uint8_t* data, int size)
{
    StateHeader h{ 0, 0 };
    if (size <= 8) return h;
    std::memcpy(&h.magic, data, 4);
    std::memcpy(&h.length, data + 4, 4);
    return h;
}

} // namespace anchor::shell
