// M0 · 距离律 / 空气吸收 / 响度补偿
//
// 依据：
//   FINDINGS.md D-007（距离律两段式）
//   FINDINGS.md D-012（距离律钳位 [0.35, 86.61]）
//   FINDINGS.md D-024（响度补偿是活代码，默认激活）
//   docs/pseudocode/AIR_ABSORPTION.md §3（闭式解 + 7 组实测值）
//
// 汇编锚点（全部 L1 位模式验证）：
//   -0.3f      = 0xBE99999A @ 0x18048F4C0
//   0.22f      = 0x3E6147AE @ 0x180496C48
//   0.35f      = 0x3EB33333 @ 0x180449C78
//   86.61f     = 0x42AD3852 @ 0x180449CB4
//   0.18f      = 0x3E3851EC @ 0x18049AC34
//   2.8f / 4.0f            @ 0x18040A4xx 区域
#pragma once

namespace anchor::dsp
{

// ── 距离律（D-007 + D-012）──
// 原版 sub_180409310 行 383-385 + 汇编 0x1804098F8 的 cmovbe 钳位。
// 先钳位 [0.35, 86.61]，再两段式：
//   d >= 1.0f : powf(d, -0.30000001f)
//   d <  1.0f : (1.0f - d) * 0.22f + 1.0f
float distance_law(float d);

// ── 空气吸收（闭式解，AIR_ABSORPTION.md §3）──
// 原版走 phonon iplAirAbsorptionCalculate：
//   fakeDist = 6*log1pf(max(d-1,0)); absorption = expf(-coef*fakeDist)
// 数学等价闭式解（实测 7 距离全部一致，误差 < 1e-5）：
//   d <= 1.0f : 1.0f
//   d >  1.0f : powf(d, -6.0f * coef[band])
// band ∈ {0,1,2}（低/中/高），系数 {0.0002, 0.0017, 0.0182}
float air_absorption(float d, int band);

// ── 响度补偿（D-024，活代码，autoGain 参数门控默认开）──
// 原版 sub_180409310 行 634：a1+47476 = fminf(powf(v87, 0.18)*2.8, 4.0)
// v87 恒 >= 1.0（行 628 fmaxf 保证）。距离 1m → ×2.8，10m 封顶 ×4.0。
// 输出经 750ms 平滑后乘进湿声缓冲（M5 的职责）。
float loudness_comp(float d);

// 空气吸收系数（供测试/调试读取）
inline constexpr float kAirAbsorptionCoef[3] = {
    0.0002f,   // 0x3951B717
    0.0017f,   // 0x3ADED289
    0.0182f,   // 0x3C95182B
};

} // namespace anchor::dsp
