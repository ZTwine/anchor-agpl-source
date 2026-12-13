// M5 engine 对拍测试（第一批：RMS autoGain / 软削波 / mono / duck ramp）
//
// 基准：AUDIOCALLBACK_FULL.md §8/§9/§10
#include "engine/OutputChain.h"

#include <cmath>
#include <cstdio>

static int g_pass=0,g_fail=0;
static const char* g_group="";
#define GROUP(n) do{g_group=n;printf("\n【%s】\n",n);}while(0)
#define CHECK(c) do{if(c)++g_pass;else{++g_fail;printf("  ❌ %s:%d %s\n",g_group,__LINE__,#c);}}while(0)
#define CHECK_F(a,e,t) do{double _a=(double)(a),_e=(double)(e);if(fabs(_a-_e)<=(t))++g_pass;else{++g_fail;printf("  ❌ %s:%d %s=%.9g 期望%.9g\n",g_group,__LINE__,#a,_a,_e);}}while(0)

using namespace anchor::engine;
static bool FloatBetween(float v,float lo,float hi){return v>=lo&&v<=hi;}

int main()
{
    printf("══ M5 engine 对拍（基准：IDA sub_180403C10 行 396-539）══");

    GROUP("1 · 软削波（M0 已位模式验证）");
    CHECK_F(soft_clip_output(0.5f),0.5f,1e-7);
    CHECK_F(soft_clip_output(1.0f),std::tanh(1.0)*0.05+0.95,1e-6);
    CHECK_F(soft_clip_output(10.0f),1.0f,1e-6);
    CHECK_F(soft_clip_output(std::nanf("")),0.0f,1e-9);

    GROUP("2 · RMS autoGain 累加（128 样本触发）");
    {
        RmsAutoGain g;
        bool fired=false;
        for(int i=0;i<127;++i) fired |= g.accumulate(1.0,1.0,48000);
        CHECK(!fired);                       // 127 样本不触发
        fired = g.accumulate(1.0,1.0,48000);
        CHECK(fired);                        // 第128触发
        CHECK(g.count==0);                   // 触发后清零
    }

    GROUP("3 · RMS autoGain 目标 = sqrt(out/in) 钳位");
    {
        // 输出功率 = 输入功率 → target=1 → wet 保持 1
        RmsAutoGain g;
        for(int i=0;i<128;++i) g.accumulate(1.0,1.0,48000);
        CHECK_F(g.wet,1.0f,1e-5);
    }
    {
        // 输出功率 = 4× 输入 → target=2 → wet 向 2 移动（小步）
        RmsAutoGain g;
        for(int i=0;i<128;++i) g.accumulate(1.0,4.0,48000);
        CHECK(g.wet>1.0f && g.wet<2.0f);
        double forget = -std::expm1(-128.0/(0.2*48000));
        CHECK_F(g.wet, (2.0-1.0)*forget+1.0, 1e-5);
    }
    {
        // 防除零：输入能量≈0 → 不更新
        RmsAutoGain g; g.wet=1.0f;
        for(int i=0;i<128;++i) g.accumulate(1e-12,1e-10,48000);
        CHECK_F(g.wet,1.0f,1e-6);
    }

    GROUP("4 · 钳位 [0.001, 32]（极端功率比）");
    {
        // 输出远大于输入 → target 封顶 32，wet 向 32 移动但仍远小于 32（小步）
        RmsAutoGain g;
        for(int i=0;i<128;++i) g.accumulate(1.0,1000000.0,48000);
        CHECK(g.wet>1.0f && g.wet<=32.0f);
        // 输出远小于输入 → target 钳到 0.001，wet 向下移动
        RmsAutoGain g2;
        for(int i=0;i<128;++i) g2.accumulate(1.0,1e-12,48000);
        CHECK(g2.wet<1.0f && g2.wet>=0.001f);
    }

    GROUP("5 · monoMonitor 平滑 + 突变直接跳");
    {
        MonoMonitor m;
        float c=0.1f;
        CHECK_F(m.process(0,0,true,c),c,1e-6);          // 0→0.1
        CHECK_F(m.process(0,0,true,c),c+(1-c)*c,1e-6); // 继续升
        // 接近目标时直接跳
        m.mix=0.9999995f;
        CHECK_F(m.process(0,0,true,c),1.0f,1e-9);      // |mix-target|<1e-6 → 跳
    }
    {
        MonoMonitor m;   // false → 向 0
        m.mix=1.0f;
        float v=m.process(0,0,false,0.5f);
        CHECK_F(v,0.5f,1e-6);
    }

    GROUP("6 · duck ramp 限幅 ±rate");
    {
        float st=0.0f, rate=0.001f;
        CHECK_F(duck_ramp(st,true,rate),0.001f,1e-9);
        CHECK_F(duck_ramp(st,true,rate),0.002f,1e-9);
        CHECK_F(duck_ramp(st,false,rate),0.001f,1e-9);  // 下降
        // 大 rate 直接到目标
        float st2=0.0f;
        CHECK_F(duck_ramp(st2,true,1.0f),1.0f,1e-9);
    }

    GROUP("7 · duck 速率默认 1/(0.015*sr)（修正 0.001）");
    { CHECK_F(duck_rate_default(48000.0),1.0/(0.015*48000),1e-6);
      CHECK(duck_rate_default(48000.0)>0.0013f);  // ≠ 0.001
      CHECK_F(duck_rate_default(96000.0),1.0/(0.015*96000),1e-6); }

    GROUP("8 · 交叉淡入稳态");
    { CHECK_F(wet_crossfade(2.0f,1.0f,1.0f),2.0f,1e-6);   // 全湿
      CHECK_F(wet_crossfade(2.0f,1.0f,0.0f),1.0f,1e-6);   // 全干
      CHECK_F(wet_crossfade(2.0f,1.0f,0.5f),1.5f,1e-6); }

    GROUP("9 · apply_mono 双声道");
    { float L=1,R=3; apply_mono(L,R,1.0f);   // 全 mono → 都是 (1+3)/2=2
      CHECK_F(L,2.0f,1e-6); CHECK_F(R,2.0f,1e-6);
      float L2=1,R2=3; apply_mono(L2,R2,0.5f);  // 半混
      CHECK_F(L2,1.5f,1e-6); CHECK_F(R2,2.5f,1e-6); }

    GROUP("10 · OutputProcessor 整链：稳态直通");
    { OutputProcessor p; p.prepare(48000.0);
      SnapshotGates g{}; g.hasHrtf=true; g.bypass=false; g.wet=1.0f;
      g.motionEnabled=true; g.outputGainDb=0.0f;
      // 湿声=干声=常数，wetfade 初值1 → 输出≈输入（增益包络平滑从1起步）
      float L,R;
      for(int i=0;i<4;++i) p.processOne(L,R,0.5f,0.5f,0.5f,0.5f,g,48000.0);
      CHECK(!std::isnan(L)&&!std::isnan(R));
      CHECK(FloatBetween(L,0.4f,0.6f)); }
    GROUP("11 · OutputProcessor 无 HRTF 直通干声（延迟一整块）");
    { OutputProcessor p; p.prepare(48000.0);
      SnapshotGates g{}; g.hasHrtf=false; g.wet=1.0f; g.outputGainDb=0.0f;
      float L,R;
      // dry 用环形缓冲旧值 → 第一块输出 0（历史干声全 0）
      p.processOne(L,R,0.3f,-0.3f,0.9f,0.9f,g,48000.0);
      CHECK(FloatBetween(L,-0.01f,0.01f));   // 延迟一块：首帧为 0
      // 跑满 128 帧（填满环形）后，输出应为 128 帧前的输入 0.3/-0.3
      for(int i=1;i<130;++i) p.processOne(L,R,0.3f,-0.3f,0.9f,0.9f,g,48000.0);
      CHECK(FloatBetween(L,0.2f,0.4f)); CHECK(FloatBetween(R,-0.4f,-0.2f)); }
    GROUP("12 · OutputProcessor 软削波生效（motionEnabled&&!bypass）");
    { OutputProcessor p; p.prepare(48000.0);
      SnapshotGates g{}; g.hasHrtf=true; g.wet=1.0f; g.outputGainDb=0.0f;
      g.motionEnabled=true; g.bypass=false;
      float L,R;
      p.processOne(L,R,0.0f,0.0f,2.0f,2.0f,g,48000.0);
      CHECK(L<1.01f);   // 2.0 被削到 ~1.0
      // 关闭 motionEnabled → 不削
      OutputProcessor p2; p2.prepare(48000.0);
      g.motionEnabled=false;
      p2.processOne(L,R,0.0f,0.0f,2.0f,2.0f,g,48000.0);
      CHECK(L>1.5f); }

    printf("\n════════════════════════════════════\n");
    printf("通过 %d · 失败 %d\n",g_pass,g_fail);
    return g_fail==0?0:1;
}
