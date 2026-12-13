// M4 · 湿声生成（sub_180409310 的空间化部分）
//
// 依据：docs/pseudocode/PROCESSBLOCK_FULL.md §3.5/§4-7
//       docs/pseudocode/DIRECT_EFFECT_PARAMS.md（44 字节结构）
//       docs/pseudocode/STEREO_PATH_FULL.md + IDA 行 470-612（本轮复核）
//       M0 已验证的距离律 / 空气吸收 / 响度补偿公式
//
// 职责：给定源位置 + 快照参数，构建 IPLDirectEffectParams 和 Binaural 方向，
//       描述立体声分派与 25% 反射混合。真正的 phonon 调用由 M1 的 Phonon 桥执行。
#pragma once

#include <cstdint>

namespace anchor::spatial
{

// IPLDirectEffectParams（44 字节，Steam Audio 4.8.1）
// 位布局见 DIRECT_EFFECT_PARAMS.md §1
struct DirectEffectParams
{
    uint32_t flags = 0;             // +0  = 3 (APPLY_DISTANCE_ATTENUATION | APPLY_AIR_ABSORPTION)
    uint32_t transmissionType = 0;  // +4  未使用
    float distanceAttenuation = 1;  // +8  距离律
    float airAbsorption[3] = {1, 1, 1};  // +12  低/中/高
    float directivity = 1;          // +24 未使用
    float occlusion = 1;            // +28 未使用
    float transmission[3] = {1, 1, 1};   // +32 未使用
};

// 方向向量（IPLBinauralEffectParams.direction）
// ⚠️ 坐标系 X右/Y上/-Z前；ANCHOR 内部用 Z/Y/X 顺序（D-005）
struct Direction
{
    float x, y, z;
};

// 构建 DirectEffectParams（processBlock 行 378-400）
//   distance = 源位置模长（已 clamp [0.35,86.61]）
//   air absorption 用 M0 的闭式解 d^(-6c)，
//   原版走 phonon 的 log1p*6 + expf；两者实测等价（AIR_ABSORPTION.md）
void build_direct_params(DirectEffectParams& out, float distance);

// 立体声反射方向旋转（行 488-540）
//   主方向 rotate -θ，反射方向 rotate +θ
//   θ = ((v61 * 40.0) + 8.0) * π / 180    ← v61=方位角平滑状态(0..1)
//   ⚠️ 文档称"固定 8°"，但汇编显示 v61 参与 → 8°~48° 动态；待 m4-direct 确认
//   extent>0 时先对方向做归一化 + 展宽调整
void stereo_rotate(Direction& mainOut, Direction& reflOut,
                   const Direction& in, float azimuthSmooth, float extent);

// 25% 混合（行 543-578）：wet[i] = (refl[i] + wet[i]) * 0.25
inline float stereo_crossmix(float wet, float reflection)
{
    return (reflection + wet) * 0.25f;
}

// 响度补偿增益（M0 已实现，这里重导出方便 M4 使用）
float loudness_comp(float distance);

// 响度补偿的 750ms 一阶平滑 + 乘进湿缓冲（processBlock 行 636-730，活代码）
//   target = autoGain ? loudness_comp(distance) : 1.0
//   smooth += (target - smooth) * coef        （double 状态）
//   wetL[i] *= smooth;  wetR[i] *= smooth
// coef = 1 - exp(-1/(sr*0.75))；无输入信号时输出清零
// state 跨块持久（double）
void apply_autogain_smooth(double& state, float target, float coef,
                           float* wetL, float* wetR, int n, bool hasSignal);

// 立体声空间混合（行 543-578）：wet[i] = (reflection[i] + wet[i]) * 0.25
// 单声道（行 595-612）：wetL/R 各 ×0.5
void stereo_spatial_mix(float* wetL, float* wetR,
                        const float* reflL, const float* reflR, int n, bool stereo);

} // namespace anchor::spatial
