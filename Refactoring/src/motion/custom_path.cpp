#include "motion/custom_path.h"

#include <cmath>

namespace anchor::motion
{

void eval_custom_path(float out[3], const PathNode* nodes, int count,
                      double phase, bool pathSmooth, bool reverse)
{
    if (count < 2) count = 2;
    if (count > 64) count = 64;

    // 1. 相位归一化
    double t = phase;
    if (t < 0.0) t = 0.0;
    if (t > 1.0) t = 1.0;
    if (reverse) t = 1.0 - t;

    const PathNode& first = nodes[0];
    const PathNode& last  = nodes[count - 1];

    // 2. 末段 15% 闭环（首尾不重合时）
    {
        const float dx = first.x - last.x;
        const float dy = first.y - last.y;
        const float dz = first.z - last.z;
        const float dist = std::sqrt(dx * dx + dy * dy + dz * dz);
        if (pathSmooth && dist > 0.001f)
        {
            if (t > 0.85)
            {
                const float u = (float) ((t - 0.85) / 0.15);
                const float s = smoothstep(u);
                out[0] = last.x + (first.x - last.x) * s;
                out[1] = last.y + (first.y - last.y) * s;
                out[2] = last.z + (first.z - last.z) * s;
                return;
            }
            t = t / 0.85;
        }
    }

    // 3. 线性扫描找段（第一个 time >= t 的节点）
    int seg = 1;
    for (int idx = 1; idx < count; ++idx)
    {
        if (nodes[idx].time < (float) t)
        {
            ++seg;
            continue;
        }
        break;
    }
    if (seg >= count)
    {
        out[0] = last.x; out[1] = last.y; out[2] = last.z;
        return;
    }

    // 4. 段内插值
    const PathNode& prev = nodes[seg - 1];
    const PathNode& next = nodes[seg];
    float u = (float) ((t - prev.time) / std::fmax((double)(next.time - prev.time), 1e-6));
    if (std::isnan(u)) u = 0.0f;
    if (u < 0.0f) u = 0.0f;
    if (u > 1.0f) u = 1.0f;
    if (pathSmooth) u = smoothstep(u);

    out[0] = prev.x + (next.x - prev.x) * u;
    out[1] = prev.y + (next.y - prev.y) * u;
    out[2] = prev.z + (next.z - prev.z) * u;
}

} // namespace anchor::motion
