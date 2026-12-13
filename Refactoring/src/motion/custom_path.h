// M3 · 自定义路径插值（sub_180406690，125 行伪代码 / 197 行汇编）
//
// 依据：docs/pseudocode/CUSTOM_PATH.md（IDA 逐行）
//
// 节点数组：每节点 16 字节 {x,y,z,time}，最多 64 节点
//   +0..1023  节点
//   +1024     int  nodeCount (2..64)
//   +1028     bool pathSmooth
//
// 算法：
//   1. t = clamp(phase,0,1); if reverse: t = 1-t
//   2. pathSmooth && 首尾距离>0.001:
//        t>0.85 → smoothstep 回起点，提前返回（15% 闭环）
//        t<=0.85 → t /= 0.85
//   3. 线性扫描找段（第一个 node.time >= t）
//   4. u = (t - tPrev)/max(tNext-tPrev, 1e-6), clamp[0,1]
//      if pathSmooth: u = smoothstep(u)
//      out = lerp(prev, next, u)
#pragma once

#include <cstddef>

namespace anchor::motion
{

struct PathNode
{
    float x, y, z, time;
};

// 自定义路径求值。nodes[0..count-1]，count ∈ [2,64]。
void eval_custom_path(float out[3], const PathNode* nodes, int count,
                      double phase, bool pathSmooth, bool reverse);

// smoothstep(u) = (3 - 2u) * u²（两处共用）
inline float smoothstep(float u) { return (3.0f - 2.0f * u) * (u * u); }

} // namespace anchor::motion
