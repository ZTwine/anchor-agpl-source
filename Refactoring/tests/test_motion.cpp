// M3 motion 对拍测试（第一批：easing / custom_path / advance 相位）
//
// 基准来源：
//   · easing        sub_180407DA0 伪代码（4 case）
//   · custom_path   CUSTOM_PATH.md §2（IDA 逐行）
//   · advance       MOTION_ADVANCE_FULL.md §2-6（IDA 逐行）
//   · beatsPerCycle sub_180408A30 伪代码

#include "motion/easing.h"
#include "motion/custom_path.h"
#include "motion/advance.h"

#include <cmath>
#include <cstdio>

static int g_pass = 0, g_fail = 0;
static const char* g_group = "";
#define GROUP(name) do { g_group = name; std::printf("\n【%s】\n", name); } while (0)
#define CHECK(cond) do { \
    if (cond) ++g_pass; \
    else { ++g_fail; std::printf("  ❌ %s:%d %s\n", g_group, __LINE__, #cond); } \
} while (0)
#define CHECK_F(actual, expected, tol) do { \
    double _a = (double)(actual), _e = (double)(expected); \
    if (std::fabs(_a-_e) <= (tol)) ++g_pass; \
    else { ++g_fail; std::printf("  ❌ %s:%d %s = %.9g，期望 %.9g\n", \
        g_group, __LINE__, #actual, _a, _e); } \
} while (0)

using namespace anchor::motion;

int main()
{
    std::printf("══ M3 motion 对拍（基准：IDA sub_180407DA0/406690/4072E0/408A30）══");

    // ── easing ──
    GROUP("1 · easing（sub_180407DA0 四个 case）");
    CHECK_F(easing(0.5, 0), 0.5, 1e-9);        // Linear
    CHECK_F(easing(0.25, 1), 0.0625, 1e-9);    // EaseIn = v²
    CHECK_F(easing(0.5, 2), 0.75, 1e-9);       // EaseOut = 1-(1-v)²
    CHECK_F(easing(0.5, 3), 0.5, 1e-9);        // EaseInOut smoothstep
    CHECK_F(easing(0.25, 3), 0.15625, 1e-9);   // (3-0.5)*0.0625
    // clamp [0,1]
    CHECK_F(easing(-1.0, 0), 0.0, 1e-9);
    CHECK_F(easing(2.0, 0), 1.0, 1e-9);
    CHECK_F(easing(-1.0, 1), 0.0, 1e-9);
    CHECK_F(easing(2.0, 2), 1.0, 1e-9);
    // 端点
    CHECK_F(easing(0.0, 3), 0.0, 1e-9);
    CHECK_F(easing(1.0, 3), 1.0, 1e-9);

    // ── custom path ──
    GROUP("2 · custom_path 段内线性插值（CUSTOM_PATH §2.3/2.4）");
    {
        PathNode nodes[3] = {
            {0, 0, 0, 0.0f},
            {10, 0, 0, 0.5f},
            {10, 10, 0, 1.0f},
        };
        float o[3];
        eval_custom_path(o, nodes, 3, 0.25, false, false);
        CHECK_F(o[0], 5, 1e-5);   CHECK_F(o[1], 0, 1e-5);
        eval_custom_path(o, nodes, 3, 0.75, false, false);
        CHECK_F(o[0], 10, 1e-5);  CHECK_F(o[1], 5, 1e-5);
        eval_custom_path(o, nodes, 3, 0.0, false, false);
        CHECK_F(o[0], 0, 1e-5);
        eval_custom_path(o, nodes, 3, 1.0, false, false);
        CHECK_F(o[0], 10, 1e-5);  CHECK_F(o[1], 10, 1e-5);
    }
    GROUP("3 · custom_path reverse（相位取反）");
    {
        PathNode nodes[2] = { {0,0,0,0}, {10,0,0,1} };
        float o[3];
        eval_custom_path(o, nodes, 2, 0.25, false, true);
        CHECK_F(o[0], 7.5, 1e-5);    // t = 1-0.25 = 0.75 → x=7.5
        eval_custom_path(o, nodes, 2, 0.75, false, true);
        CHECK_F(o[0], 2.5, 1e-5);
    }
    GROUP("4 · custom_path smoothstep 段内（pathSmooth）");
    {
        // ⭐ IDA 确认：首尾不重合 + pathSmooth → t/=0.85（闭环压缩），段内只做【一次】smoothstep
        PathNode nodes[2] = { {0,0,0,0}, {10,0,0,1} };
        float o[3];
        auto ss = [](float u){ return (3.0f-2.0f*u)*(u*u); };
        eval_custom_path(o, nodes, 2, 0.5, true, false);
        CHECK_F(o[0], 10.0f * ss(0.5f/0.85f), 1e-4);    // t=0.5/0.85=0.588, ss=0.631
        eval_custom_path(o, nodes, 2, 0.25, true, false);
        CHECK_F(o[0], 10.0f * ss(0.25f/0.85f), 1e-4);   // t=0.25/0.85=0.294
    }
    GROUP("5 · custom_path 末段 15% 闭环（首尾不重合）");
    {
        PathNode nodes[3] = {
            {0, 0, 0, 0.0f},
            {10, 0, 0, 0.85f},
            {0, 0, 0, 1.0f},   // 首尾重合 → 不触发闭环
        };
        float o[3];
        eval_custom_path(o, nodes, 3, 0.95, true, false);
        // 首尾重合：不走闭环，但段内 smoothstep 生效
        // u=(0.95-0.85)/0.15=0.667, smoothstep(0.667)=0.7407
        auto ss = [](float u){ return (3.0f-2.0f*u)*(u*u); };
        CHECK_F(o[0], 10 + (0 - 10) * ss(0.6666667f), 1e-3);
    }
    {
        // 首尾不重合：最后 15% smoothstep 回起点
        PathNode nodes[3] = {
            {0, 0, 0, 0.0f},
            {10, 0, 0, 0.85f},
            {10, 5, 0, 1.0f},  // 首尾距离 = sqrt(100+25) > 0.001
        };
        float o[3];
        eval_custom_path(o, nodes, 3, 1.0, true, false);
        // t=1 → u=(1-0.85)/0.15=1 → smoothstep(1)=1 → out=first
        CHECK_F(o[0], 0, 1e-5);   CHECK_F(o[1], 0, 1e-5);
        eval_custom_path(o, nodes, 3, 0.85, true, false);
        // t=0.85 → u=0 → smoothstep(0)=0 → out=last
        CHECK_F(o[0], 10, 1e-5);  CHECK_F(o[1], 5, 1e-5);
    }
    GROUP("6 · custom_path 边界（超出返回末节点 / 防除零）");
    {
        PathNode nodes[2] = { {0,0,0,0}, {3,4,5,0.2f} };
        float o[3];
        eval_custom_path(o, nodes, 2, 0.9, false, false);
        CHECK_F(o[0], 3, 1e-5);  CHECK_F(o[1], 4, 1e-5);  CHECK_F(o[2], 5, 1e-5);
        // 相邻 time 相同：防除零（1e-6）不应产生 NaN
        PathNode dup[2] = { {0,0,0,0.5f}, {6,0,0,0.5f} };
        eval_custom_path(o, dup, 2, 0.5, false, false);
        CHECK(!std::isnan(o[0]));
    }

    // ── beats_per_cycle ──
    GROUP("7 · beats_per_cycle（sub_180408A30）");
    CHECK_F(beats_per_cycle(0, false, 0, 0), 0.25, 1e-9);   // pow(2,0)*0.25
    CHECK_F(beats_per_cycle(1, false, 0, 0), 0.5, 1e-9);
    CHECK_F(beats_per_cycle(2, false, 0, 0), 1.0, 1e-9);
    CHECK_F(beats_per_cycle(3, false, 0, 0), 2.0, 1e-9);
    CHECK_F(beats_per_cycle(4, true, 4, 4), 4.0, 1e-9);     // pow(2,0)*4*4/4
    CHECK_F(beats_per_cycle(5, true, 4, 4), 8.0, 1e-9);     // pow(2,1)*4
    CHECK_F(beats_per_cycle(7, true, 4, 4), 32.0, 1e-9);    // pow(2,3)*4
    CHECK_F(beats_per_cycle(4, true, 0, 4), 0.0, 1e-9);     // num<=0 → 0
    CHECK_F(beats_per_cycle(4, false, 4, 4), 0.0, 1e-9);    // 无拍号 → 0

    // ── 圈相位翻转 ──
    GROUP("8 · reverse 翻转（MOTION_ADVANCE_FULL §3）");
    {
        AdvanceState st;
        st.lastReverse = false;
        st.directionPhase = 0;
        MotionStateView ms;
        ms.spatialModel = true; ms.type = 2; ms.reverse = true;
        ms.easingType = 0; st.phase = 0.5;
        apply_reverse_flip(st, ms);
        // Orbit: mult=1, delta = 0.5*(1-(-1))*1 = 1.0, remainder(1,1)=0
        CHECK_F(st.directionPhase, 0.0, 1e-6);
        CHECK(st.lastReverse == true);
    }
    {
        // Spiral: mult=turns
        AdvanceState st;
        st.lastReverse = false; st.directionPhase = 0;
        MotionStateView ms;
        ms.spatialModel = true; ms.type = 6; ms.reverse = true;
        ms.turns = 2.0f; ms.easingType = 0; st.phase = 0.25;
        apply_reverse_flip(st, ms);
        // delta = 0.25*2*2 = 1.0 → remainder(1,1)=0
        CHECK_F(st.directionPhase, 0.0, 1e-6);
    }
    {
        // Linear(1): 不翻转
        AdvanceState st;
        st.lastReverse = false; st.directionPhase = 0.3f;
        MotionStateView ms;
        ms.spatialModel = true; ms.type = 1; ms.reverse = true;
        apply_reverse_flip(st, ms);
        CHECK_F(st.directionPhase, 0.3f, 1e-6);
        CHECK(st.lastReverse == true);   // 仍记录 reverse
    }
    {
        // spatialModel=false: 完全跳过
        AdvanceState st;
        st.lastReverse = false; st.directionPhase = 0.3f;
        MotionStateView ms;
        ms.spatialModel = false; ms.type = 2; ms.reverse = true;
        apply_reverse_flip(st, ms);
        CHECK_F(st.directionPhase, 0.3f, 1e-6);
    }

    // ── check_reset ──
    GROUP("9 · 模型变更重置（MOTION_ADVANCE_FULL §2）");
    {
        AdvanceState st;
        st.lastType = 0; st.lastShapeId = 0;
        MotionStateView ms;
        ms.type = 2; ms.shapeId = 0; ms.spatialModel = true;
        ms.phaseInit = 1.5f; ms.initPhaseOff = 0.25f; ms.reverse = false;
        check_reset(st, ms);
        CHECK_F(st.phase, 1.5, 1e-6);           // spatialModel → phaseInit
        CHECK_F(st.directionPhase, 0.25f, 1e-6);
        CHECK(st.lastType == 2);
    }
    {
        AdvanceState st;
        st.lastType = 0; st.lastShapeId = 0;
        MotionStateView ms;
        ms.type = 2; ms.shapeId = 0; ms.spatialModel = false;
        ms.phaseInit = 1.5f;
        check_reset(st, ms);
        CHECK_F(st.phase, 0.0, 1e-6);           // 非 spatial → 0
    }
    {
        // phaseInit clamp [0,2]
        AdvanceState st;
        st.lastType = 0;
        MotionStateView ms;
        ms.type = 2; ms.spatialModel = true; ms.phaseInit = 5.0f;
        check_reset(st, ms);
        CHECK_F(st.phase, 2.0, 1e-6);
    }

    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
