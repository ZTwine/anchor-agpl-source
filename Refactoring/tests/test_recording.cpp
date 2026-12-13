// M3 · 录制 + 简化单测
//
// 基准来源：IDA sub_18034D790 / 34E420 / 406AA0 / 406150（子代理 record-research）
#include "motion/recording.h"

#include <cmath>
#include <cstdio>
#include <cstdint>
#include <cstring>

static int g_pass = 0, g_fail = 0;
static const char* g_group = "";
#define GROUP(name) do { g_group = name; std::printf("\n【%s】\n", name); } while (0)
#define CHECK(cond) do { if(cond)++g_pass; else {++g_fail; printf("  ❌ %s:%d %s\n",g_group,__LINE__,#cond);} } while(0)
#define CHECK_F(actual, expected, tol) do { \
    double _a=(double)(actual),_e=(double)(expected); \
    if(std::fabs(_a-_e)<=(tol))++g_pass; \
    else {++g_fail;printf("  ❌ %s:%d %s=%.9g 期望%.9g\n",g_group,__LINE__,#actual,_a,_e);} \
} while(0)

using namespace anchor::motion;

int main()
{
    std::printf("══ M3 录制+简化 对拍（基准：IDA 24B采样/0.38/0.05/DP）══");

    GROUP("1 · 常量位模式");
    { uint32_t u; float v;
      v=kSmoothCoef;    memcpy(&u,&v,4); CHECK(u==0x3EC28F5C);
      v=kMoveThreshold; memcpy(&u,&v,4); CHECK(u==0x3E19999A);
      v=kSimplifyTol;   memcpy(&u,&v,4); CHECK(u==0x3D4CCCCD);
      v=kKeyframeThresh;memcpy(&u,&v,4); CHECK(u==0x3CA3D70A); }

    GROUP("2 · 首个采样点无平滑（空缓冲）");
    { Recorder r; r.reset(); r.write(10,20,30, 0.0);
      CHECK(r.samples().size()==1);
      CHECK_F(r.samples()[0].x,10,1e-6);
      CHECK_F(r.samples()[0].time,0,1e-9); }

    GROUP("3 · ≥10ms 追加（且过 0.38 低通）");
    { Recorder r; r.reset();
      r.write(0,0,0, 0.0);              // 首点
      r.write(10,0,0, 0.02);            // 20ms → 追加，x = 0+(10-0)*0.38
      CHECK(r.samples().size()==2);
      CHECK_F(r.samples()[1].x, 3.8f, 1e-5);
      CHECK_F(r.samples()[1].time, 0.02, 1e-9); }

    GROUP("4 · <10ms 且位移≤0.15 → 空操作（文档说平滑，实际不追加）");
    { Recorder r; r.reset();
      r.write(0,0,0, 0.0);
      r.write(0.1f,0,0, 0.005);         // 5ms + 位移0.1<0.15 → 不追加
      CHECK(r.samples().size()==1); }

    GROUP("5 · <10ms 但位移>0.15 → 追加");
    { Recorder r; r.reset();
      r.write(0,0,0, 0.0);
      r.write(1.0f,0,0, 0.005);         // 5ms + 位移1>0.15 → 追加
      CHECK(r.samples().size()==2);
      CHECK_F(r.samples()[1].x, 0.38f, 1e-5); }  // (0+(1-0)*0.38)

    GROUP("6 · 120 秒上限停止");
    { Recorder r; r.reset();
      r.write(0,0,0, 0.0);
      CHECK(r.write(0,0,0, 120.0));     // 超时 → 停止
      CHECK(r.stopped()); }

    GROUP("7 · 4096 容量上限（快速模拟）");
    { Recorder r; r.reset();
      for (int i=0;i<4100;++i) r.write((float)i,0,0, i*0.02);
      CHECK(r.samples().size()<=4096);
      CHECK(r.stopped()); }

    GROUP("8 · 关键帧抽取（阈值 0.02，时间归零）");
    { std::vector<RecordSample> in;
      in.push_back({0,0,0, 1.0});
      in.push_back({0,0,0, 1.01});
      in.push_back({1,0,0, 1.02});
      in.push_back({2,0,0, 1.03});
      in.push_back({2,0,0, 1.04});
      auto out = extract_keyframes(in);
      CHECK(out.size()>=3);
      CHECK_F(out.front().time, 0.0, 1e-9); }  // 时间归零

    GROUP("9 · 简化：直线路径 → 只剩首尾 2 节点");
    { std::vector<RecordSample> s;
      for (int i=0;i<10;++i) s.push_back({(float)i, 0, 0, i*0.1});
      std::vector<PathNodeOut> out;
      float tol = simplify_path(s, 9.0f, 0, 0, out);
      CHECK(out.size()==2);           // 完美直线，中间点偏离 0
      CHECK_F(out[0].tNorm, 0.0, 1e-9);
      CHECK_F(out[1].tNorm, 1.0, 1e-9);
      CHECK_F(out[0].dx, 0-9, 1e-5);  // 相对末点
      CHECK_F(out[1].dx, 9-9, 1e-5);
      CHECK(tol < 0.05f); }

    GROUP("10 · 简化：尖峰路径 → 保留拐点");
    { std::vector<RecordSample> s;
      s.push_back({0,0,0, 0.0});
      s.push_back({1,0,0, 0.5});
      s.push_back({0,0,0, 1.0});
      std::vector<PathNodeOut> out;
      simplify_path(s, 0,0,0, out);
      CHECK(out.size()==3);           // 拐点必须保留
      CHECK_F(out[1].dx, 1.0, 1e-5); }

    GROUP("11 · 简化边界：n<2 / 时间不递增");
    { std::vector<RecordSample> s{{0,0,0,0}};
      std::vector<PathNodeOut> out;
      simplify_path(s,0,0,0,out);
      CHECK(out.empty()); }
    { std::vector<RecordSample> s{{0,0,0,1},{1,0,0,1}};  // 时间相同
      std::vector<PathNodeOut> out;
      simplify_path(s,1,0,0,out);
      CHECK(out.empty()); }

    GROUP("12 · 简化上限 64 节点");
    { std::vector<RecordSample> s;
      // 锯齿波，每点都偏离，强制尽量多保留
      for (int i=0;i<200;++i) s.push_back({(float)((i%2)?1:0), 0, 0, i*0.01});
      std::vector<PathNodeOut> out;
      simplify_path(s, 0,0,0, out);
      CHECK(out.size()<=64);
      CHECK(out.size()>=2); }

    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
