// M4 spatial 对拍测试（第一批：DirectEffectParams + 立体声旋转 + 混合）
//
// 基准：PROCESSBLOCK_FULL.md §3.5/§4 + DIRECT_EFFECT_PARAMS.md + IDA 行 470-612
#include "spatial/Spatial.h"
#include "dsp/distance.h"

#include <cmath>
#include <cstdio>
#include <cstring>

static int g_pass=0, g_fail=0;
static const char* g_group="";
#define GROUP(n) do{g_group=n;printf("\n【%s】\n",n);}while(0)
#define CHECK(c) do{if(c)++g_pass;else{++g_fail;printf("  ❌ %s:%d %s\n",g_group,__LINE__,#c);}}while(0)
#define CHECK_F(a,e,t) do{double _a=(double)(a),_e=(double)(e);if(fabs(_a-_e)<=(t))++g_pass;else{++g_fail;printf("  ❌ %s:%d %s=%.9g 期望%.9g\n",g_group,__LINE__,#a,_a,_e);}}while(0)

using namespace anchor::spatial;

int main()
{
    printf("══ M4 spatial 对拍（基准：IDA 行 378-612）══");

    GROUP("1 · DirectEffectParams 结构 44 字节 + flags=3");
    { DirectEffectParams p;
      CHECK(sizeof(DirectEffectParams)==44);
      build_direct_params(p, 2.0f);
      CHECK(p.flags==3);
      CHECK_F(p.directivity,1,1e-9);
      CHECK_F(p.occlusion,1,1e-9);
      CHECK_F(p.transmission[0],1,1e-9); }

    GROUP("2 · 距离律填入（M0 已验证公式）");
    { DirectEffectParams p;
      build_direct_params(p, 2.0f);
      CHECK_F(p.distanceAttenuation, std::pow(2.0,-0.3), 1e-6);
      build_direct_params(p, 0.5f);
      CHECK_F(p.distanceAttenuation, 1+(1-0.5)*0.22, 1e-6);
      build_direct_params(p, 0.1f);  // clamp 到 0.35
      CHECK_F(p.distanceAttenuation, 1+(1-0.35f)*0.22f, 1e-6); }

    GROUP("3 · 空气吸收填入（3 带，闭式解）");
    { DirectEffectParams p;
      build_direct_params(p, 10.0f);
      CHECK_F(p.airAbsorption[0], 0.997241f, 1e-5);
      CHECK_F(p.airAbsorption[1], 0.976787f, 1e-5);
      CHECK_F(p.airAbsorption[2], 0.777678f, 1e-5);
      build_direct_params(p, 0.5f);  // d<1 → 全 1
      CHECK_F(p.airAbsorption[2], 1.0f, 1e-6); }

    GROUP("4 · 立体声旋转角 θ = az*40+8 度");
    { Direction mainR, reflR;
      // extent=0, az=0 → θ=8°；输入 forward (0,0,-1) ANCHOR 坐标
      stereo_rotate(mainR, reflR, Direction{0,0,-1}, 0.0f, 0.0f);
      const float th = 8.0f*3.1415927f/180.0f;
      // 主方向 rotate -θ
      CHECK_F(mainR.x, -sinf(th), 1e-4);  // = sin(-θ)，输入 z=-1
      CHECK_F(reflR.x, sinf(th), 1e-4);   // 反射 +θ
      // az=1 → θ=48°
      stereo_rotate(mainR, reflR, Direction{0,0,-1}, 1.0f, 0.0f);
      const float th2 = 48.0f*3.1415927f/180.0f;
      CHECK_F(mainR.x, -sinf(th2), 1e-4); }

    GROUP("5 · extent 展宽（0.45 / 0.25 系数）");
    { Direction mainR, reflR;
      Direction in{0,0,-1};
      stereo_rotate(mainR, reflR, in, 0.0f, 1.0f);
      // extent>0 展宽后归一化，不应产生 NaN，长度≈1
      CHECK(!std::isnan(mainR.x) && !std::isnan(mainR.z));
      float mag = sqrt(mainR.x*mainR.x + mainR.y*mainR.y + mainR.z*mainR.z);
      CHECK_F(mag, 1.0f, 1e-4); }

    GROUP("6 · 25% 交叉混合（行 545-576）");
    { CHECK_F(stereo_crossmix(0.8f, 0.4f), (0.4f+0.8f)*0.25f, 1e-7);
      CHECK_F(stereo_crossmix(1.0f, 0.0f), 0.25f, 1e-7);
      CHECK_F(stereo_crossmix(-0.5f, 0.5f), 0.0f, 1e-7); }

    GROUP("7 · 响度补偿重导出（D-024）");
    { CHECK_F(loudness_comp(1.0f), 2.8f, 0.005);
      CHECK_F(loudness_comp(10.0f), 4.0f, 0.005); }

    GROUP("8 · 立体声空间混合 25% / 单声道 50%");
    { float L[4]={1,2,3,4}, R[4]={1,2,3,4};
      float rL[4]={0,0,0,0}, rR[4]={0,0,0,0};
      stereo_spatial_mix(L,R,rL,rR,4,true);
      CHECK_F(L[0],0.25f,1e-6); CHECK_F(L[1],0.5f,1e-6);
      float L2[4]={1,2,3,4}, R2[4]={1,2,3,4};
      stereo_spatial_mix(L2,R2,rL,rR,4,false);
      CHECK_F(L2[0],0.5f,1e-6); CHECK_F(R2[3],2.0f,1e-6); }
    { // 反射有值：(refl+wet)*0.25
      float L[2]={0.8f,0.4f}, R[2]={0.8f,0.4f};
      float rL[2]={0.4f,0.2f}, rR[2]={0.4f,0.2f};
      stereo_spatial_mix(L,R,rL,rR,2,true);
      CHECK_F(L[0],(0.4f+0.8f)*0.25f,1e-6);
      CHECK_F(R[1],(0.2f+0.4f)*0.25f,1e-6); }

    GROUP("9 · 响度补偿 750ms 平滑乘进湿缓冲");
    { double st=0; float target=2.8f, coef=0.01f;
      float L[2]={1,1}, R[2]={1,1};
      apply_autogain_smooth(st,target,coef,L,R,2,true);
      // 处理2样本后: 第1 st=0.028 (L[0]=0.028), 第2 st=(2.8-0.028)*0.01+0.028=0.05572 (R[1]=0.05572)
      CHECK_F(L[0],0.028f,1e-6);
      CHECK_F(st,0.05572,1e-5); CHECK_F(R[1],0.05572f,1e-5); }
    { // 无信号 → 清零
      double st=1.0; float L[1]={1},R[1]={1};
      apply_autogain_smooth(st,2.8f,0.01f,L,R,1,false);
      CHECK_F(L[0],0.0f,1e-9); CHECK_F(R[0],0.0f,1e-9); }
    { // 跨块持久：state 保留
      double st=0; float L[1]={1},R[1]={1};
      apply_autogain_smooth(st,2.8f,0.1f,L,R,1,true);
      double after1=st;
      apply_autogain_smooth(st,2.8f,0.1f,L,R,1,true);
      CHECK(st>after1); }

    printf("\n════════════════════════════════════\n");
    printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail==0?0:1;
}
