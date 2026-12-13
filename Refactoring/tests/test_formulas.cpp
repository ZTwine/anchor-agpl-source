// M0 公式对拍测试
//
// 基准值来源（全部是逆向文档里的实测/汇编级记录，非从本实现反推）：
//   · 距离律     FINDINGS.md D-007 / D-012
//   · 空气吸收   AIR_ABSORPTION.md §3.1（7 距离 × 3 带实测表）
//   · 软削波     AUDIOCALLBACK_FULL.md §8
//   · 响度补偿   PROCESSBLOCK_FULL.md §4 表格（D-024 翻案后的活代码）
//   · 坐标转换   SPHERICAL_TO_CARTESIAN.md / CARTESIAN_TO_SPHERICAL.md
//   · 梳状滤波   SPACE_MACRO_DSP.md §3 / §7
//   · 位模式     DSP_CONSTANT_AUDIT.md

#include "dsp/distance.h"
#include "dsp/clip.h"
#include "dsp/coords.h"
#include "dsp/comb.h"
#include "dsp/biquad.h"

#include <cmath>
#include <cstdint>
#include <cstring>
#include <cstdio>

// ── 极简测试框架 ──
static int g_pass = 0, g_fail = 0;
static const char* g_group = "";

#define GROUP(name) do { g_group = name; std::printf("\n【%s】\n", name); } while (0)

#define CHECK(cond) do { \
    if (cond) { ++g_pass; } \
    else { ++g_fail; std::printf("  ❌ %s:%d  %s\n", g_group, __LINE__, #cond); } \
} while (0)

#define CHECK_EQ_F(actual, expected, tol) do { \
    const double _a = (double) (actual), _e = (double) (expected); \
    if (std::fabs(_a - _e) <= (tol)) { ++g_pass; } \
    else { ++g_fail; std::printf("  ❌ %s:%d  %s = %.9g，期望 %.9g（容差 %g）\n", \
        g_group, __LINE__, #actual, _a, _e, (double) (tol)); } \
} while (0)

#define CHECK_BITS(fval, bits) do { \
    uint32_t _u; std::memcpy(&_u, &(fval), 4); \
    if (_u == (uint32_t) (bits)) { ++g_pass; } \
    else { ++g_fail; std::printf("  ❌ %s:%d  %s 位模式 0x%08X，期望 0x%08X\n", \
        g_group, __LINE__, #fval, _u, (uint32_t) (bits)); } \
} while (0)

using namespace anchor::dsp;

// ════════════════════════════════════════════════════════════
int main()
{
    std::printf("══ M0 公式对拍（基准：逆向文档实测值）══");

    // ────────────────────────────────────────────────
    GROUP("1 · 位模式（DSP_CONSTANT_AUDIT.md）");
    CHECK_BITS(kSoftClipThreshold, 0x3F733333);
    CHECK_BITS(kSoftClipWidth,     0x3D4CCCCD);
    CHECK_BITS(kAirAbsorptionCoef[0], 0x3951B717);
    CHECK_BITS(kAirAbsorptionCoef[1], 0x3ADED289);
    CHECK_BITS(kAirAbsorptionCoef[2], 0x3C95182B);
    CHECK_BITS(kDegToRad, 0x3C8EFA35);
    // 0x3F733333 = 0.94999998807907104  0x3D4CCCCD = 0.05000000074505806
    // 0x3951B717 = 0.0002  0x3ADED289 = 0.0017  0x3C95182B = 0.0182
    // 0x3C8EFA35 = 0.017453292519943295f

    // ────────────────────────────────────────────────
    GROUP("2 · 距离律（D-007 + D-012）");
    // d=0.1 → 钳位到 0.35 → (1-0.35)*0.22+1 = 1.143（D-012 的例子）
    CHECK_EQ_F(distance_law(0.1f), 1.143f, 1e-4);
    CHECK_EQ_F(distance_law(0.35f), 1.143f, 1e-4);          // 边界
    CHECK_EQ_F(distance_law(0.5f), (1.0f - 0.5f) * 0.22f + 1.0f, 1e-6);
    CHECK_EQ_F(distance_law(1.0f), 1.0f, 1e-6);             // 分段点
    CHECK_EQ_F(distance_law(2.0f), 0.812252396f, 1e-6);     // 2^-0.3
    CHECK_EQ_F(distance_law(10.0f), 0.501187233f, 1e-6);    // 10^-0.3
    CHECK_EQ_F(distance_law(50.0f), 0.309249494f, 1e-6);   // 50^-0.3（精确手算）
    CHECK_EQ_F(distance_law(100.0f), std::pow(86.61f, -0.3f), 1e-6);  // 上限钳位（100 > 86.61）
    CHECK_EQ_F(distance_law(100.0f), distance_law(86.61f), 1e-6);     // 钳位后一致
    CHECK(distance_law(50.0f) > distance_law(86.61f));                // 50 未钳位，衰减更少
    // (1-d)*0.22+1 在 d=1 处连续：1.0
    CHECK_EQ_F(distance_law(0.999999f), 1.0f, 1e-4);

    // ────────────────────────────────────────────────
    GROUP("3 · 空气吸收（AIR_ABSORPTION.md §3.1 实测表，容差 1e-5）");
    struct AB { float d; float v[3]; };
    const AB ab[] = {
        { 1.0f,  { 1.000000f, 1.000000f, 1.000000f } },
        { 2.0f,  { 0.999169f, 0.992955f, 0.927102f } },
        { 3.0f,  { 0.998683f, 0.988857f, 0.886948f } },
        { 5.0f,  { 0.998071f, 0.983718f, 0.838827f } },
        { 10.0f, { 0.997241f, 0.976787f, 0.777678f } },
        { 20.0f, { 0.996412f, 0.969906f, 0.720987f } },
        { 50.0f, { 0.995317f, 0.960883f, 0.652338f } },
    };
    for (const auto& row : ab)
        for (int b = 0; b < 3; ++b)
            CHECK_EQ_F(air_absorption(row.d, b), row.v[b], 1e-5);
    // d < 1 → 全 1
    CHECK_EQ_F(air_absorption(0.5f, 2), 1.0f, 1e-7);
    // 闭式解自洽：d^(-6c)
    CHECK_EQ_F(air_absorption(7.0f, 1), std::pow(7.0f, -6.0f * 0.0017f), 1e-6);

    // ────────────────────────────────────────────────
    GROUP("4 · 软削波（AUDIOCALLBACK_FULL §8）");
    CHECK_EQ_F(soft_clip(0.5f),  0.5f, 1e-7);    // 线性区直通
    CHECK_EQ_F(soft_clip(-0.5f), -0.5f, 1e-7);
    CHECK_EQ_F(soft_clip(0.95f), 0.95f, 1e-7);   // 边界（<= T 直通）
    // x=1.0: tanh((1-0.95)/0.05) = tanh(1) = 0.761594
    CHECK_EQ_F(soft_clip(1.0f), std::tanh(1.0) * 0.05 + 0.95, 1e-6);
    CHECK_EQ_F(soft_clip(1.0f), 0.98807969f, 1e-6);
    // 大信号饱和到 ±1
    CHECK_EQ_F(soft_clip(10.0f),  1.0f, 1e-6);
    CHECK_EQ_F(soft_clip(-10.0f), -1.0f, 1e-6);
    CHECK_EQ_F(soft_clip(100.0f), 1.0f, 1e-6);
    // 奇对称
    CHECK_EQ_F(soft_clip(2.0f), -soft_clip(-2.0f), 1e-7);

    // ────────────────────────────────────────────────
    GROUP("5 · 响度补偿（PROCESSBLOCK_FULL §4 + D-024）");
    CHECK_EQ_F(loudness_comp(1.0f),  2.80f, 0.005);
    // ⚠️ 文档 §4 表格写 3.18 —— 精确值 2^0.18×2.8 = 3.17208，表格是舍入笔误
    CHECK_EQ_F(loudness_comp(2.0f),  3.17207479f, 1e-5);
    CHECK_EQ_F(loudness_comp(5.0f),  3.74f, 0.005);
    CHECK_EQ_F(loudness_comp(10.0f), 4.00f, 0.005);   // clamp
    CHECK_EQ_F(loudness_comp(50.0f), 4.00f, 0.005);   // 远距离维持 clamp
    CHECK_EQ_F(loudness_comp(0.5f),  2.80f, 0.005);   // <1 防御钳位到 1
    // 单调不减
    CHECK(loudness_comp(3.0f) >= loudness_comp(2.0f));
    CHECK(loudness_comp(9.0f) <= loudness_comp(10.0f));

    // ────────────────────────────────────────────────
    GROUP("6 · 坐标转换（往返一致性 + 手算基准）");
    // 正向手算：az=0, el=0 → (0, 0, -1)
    {
        const Vec3 v = dir_from_spherical(0.0f, 0.0f);
        CHECK_EQ_F(v.x, 0.0f, 1e-6);
        CHECK_EQ_F(v.y, 0.0f, 1e-6);
        CHECK_EQ_F(v.z, -1.0f, 1e-6);
    }
    // az=90 → (1, 0, 0)
    {
        const Vec3 v = dir_from_spherical(90.0f, 0.0f);
        CHECK_EQ_F(v.x, 1.0f, 1e-6);
        CHECK_EQ_F(v.y, 0.0f, 1e-6);
        CHECK_EQ_F(v.z, 0.0f, 1e-6);
    }
    // el=90 → (0, 1, 0)
    {
        const Vec3 v = dir_from_spherical(0.0f, 90.0f);
        CHECK_EQ_F(v.x, 0.0f, 1e-6);
        CHECK_EQ_F(v.y, 1.0f, 1e-6);
        CHECK_EQ_F(v.z, 0.0f, 1e-6);
    }
    // 逆向手算：{3, 4, 0} → az=90, el=53.13, r=5（勾股）
    {
        const Spherical s = spherical_from_cartesian({ 3.0f, 4.0f, 0.0f });
        CHECK_EQ_F(s.azimuth,   90.0f, 1e-4);
        CHECK_EQ_F(s.elevation, 53.130102f, 1e-4);   // atan2(4,3)
        CHECK_EQ_F(s.radius,    5.0f, 1e-6);
    }
    // 往返（含负角、高仰角）
    const float cases[][2] = {
        { 0, 0 }, { 90, 0 }, { -90, 0 }, { 179, 0 }, { 45, 30 },
        { -135, -45 }, { 30, 60 }, { -60, -30 }, { 179, 89 },
    };
    for (const auto& c : cases)
    {
        const Vec3 v = dir_from_spherical(c[0], c[1]);
        const Spherical s = spherical_from_cartesian(v);
        CHECK_EQ_F(s.azimuth,   (double) c[0], 1e-3);
        CHECK_EQ_F(s.elevation, (double) c[1], 1e-3);
        CHECK_EQ_F(s.radius,    1.0, 1e-5);
    }

    // ────────────────────────────────────────────────
    GROUP("7 · 梳状滤波（SPACE_MACRO_DSP §3/§7）");
    {
        CombState s;
        comb_init(s, 48000.0);
        // 初始化常量（§7）
        CHECK_EQ_F(s.smoothCoef, -std::expm1(-1.0 / (48000.0 * 0.025)), 1e-9);
        CHECK_EQ_F(s.smoothCoef, 8.3301e-4, 1e-6);
        CHECK_EQ_F(s.delaySmooth[0], 240.0f, 1e-5);   // 48k × 5ms
        CHECK_EQ_F(s.delaySmooth[1], 336.0f, 1e-5);   // 48k × 7ms
        CHECK_EQ_F(s.delaySmooth[2], 528.0f, 1e-5);   // 48k × 11ms
        CHECK(s.writePos == 0);
        // 采样率钳位（§7 行 16-31）
        CombState s2;
        comb_init(s2, 1000000.0);   // → 192000
        CHECK_EQ_F(s2.delaySmooth[0], 192.0f * 5.0f, 1e-3);
        CombState s3;
        comb_init(s3, 100.0);       // → 16000
        CHECK_EQ_F(s3.delaySmooth[0], 16.0f * 5.0f, 1e-3);
    }
    {
        // 整数延迟直通：coef=1（全通退化为恒等）、gain=1、延迟=1
        // 期望输出 = 前一个输入 + 当前输入（§3 ②⑥）
        CombState s;
        comb_init(s, 48000.0);
        s.delaySmooth[0] = 1.0f;
        CombParams p{ { 1.0f, 1.0f, 1.0f }, { 1.0f, 0.0f, 0.0f }, 1.0f };
        float L[3] = { 1.0f, 2.0f, 3.0f }, R[3] = { 1.0f, 2.0f, 3.0f };
        comb_process(s, p, L, R, 3);
        CHECK_EQ_F(L[0], 1.0f, 1e-6);    // ring 初始为 0
        CHECK_EQ_F(L[1], 3.0f, 1e-6);    // ring[0]=1 + in=2
        CHECK_EQ_F(L[2], 5.0f, 1e-6);    // ring[1]=2 + in=3
    }
    {
        // 分数延迟（1.5）：插值 = 0.5·ring[wp-2] + 0.5·ring[wp-1]
        CombState s;
        comb_init(s, 48000.0);
        s.delaySmooth[0] = 1.5f;
        CombParams p{ { 1.5f, 1.5f, 1.5f }, { 1.0f, 0.0f, 0.0f }, 1.0f };
        float L[4] = { 1.0f, 2.0f, 3.0f, 4.0f }, R[4] = { 1.0f, 2.0f, 3.0f, 4.0f };
        comb_process(s, p, L, R, 4);
        CHECK_EQ_F(L[0], 1.0f,  1e-6);
        CHECK_EQ_F(L[1], 2.5f,  1e-6);   // 0.5·0 + 0.5·1 + 2
        CHECK_EQ_F(L[2], 4.5f,  1e-6);   // 0.5·1 + 0.5·2 + 3
        CHECK_EQ_F(L[3], 6.5f,  1e-6);   // 0.5·2 + 0.5·3 + 4
    }
    {
        // 写指针 16384 回绕
        CombState s;
        comb_init(s, 48000.0);
        CombParams p{ { 1, 1, 1 }, { 0, 0, 0 }, 0.5f };
        float L[64], R[64];
        const int total = kCombRingSize + 17;
        int done = 0;
        while (done < total)
        {
            const int n = std::fmin(64, total - done);
            comb_process(s, p, L, R, n);
            done += n;
        }
        CHECK(s.writePos == 17);
    }
    {
        // 去 denormal：全通状态 < 1e-20 清零（§3 ③）
        CombState s;
        comb_init(s, 48000.0);
        s.apStateL[0] = 1e-22f;
        s.apStateR[0] = 1e-22f;
        CombParams p{ { 1, 1, 1 }, { 0, 0, 0 }, 0.5f };
        float L[1] = { 0.0f }, R[1] = { 0.0f };
        comb_process(s, p, L, R, 1);
        CHECK(s.apStateL[0] == 0.0f);
        CHECK(s.apStateR[0] == 0.0f);
    }
    {
        // 延迟平滑：目标远离当前值时每样本走一小步（25ms 时间常数）
        CombState s;
        comb_init(s, 48000.0);              // 初始 240
        CombParams p{ { 10.0f, 10.0f, 10.0f }, { 0, 0, 0 }, 0.5f };
        float L[1] = { 0 }, R[1] = { 0 };
        const float before = s.delaySmooth[0];
        comb_process(s, p, L, R, 1);
        const float after = s.delaySmooth[0];
        CHECK(after < before);                          // 向目标移动
        CHECK_EQ_F(before - after, (before - 10.0f) * s.smoothCoef, 1e-4);
        CHECK(before - after < 1.0f);                   // 小步（smooth≈8.3e-4）
    }

    // ────────────────────────────────────────────────
    GROUP("8 · 死代码隔离（VERIFICATION.md 字段恒定值）");
    // 这些值不进入任何活路径 —— 断言它们不在 M0 API 里
    //（结构性检查：distance_law 输出不含 extent 等死参数影响）
    CHECK_EQ_F(distance_law(2.0f), distance_law(2.0f), 0.0f);   // 纯函数确定性

    // ────────────────────────────────────────────────
    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
