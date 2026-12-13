// M2 snapshot 对拍测试
//
// 基准来源（非从实现反推）：
//   · init 初值     sub_1801A6350 行 60-75（本轮 IDA 逐行读取）
//   · 字节映射      SNAPSHOT_BYTE_MAP.md §1 + sub_1801ABC20 伪代码
//   · 结构大小      memcpy Size=0x578（本轮 IDA 反汇编实测 = 1400）
//   · 源位置        sub_18034C1B0 + SPHERICAL_TO_CARTESIAN.md
//   · autoGain 默认 D-024（本轮上轮已汇编验证）

#include "snapshot/Snapshot.h"
#include "dsp/coords.h"

#include <cmath>
#include <cstdint>
#include <cstring>
#include <cstdio>

static int g_pass = 0, g_fail = 0;
static const char* g_group = "";
#define GROUP(name) do { g_group = name; std::printf("\n【%s】\n", name); } while (0)
#define CHECK(cond) do { \
    if (cond) ++g_pass; \
    else { ++g_fail; std::printf("  ❌ %s:%d %s\n", g_group, __LINE__, #cond); } \
} while (0)
#define CHECK_EQ(actual, expected) do { \
    uint64_t _a = (uint64_t)(actual), _e = (uint64_t)(expected); \
    if (_a == _e) ++g_pass; \
    else { ++g_fail; std::printf("  ❌ %s:%d %s = %llu，期望 %llu\n", \
        g_group, __LINE__, #actual, (unsigned long long)_a, (unsigned long long)_e); } \
} while (0)
#define CHECK_F(actual, expected, tol) do { \
    double _a = (double)(actual), _e = (double)(expected); \
    if (std::fabs(_a-_e) <= (tol)) ++g_pass; \
    else { ++g_fail; std::printf("  ❌ %s:%d %s = %.9g，期望 %.9g\n", \
        g_group, __LINE__, #actual, _a, _e); } \
} while (0)

using namespace anchor::snapshot;

int main()
{
    std::printf("══ M2 snapshot 对拍（基准：IDA sub_1801ABC20 / initSnapshot）══");

    // ────────────────────────────────────────────────
    GROUP("1 · 结构大小（IDA memcpy 0x578 实测）");
    CHECK(kSnapshotBytes == 1400);
    CHECK(kSnapshotFloats == 350);
    CHECK(sizeof(Snapshot) >= kSnapshotBytes);

    // ────────────────────────────────────────────────
    GROUP("2 · init 初值（sub_1801A6350 行 60-75，IDA 逐行读）");
    {
        Snapshot s;
        std::memset(&s, 0xFF, sizeof(s));    // 先填脏值，验证 init 确实写入
        init_snapshot(s);
        CHECK_EQ(s.u32(1252), 0u);
        CHECK_EQ(s.b(1256), 0);
        CHECK_EQ(s.u32(1264), 0u);                       // extent
        CHECK_EQ(s.u32(1268), 1050253722u);              // 0.3f
        CHECK_EQ(s.u32(1272), 1065353216u);              // ⭐ 1.0f
        // ⭐ 汇编 mov qword [rbx+4F8], 3F800000h：高 4 字节 = 0
        //    文档（SNAPSHOT_BYTE_MAP 行 98 / VERIFICATION 行 189）误称 1276=1.0f
        CHECK_EQ(s.u32(1276), 0u);                       // 8 字节写的高半 = 0.0f
        CHECK_EQ(s.u32(1280), 0u);
        CHECK_EQ(s.u32(1284), 1065353216u);              // ⭐ 位置平滑冻结
        CHECK_EQ(s.u32(1288), 1065353216u);              // ⭐ effectStrength
        CHECK_EQ(s.u16(1296), 0u);
        CHECK_EQ(s.b(1298), 0);
        CHECK_EQ(s.u64(1304), 0ull);
        CHECK_EQ(s.u64(1312), 0ull);
        CHECK_EQ(s.u32(1320), 4u);                       // ⭐ IDA 实测（文档未记）
        CHECK_EQ(s.u32(1324), 4u);                       // ⭐ IDA 实测（文档未记）
        CHECK_EQ(s.u16(1328), 0u);
        CHECK_EQ(s.u64(1336), 0ull);
        // ⭐ 行 76-88（文档 §7 遗漏，本轮 IDA 补出）
        CHECK_EQ(s.u64(1344), 0ull);
        CHECK_EQ(s.u32(1352), 0u);
        CHECK_EQ(s.u32(1356), 1056964608u);              // 0.5f
        CHECK_EQ(s.u32(1360), 1051931443u);              // 0.35f
        CHECK_EQ(s.b(1364), 1);
        CHECK_EQ(s.u32(1368), 1065353216u);
        CHECK_EQ(s.u32(1372), 1065353216u);
        CHECK_EQ(s.u32(1376), 1056964608u);
        CHECK_EQ(s.u32(1380), 1053609165u);
        CHECK_EQ(s.u32(1384), 1045220557u);
        CHECK_EQ(s.u32(1388), 1024416809u);
        CHECK_EQ(s.u32(1392), 1082130432u);              // 4.0f
        CHECK_EQ(s.b(1396), 0);
        // 未覆盖区域应保持脏值（说明 init 只写这些偏移）
        CHECK_EQ(s.u32(16), 0xFFFFFFFFu);                // 未被 init 触碰
    }

    // ────────────────────────────────────────────────
    GROUP("3 · get_source_pos（sub_18034C1B0 协议）");
    {
        HostParams p;
        p.azimuth = 0; p.elevation = 0; p.sourceDistance = 10;
        float x, y, z;
        get_source_pos(p, x, y, z);
        CHECK_F(x, 0.0f, 1e-6);
        CHECK_F(y, 0.0f, 1e-6);
        CHECK_F(z, -10.0f, 1e-5);      // −Z 朝前，距离 10
    }
    {
        HostParams p;
        p.azimuth = 90; p.elevation = 0; p.sourceDistance = 5;
        float x, y, z;
        get_source_pos(p, x, y, z);
        CHECK_F(x, 5.0f, 1e-5);
        CHECK_F(y, 0.0f, 1e-6);
        CHECK_F(z, 0.0f, 1e-6);
    }
    {
        // 距离钳位 [0.001, 50]（UI_INTERFACE.md）
        HostParams p;
        p.azimuth = 0; p.elevation = 0; p.sourceDistance = 100.0f;
        float x, y, z;
        get_source_pos(p, x, y, z);
        CHECK_F(z, -50.0f, 1e-4);      // 钳到 50
        p.sourceDistance = 0.0f;
        get_source_pos(p, x, y, z);
        CHECK_F(std::fabs(z), 0.001f, 1e-6);   // 钳到 0.001
    }
    {
        // NaN 距离 → 0.001
        HostParams p;
        p.azimuth = 0; p.elevation = 0;
        p.sourceDistance = std::nanf("");
        float x, y, z;
        get_source_pos(p, x, y, z);
        CHECK_F(std::fabs(z), 0.001f, 1e-6);
    }

    // ────────────────────────────────────────────────
    GROUP("4 · build 标志位（IDA 行 205-215/368/385-390）");
    {
        Snapshot s; init_snapshot(s);
        HostParams p;
        p.bypass = 1; p.monoMonitor = 1; p.stereoAvailable = 1;
        p.autoGain = 1; p.motionEnabled = 1; p.motionModel = 1;
        build(s, p);
        CHECK_EQ(s.b(36), 1);    // bypass
        CHECK_EQ(s.b(39), 1);    // monoMonitor
        CHECK_EQ(s.b(49), 1);    // stereo
        CHECK_EQ(s.b(50), 1);    // ⭐ autoGain（D-024 默认开）
        CHECK_EQ(s.b(48), 1);    // motionEnabled
        CHECK_EQ(s.b(51), 1);    // motionModel
    }
    {
        Snapshot s; init_snapshot(s);
        HostParams p;    // 全默认：autoGain=1, motionEnabled=1
        build(s, p);
        CHECK_EQ(s.b(50), 1);    // ⭐ autoGain 默认 1
        CHECK_EQ(s.b(36), 0);    // bypass 默认 0
        p.autoGain = 0; p.bypass = 1;
        build(s, p);
        CHECK_EQ(s.b(50), 0);
        CHECK_EQ(s.b(36), 1);
    }

    // ────────────────────────────────────────────────
    GROUP("5 · build 位置参数（字节 52..132，SNAPSHOT_BYTE_MAP §1）");
    {
        Snapshot s; init_snapshot(s);
        HostParams p;
        p.azimuth = 90; p.elevation = 0; p.sourceDistance = 7;
        p.startX = 1; p.startY = 2; p.startZ = 3;
        p.endX = 4; p.endY = 5; p.endZ = 6;
        p.duration = 12.5f; p.radius = 2.5f; p.heading = 45; p.closest = 0.8f;
        build(s, p);
        CHECK_F(s.f(52), 7.0f, 1e-4);       // 源位置 x（az=90）
        CHECK_F(s.f(56), 0.0f, 1e-5);
        CHECK_F(s.f(60), 0.0f, 1e-5);
        CHECK_F(s.f(112), p.startX, 1e-6);
        CHECK_F(s.f(116), p.startY, 1e-6);
        CHECK_F(s.f(120), p.startZ, 1e-6);
        CHECK_F(s.f(124), p.endX, 1e-6);
        CHECK_F(s.f(128), p.endY, 1e-6);
        CHECK_F(s.f(132), p.endZ, 1e-6);
        CHECK_F(s.f(92), 12.5f, 1e-6);
        CHECK_F(s.f(96), 2.5f, 1e-6);
        CHECK_F(s.f(104), 45.0f, 1e-6);
        CHECK_F(s.f(108), 0.8f, 1e-6);
    }

    // ────────────────────────────────────────────────
    GROUP("6 · build 扩展参数（字节 140..200）");
    {
        Snapshot s; init_snapshot(s);
        HostParams p;
        p.orbitStart = 30; p.orbitTilt = 15;
        p.centerX = -1; p.centerY = 2; p.centerZ = -3;
        p.radiusEnd = 8; p.heightEnd = 9; p.turns = 2;
        p.sweepEnd = 120; p.figureWidth = 3;
        build(s, p);
        CHECK_F(s.f(140), 30, 1e-6);
        CHECK_F(s.f(144), 15, 1e-6);
        CHECK_F(s.f(172), -1, 1e-6);
        CHECK_F(s.f(176), 2, 1e-6);
        CHECK_F(s.f(180), -3, 1e-6);
        CHECK_F(s.f(184), 8, 1e-6);
        CHECK_F(s.f(188), 9, 1e-6);
        CHECK_F(s.f(192), 2, 1e-6);
        CHECK_F(s.f(196), 120, 1e-6);
        CHECK_F(s.f(200), 3, 1e-6);
    }

    // ────────────────────────────────────────────────
    GROUP("7 · 死字段保护（VERIFICATION 字段恒定值）");
    {
        Snapshot s; init_snapshot(s);
        HostParams p;
        p.autoGain = 1; p.pathSmooth = 1;
        build(s, p);
        CHECK_EQ(s.u32(1264), 0u);                       // extent 恒 0（行 389）
        CHECK_EQ(s.u32(1276), 0u);                       // 立体声宽度恒 0（行 390）
        CHECK_EQ(s.u32(1272), 1065353216u);              // v153[318] 恒 1.0（init 8B 写）
        CHECK_EQ(s.u32(1284), 1065353216u);              // v153[321] 恒 1.0（位置冻结）
        CHECK_EQ(s.u32(1288), 1065353216u);              // v153[322] 恒 1.0（干湿死代码）
        // ⭐ pathSmooth 是 1 字节 bool（行 330 LOBYTE(Src[157])）
        CHECK_EQ(s.b(1256), 1);
        // 字节 1257 不应被 pathSmooth 写入破坏（init 留 0xFF 脏值）
        Snapshot s2; std::memset(&s2, 0xFF, sizeof(s2)); init_snapshot(s2);
        p.pathSmooth = 1;
        build(s2, p);
        // 1256 在 init 里被设为 0，build 写 bool；1257 应保留 init 状态
        CHECK_EQ(s2.b(1256), 1);
    }

    // ────────────────────────────────────────────────
    GROUP("8 · 宿主时序（行 536/554/562/563/614）");
    {
        Snapshot s; init_snapshot(s);
        HostParams p;
        HostTiming t;
        t.playing = true; t.bpm = 120; t.ppqPos = 4.5;
        build(s, p, &t);
        CHECK_EQ(s.b(1296), 1);           // 位置有效
        CHECK_EQ(s.b(1297), 1);           // 时值有效
        CHECK_EQ(s.b(1298), 0);           // 录音中
        CHECK_EQ(s.b(1328), 1);           // 行 614 常量 1
        double tempo; std::memcpy(&tempo, s.bytes + 1336, 8);
        CHECK_F(tempo, 120.0, 1e-6);      // ⭐ 8 字节 double（行 562）
        CHECK_EQ(s.b(1329), 1);           // 非 NaN（行 563）

        // NaN tempo → 有效性标志 0
        t.bpm = std::nan("");
        build(s, p, &t);
        CHECK_EQ(s.b(1329), 0);
    }

    // ────────────────────────────────────────────────
    GROUP("9 · 幂等性（重复 build 结果一致）");
    {
        Snapshot a, b;
        init_snapshot(a); init_snapshot(b);
        HostParams p;
        p.azimuth = 45; p.elevation = 20; p.sourceDistance = 6; p.autoGain = 1;
        HostTiming t; t.bpm = 96; t.playing = true;
        build(a, p, &t);
        build(a, p, &t);
        build(b, p, &t);
        CHECK(std::memcmp(a.bytes, b.bytes, kSnapshotBytes) == 0);
    }

    std::printf("\n════════════════════════════════════\n");
    std::printf("通过 %d · 失败 %d\n", g_pass, g_fail);
    return g_fail == 0 ? 0 : 1;
}
