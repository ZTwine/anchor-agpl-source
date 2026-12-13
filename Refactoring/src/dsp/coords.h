// M0 · 球坐标 ↔ 直角坐标
//
// 依据：
//   SPHERICAL_TO_CARTESIAN.md（sub_1801A8C70，147 行）
//   CARTESIAN_TO_SPHERICAL.md（sub_1801B07A0）
//
// ⭐ 坐标系：X 右 / Y 上 / −Z 前（FINDINGS.md D-005）
//
// 汇编锚点：
//   度→弧 0.017453292519943295f = 0x3C8EFA35 @ 0x1804422E8
//   弧→度 57.29578f（= 180/π 的 float 舍入）
#pragma once

#include <cmath>

namespace anchor::dsp
{

struct Vec3
{
    float x, y, z;
};

struct Spherical
{
    float azimuth;    // 度，atan2f(x, -z) * 57.29578f
    float elevation;  // 度，atan2f(y, hypotf(x,z)) * 57.29578f
    float radius;     // hypotf(hypotf(x,z), y)
};

inline constexpr float kDegToRad = 0.017453292519943295f;  // 0x3C8EFA35
inline constexpr float kRadToDeg = 57.29578f;

// ── 球坐标 → 单位方向向量（sub_1801A8C70 ③段）──
//   x =  sin(az)·cos(el)
//   y =  sin(el)
//   z = -cos(az)·cos(el)     ⭐ 负号：−Z 朝前
// 输入为度。返回向量长度 ≈ 1（未做原版后续的 0.001 钳位归一化——那属于 M2/M4 位置链）。
Vec3 dir_from_spherical(float azDeg, float elDeg);

// ── 直角 → 球坐标（sub_1801B07A0）──
Spherical spherical_from_cartesian(Vec3 p);

} // namespace anchor::dsp
