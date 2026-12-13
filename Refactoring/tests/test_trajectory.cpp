// M3 · 轨迹求值单测
//
// 基准来源：IDA sub_180407E30 逐 case 反编译（子代理 traj-research 汇编核对）
// 关键易错点：Flyby tanh 曲线、FigureEight sin(2ω)、Spiral ×360、尾部 tilt→yaw→scale

#include "motion/trajectory.h"
#include "motion/easing.h"

#include <cmath>
#include <cstdio>

static int g_pass = 0, g_fail = 0;
static const char* g_group = "";
#define GROUP(name) do { g_group = name; std::printf("\n【%s】\n", name); } while (0)
#define CHECK_F(actual, expected, tol) do { \
    double _a = (double)(actual), _e = (double)(expected); \
    if (std::fabs(_a-_e) <= (tol)) ++g_pass; \
    else { ++g_fail; std::printf("  ❌ %s:%d %s = %.9g，期望 %.9g (tol %g)\n", \
        g_group, __LINE__, #actual, _a, _e, (double)(tol)); } \
} while (0)
#define CHECK(cond) do { if(cond)++g_pass; else {++g_fail; printf("  ❌ %s:%d %s\n",g_group,__LINE__,#cond);} } while(0)

using namespace anchor::motion;

static TrajState base()
{
    TrajState s{};
    s.type = 0; s.motionPlayback = 1; s.motionLoop = false; s.reverse = false;
    s.scale = 1.0f; s.radius = 1.0f; s.height = 0.0f;
    s.heading = 0.0f; s.orbitTilt = 0.0f; s.orbitStart = 0.0f;
    s.easingType = 0; s.initPhaseOff = 0.0f;
    return s;
}

int main()
{
    std::printf("══ M3 trajectory 对拍（基准：IDA sub_180407E30 逐 case）══");
    float o[3];

    GROUP("1 · Static(0) 恒 (0,0,0)");
    { auto s = base(); s.type = 0; eval_trajectory(o, s, 0.5);
      CHECK_F(o[0],0,1e-9); CHECK_F(o[1],0,1e-9); CHECK_F(o[2],0,1e-9); }

    GROUP("2 · Linear(1) start→end");
    { auto s = base(); s.type = 1;
      s.startX=0; s.endX=10; s.startY=1; s.endY=1; s.startZ=2; s.endZ=2;
      eval_trajectory(o, s, 0.0); CHECK_F(o[0],0,1e-5);
      eval_trajectory(o, s, 0.5); CHECK_F(o[0],5,1e-5);
      eval_trajectory(o, s, 1.0); CHECK_F(o[0],10,1e-5); }
    { auto s = base(); s.type = 1; s.reverse = true;
      s.startX=0; s.endX=10;
      eval_trajectory(o, s, 0.25); CHECK_F(o[0],7.5,1e-5); }

    GROUP("3 · Orbit(2) 圆轨迹 + reverse 符号");
    { auto s = base(); s.type = 2; s.radius = 5; s.height = 2;
      eval_trajectory(o, s, 0.0);   // θ=0: x=0, z=-5
      CHECK_F(o[0],0,1e-4); CHECK_F(o[1],2,1e-5); CHECK_F(o[2],-5,1e-4);
      eval_trajectory(o, s, 0.25);  // θ=π/2: x=5, z=0
      CHECK_F(o[0],5,1e-4); CHECK_F(o[2],0,1e-4);
      eval_trajectory(o, s, 0.5);   // θ=π: x=0, z=+5
      CHECK_F(o[0],0,1e-4); CHECK_F(o[2],5,1e-4); }
    { auto s = base(); s.type = 2; s.radius = 5; s.reverse = true;
      eval_trajectory(o, s, 0.25);  // sign=-1 → θ=-π/2 → x=-5
      CHECK_F(o[0],-5,1e-4); }

    GROUP("4 · Flyby(3) tanh 曲线 + closest 只偏 XZ");
    { auto s = base(); s.type = 3;
      s.startX=-10; s.endX=10; s.startY=1; s.endY=1; s.startZ=0; s.endZ=0;
      s.closest = 2.0f;
      eval_trajectory(o, s, 0.5);   // g=0.5 → xb=0, L=20, x=0+0*2/20=0, z=0-20*2/20=-2
      CHECK_F(o[0],0,1e-3); CHECK_F(o[1],1,1e-4); CHECK_F(o[2],-2,1e-3);
      eval_trajectory(o, s, 0.0);   // g=0 → xb=-10
      CHECK_F(o[0],-10,1e-2); }

    GROUP("5 · Oscillation(4) 往返 cos");
    { auto s = base(); s.type = 4;
      s.startX=0; s.endX=10;
      eval_trajectory(o, s, 0.0); CHECK_F(o[0],0,1e-4);
      eval_trajectory(o, s, 0.5); CHECK_F(o[0],10,1e-4);  // u=0.5-cos(π)*0.5=1
      eval_trajectory(o, s, 1.0); CHECK_F(o[0],0,1e-4); } // u=0.5-cos(2π)*0.5=0

    GROUP("6 · Spiral(6) 半径渐变 / Helix(7) 高度渐变");
    { auto s = base(); s.type = 6; s.radius=1; s.radiusEnd=5; s.turns=1; s.height=3;
      eval_trajectory(o, s, 0.0);  // R=1, θ=0 → x=0,z=-1
      CHECK_F(o[1],3,1e-5); CHECK_F(o[2],-1,1e-4);
      eval_trajectory(o, s, 1.0);  // R=5, θ=2π → x=0,z=-5
      CHECK_F(o[2],-5,1e-4); }
    { auto s = base(); s.type = 7; s.radius=2; s.height=0; s.heightEnd=8; s.turns=1;
      eval_trajectory(o, s, 0.0); CHECK_F(o[1],0,1e-4);
      eval_trajectory(o, s, 1.0); CHECK_F(o[1],8,1e-4);
      CHECK_F(std::hypotf(o[0],o[2]), 2, 1e-4); } // 半径固定

    GROUP("7 · Sweep(8) 扫角");
    { auto s = base(); s.type = 8; s.radius=3; s.orbitStart=0; s.sweepEnd=90; s.height=1;
      eval_trajectory(o, s, 0.0);  // angle=0 → x=0,z=-3
      CHECK_F(o[0],0,1e-4); CHECK_F(o[2],-3,1e-4);
      eval_trajectory(o, s, 1.0);  // angle=90 → x=3,z=0
      CHECK_F(o[0],3,1e-4); CHECK_F(o[2],0,1e-4); }

    GROUP("8 · FigureEight(9) sin(2ω) 双纽线");
    { auto s = base(); s.type = 9; s.radius=4; s.figureWidth=2; s.height=0; s.initPhaseOff=0;
      eval_trajectory(o, s, 0.0);   // ω=0: p=0, q=-4 → x=0, z=-4
      CHECK_F(o[0],0,1e-3); CHECK_F(o[2],-4,1e-3);
      eval_trajectory(o, s, 0.25);  // ω=π/2: p=sin(π)*1=0, q=cos(π/2)*-4=0 → (0,0)
      CHECK_F(std::hypotf(o[0],o[2]), 0, 1e-3);
      eval_trajectory(o, s, 0.125); // ω=π/4: p=sin(π/2)*1=1, q=cos(π/4)*-4=-2.83
      CHECK_F(o[0],1,1e-3); }

    GROUP("9 · 尾部变换 tilt→yaw→scale");
    { auto s = base(); s.scale=2; s.heading=0; s.orbitTilt=0;
      float local[3]={1,2,3}; apply_tail_transform(o, local, s);
      CHECK_F(o[0],2,1e-5); CHECK_F(o[1],4,1e-5); CHECK_F(o[2],6,1e-5); }
    { auto s = base(); s.scale=1; s.heading=90; s.orbitTilt=0;  // yaw 90°
      float local[3]={1,0,0}; apply_tail_transform(o, local, s);
      // x'=1*cos90 - 0*sin90=0; z'=0*cos90+sin90*1=1
      CHECK_F(o[0],0,1e-5); CHECK_F(o[2],1,1e-5); }
    { auto s = base(); s.scale=1; s.heading=0; s.orbitTilt=90;  // tilt 90°
      float local[3]={0,0,1}; apply_tail_transform(o, local, s);
      // v63=cos90*1+sin90*0=0; y1=cos90*0-sin90*1=-1
      CHECK_F(o[1],-1,1e-5); CHECK_F(o[2],0,1e-5); }
    { // scale clamp + NaN
      auto s = base(); s.scale=100; float l[3]={1,0,0};
      apply_tail_transform(o,l,s); CHECK_F(o[0],3,1e-5);   // clamp 3
      s.scale=-1; apply_tail_transform(o,l,s); CHECK_F(o[0],0.1,1e-5);  // clamp 0.1
      s.scale=std::nanf(""); apply_tail_transform(o,l,s); CHECK_F(o[0],0.1,1e-5); } // NaN→0.1

    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
