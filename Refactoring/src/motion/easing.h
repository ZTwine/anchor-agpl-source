// M3 · 缓动函数（sub_180407DA0，134 字节，27 行）
//
// 依据：docs/pseudocode/motion/0000000180407DA0_easing.md（IDA 逐行）
//
// 原版伪代码：
//   v4 = clamp(a1, 0.0, 1.0)      （a1<0→0, a1>1→1）
//   case 1: return v4*v4                          Ease In
//   case 2: return 1 - (1-v4)^2                   Ease Out
//   case 3: return (3 - 2*v4) * v4*v4             Ease In Out (smoothstep)
//   default: return v4                            Linear
#pragma once

namespace anchor::motion
{

// 缓动类型（对应 motionEasing 参数 choice 索引）
enum class Easing : int
{
    Linear    = 0,
    EaseIn    = 1,
    EaseOut   = 2,
    EaseInOut = 3,
};

// sub_180407DA0：输入先 clamp [0,1]，再按 type 变换
double easing(double phase, int type);

} // namespace anchor::motion
