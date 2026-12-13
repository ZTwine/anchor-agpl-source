#include "shell/ParamIDs.h"

namespace anchor::shell
{

// 45 参数注册顺序（PARAMETERS.md，验证轮 45/45 逐位确认）
const char* const kParamNames[45] = {
    "wet", "bypass", "output", "azimuth", "elevation", "sourceDistance",
    "motion", "duration", "motionLoop", "radius", "motionHeight", "heading",
    "reverse", "closest", "startX", "startY", "startZ", "endX", "endY", "endZ",
    "sourceMode", "pathMode", "pathSmooth", "orbitCenter", "orbitStart", "orbitTilt",
    "monoMonitor", "controlSource", "motionPaused", "autoGain", "motionEnabled",
    "motionModel", "motionShape", "motionPlayback", "motionEasing",
    "centerX", "centerY", "centerZ", "radiusEnd", "heightEnd", "turns",
    "sweepEnd", "figureWidth", "hrtfProfile", "motionSync",
};

// 用 constexpr 算法在编译期算出基准（与运行时 JUCE 注册用同一算法）
const uint32_t kParamIds[45] = {
    param_id(kParamNames[0]),  param_id(kParamNames[1]),  param_id(kParamNames[2]),
    param_id(kParamNames[3]),  param_id(kParamNames[4]),  param_id(kParamNames[5]),
    param_id(kParamNames[6]),  param_id(kParamNames[7]),  param_id(kParamNames[8]),
    param_id(kParamNames[9]),  param_id(kParamNames[10]), param_id(kParamNames[11]),
    param_id(kParamNames[12]), param_id(kParamNames[13]), param_id(kParamNames[14]),
    param_id(kParamNames[15]), param_id(kParamNames[16]), param_id(kParamNames[17]),
    param_id(kParamNames[18]), param_id(kParamNames[19]), param_id(kParamNames[20]),
    param_id(kParamNames[21]), param_id(kParamNames[22]), param_id(kParamNames[23]),
    param_id(kParamNames[24]), param_id(kParamNames[25]), param_id(kParamNames[26]),
    param_id(kParamNames[27]), param_id(kParamNames[28]), param_id(kParamNames[29]),
    param_id(kParamNames[30]), param_id(kParamNames[31]), param_id(kParamNames[32]),
    param_id(kParamNames[33]), param_id(kParamNames[34]), param_id(kParamNames[35]),
    param_id(kParamNames[36]), param_id(kParamNames[37]), param_id(kParamNames[38]),
    param_id(kParamNames[39]), param_id(kParamNames[40]), param_id(kParamNames[41]),
    param_id(kParamNames[42]), param_id(kParamNames[43]), param_id(kParamNames[44]),
};

} // namespace anchor::shell
