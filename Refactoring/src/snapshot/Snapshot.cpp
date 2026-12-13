#include "snapshot/Snapshot.h"
#include "dsp/coords.h"

#include <cmath>

namespace anchor::snapshot
{

// float 常量位模式（1065353216 = 1.0f，1050253722 = 0.3f）
static constexpr uint32_t kOne   = 1065353216;  // 1.0f
static constexpr uint32_t kPoint3 = 1050253722; // 0.3f

void init_snapshot(Snapshot& s)
{
    // sub_1801A6350 行 60-75 —— 逐条对照（汇编已核）
    s.set_u32(1252, 0);                    // 行 60
    s.set_b(1256, 0);                      // 行 61
    s.set_u32(1264, 0);                    // 行 62  extent → 0
    s.set_u32(1268, kPoint3);              // 行 63  environmentSize = 0.3f
    s.set_u64(1272, kOne);                 // ⭐ 行 64  8 字节写 → [318]=1.0f, [319]=1.0f
    s.set_u32(1280, 0);                    // 行 65
    s.set_u32(1284, kOne);                 // ⭐ 行 66  位置平滑系数 = 1.0f（冻结）
    s.set_u32(1288, kOne);                 // ⭐ 行 67  effectStrength = 1.0f
    s.set_u16(1296, 0);                    // 行 68  宿主时序
    s.set_b(1298, 0);                      // 行 69
    s.set_u64(1304, 0);                    // 行 70
    s.set_u64(1312, 0);                    // 行 71
    s.set_u32(1320, 4);                    // ⭐ 行 72  ← IDA 实测（文档未记录）
    s.set_u32(1324, 4);                    // ⭐ 行 73  ← IDA 实测（文档未记录）
    s.set_u16(1328, 0);                    // 行 74
    s.set_u64(1336, 0);                    // 行 75
    // ⭐ 行 76-88：文档 §7 遗漏的尾部（本轮 IDA 补出）
    s.set_u64(1344, 0);                    // 行 76
    s.set_u32(1352, 0);                    // 行 77
    s.set_u32(1356, 1056964608u);          // 行 78  0.5f  (recipeCharacter)
    s.set_u32(1360, 1051931443u);          // 行 79  0.35f (trailTime)
    s.set_b(1364, 1);                      // 行 80  onsetTrigger
    s.set_u32(1368, 1065353216u);          // 行 81  1.0f
    s.set_u32(1372, 1065353216u);          // 行 82  1.0f
    s.set_u32(1376, 1056964608u);          // 行 83  0.5f (colossusScale)
    s.set_u32(1380, 1053609165u);          // 行 84  ≈0.8f
    s.set_u32(1384, 1045220557u);          // 行 85
    s.set_u32(1388, 1024416809u);          // 行 86
    s.set_u32(1392, 1082130432u);          // 行 87  4.0f
    s.set_b(1396, 0);                      // 行 88
    // 其余字节全 0（构造函数里 bytes[] 已清零；若复用需手动 memset）
}

void get_source_pos(const HostParams& p, float& x, float& y, float& z)
{
    // sub_18034C1B0 → sub_1801A8C70（SPHERICAL_TO_CARTESIAN.md）
    // unit = {sin(az)cos(el), sin(el), -cos(az)cos(el)}
    const dsp::Vec3 unit = dsp::dir_from_spherical(p.azimuth, p.elevation);

    // ⚠️ scale = clamp(sourceDistance, 0.001, 50.0)
    //    （UI_INTERFACE.md：sourceDistance 实际有效范围 [0,50]，非 [0,86.61]）
    float scale = p.sourceDistance;
    if (std::isnan(scale)) scale = 0.001f;
    scale = fminf(fmaxf(scale, 0.001f), 50.0f);

    x = unit.x * scale;
    y = unit.y * scale;
    z = unit.z * scale;
}

void build(Snapshot& s, const HostParams& p, const HostTiming* timing)
{
    // ── 源位置（字节 52/56/60 = v153[13..15]）──
    float sx, sy, sz;
    get_source_pos(p, sx, sy, sz);
    s.set_f(52, sx);
    s.set_f(56, sy);
    s.set_f(60, sz);

    // ── 标志位（bool → 字节，>0.5 置 1）──
    s.set_b(36, p.bypass        > 0.5f ? 1 : 0);   // 行 205-206
    s.set_b(39, p.monoMonitor   > 0.5f ? 1 : 0);   // 行 368
    s.set_b(49, p.stereoAvailable > 0.5f ? 1 : 0); // 行 214（由 sourceMode 推导）
    s.set_b(50, p.autoGain      > 0.5f ? 1 : 0);   // ⭐ 行 215/387（D-024 默认 1）
    s.set_b(48, p.motionEnabled > 0.5f ? 1 : 0);   // 行 385 常量1 → 由参数驱动
    s.set_b(51, p.motionModel   > 0.5f ? 1 : 0);   // 行 386
    s.set_b(42, p.duckFlag1     > 0.5f ? 1 : 0);   // 行 626
    s.set_b(41, p.duckFlag3     > 0.5f ? 1 : 0);   // 行 632

    // ── hrtfProfile（字节 4 = v153[1]）──
    s.set_f(4, p.hrtfProfile);                     // 行 199

    // ── motion 相关（§1 映射表）──
    s.set_f(64, p.motion);                         // 行 732 motion type
    s.set_f(68, p.motionSync + 1.0f);              // 行 228 motionSync+1
    s.set_b(72, p.motionLoop > 0.5f ? 1 : 0);      // 行 226
    s.set_b(73, p.motionSync > 0.5f ? 1 : 0);      // 行 227
    s.set_b(74, p.reverse    > 0.5f ? 1 : 0);      // 行 232
    s.set_f(92, p.duration);                       // 行 225
    s.set_f(96, p.radius);                         // 行 229
    s.set_f(100, p.motionHeight);                  // 行 230
    s.set_f(104, p.heading);                       // 行 231
    s.set_f(108, p.closest);                       // 行 233

    // ── 位置参数（字节 112..132）──
    s.set_f(112, p.startX);
    s.set_f(116, p.startY);
    s.set_f(120, p.startZ);
    s.set_f(124, p.endX);
    s.set_f(128, p.endY);
    s.set_f(132, p.endZ);

    // ── orbit / model / playback ──
    s.set_f(140, p.orbitStart);                    // 行 338
    s.set_f(144, p.orbitTilt);                     // 行 339
    s.set_b(148, p.motionModel > 0.5f ? 1 : 0);    // 行 391
    s.set_f(152, p.motionPlayback);                // 行 404
    s.set_f(156, p.motionEasing);                  // 行 405

    // ── 轨道锚点（字节 160/164/168）── 原版来自内部状态，用 center 近似填充
    s.set_f(160, p.centerX);
    s.set_f(164, p.centerY);
    s.set_f(168, p.centerZ);

    // ── center（字节 172/176/180）──
    s.set_f(172, p.centerX);
    s.set_f(176, p.centerY);
    s.set_f(180, p.centerZ);

    // ── 扩展参数（字节 184..200）──
    s.set_f(184, p.radiusEnd);
    s.set_f(188, p.heightEnd);
    s.set_f(192, p.turns);
    s.set_f(196, p.sweepEnd);
    s.set_f(200, p.figureWidth);

    // ── 其它 ──
    // ⭐ 行 330：LOBYTE(Src[157]) = pathSmooth > 0.5 —— 只写 1 字节！
    s.set_b(1256, p.pathSmooth > 0.5f ? 1 : 0);
    // 行 217：HIDWORD(Src[158]) = environmentSize（4 字节 DWORD，位模式 = 0.3f）
    s.set_f(1268, p.environmentSize);

    // ⭐ 行 389/390：extent 和立体声宽度恒 0（覆盖 init 的 1.0）
    s.set_u32(1264, 0);
    s.set_u32(1276, 0);

    // ⭐ 1272 保持 1.0（init 的 8 字节写，sub_1801ABC20 从不覆盖）
    // ⭐ 1284 保持 1.0（位置平滑冻结）
    // ⭐ 1288 保持 1.0（effectStrength，干湿混合死代码）

    // ── 宿主时序（字节 1296/1297/1298/1328/1329/1336）──
    if (timing)
    {
        s.set_b(1296, timing->playing ? 1 : 0);    // 位置有效
        s.set_b(1297, timing->playing ? 1 : 0);    // 时值有效
        s.set_b(1298, 0);                          // 录音中
        // ⭐ 行 562：Src[167] = v124.m256i_i64[2] —— 8 字节 double 写
        //    （TELEMETRY_AND_LAYOUT.md：字节 1336 双语义 = BPM / 样本秒数）
        s.set_u64(1336, 0);                        // 先清零，下面写 double
        {
            const double tempoDouble = timing->bpm;  // 以 BPM 语义写入
            std::memcpy(s.bytes + 1336, &tempoDouble, 8);
        }
        // ⭐ 行 563：BYTE1(Src[166]) = (double 指数 != 0x7FF) —— 非 NaN 检测
        const uint64_t tempoBits = timing->bpm != timing->bpm ? 0x7FF0000000000000ULL : 0;
        s.set_b(1329, ((tempoBits >> 52) & 0x7FF) != 0x7FF ? 1 : 0);
        s.set_b(1328, 1);                          // 行 614 常量 1
    }
}

} // namespace anchor::snapshot
