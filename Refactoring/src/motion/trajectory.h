// M3 · 轨迹求值（sub_180407E30，251 行）
//
// 依据：IDA 逐行 + 子代理 traj-research 汇编核对（9 个 case + 尾部变换）
// 坐标系：X 右 / Y 上 / −Z 前；输出 (v9=x, v10=y, v11=z)
//
// MotionState 字段索引（float 索引 → 语义）：
//   [0] type  [6] scale  [7] duration  [8] radius  [9] height
//   [10] heading  [11] closest  [12..14] startXYZ  [15..17] endXYZ
//   [19] orbitStart  [20] orbitTilt  [22] motionPlayback(int)
//   [23] easing  [30] radiusEnd  [31] heightEnd  [32] turns
//   [33] sweepEnd  [34] figureWidth  [39] initPhaseOff
// byte: +8 motionLoop  +10 reverse  +84 spatialModel
#pragma once

namespace anchor::motion
{

struct TrajState
{
    int  type;
    int  motionPlayback;   // byte 88，==0 (Legacy) 才启用 pingpong 重塑
    bool motionLoop;       // byte 8
    bool reverse;          // byte 10
    float scale;           // [6]
    float radius, height, heading, closest;
    float startX, startY, startZ;
    float endX, endY, endZ;
    float orbitStart, orbitTilt;
    float radiusEnd, heightEnd, turns, sweepEnd, figureWidth;
    float initPhaseOff;    // [39]
    int   easingType;      // [23]
};

// sub_180407E30：给定归一化相位 phase，求模型局部 XYZ（未做尾部旋转）
// 注意：Static(0) 在本函数恒返回 (0,0,0)，真实位置由上层 compose 补。
// customPathNodes: 节点数组（case 5 用），可为 nullptr
void eval_trajectory(float out[3], const TrajState& s, double phase);

// 尾部统一变换（伪代码 223-249）：tilt(X) → heading(Y) → scale
// 输入 local XYZ，输出世界 XYZ
void apply_tail_transform(float out[3], const float local[3], const TrajState& s);

} // namespace anchor::motion
