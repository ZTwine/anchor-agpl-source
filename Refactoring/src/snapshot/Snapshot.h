// M2 · 参数快照（350 float / 1400 字节）
//
// 依据：
//   docs/pseudocode/SNAPSHOT_BYTE_MAP.md（完整字节映射表）
//   sub_1801ABC20（host_process，780 行伪代码，宿主参数 → Src 缓冲）
//   sub_1801A6350（initSnapshot，91 行，初值基线）
//   sub_18034C1B0（getSourcePos，球坐标→直角 clamp3）
//
// 原版数据流：
//   initSnapshot(a1+52872) 写 1400 字节初值
//   sub_1801ABC20 把 45 参数 + 内部状态写进本地 Src[176]（1408B）
//   memcpy(a1+52872, Src, 0x578)  ← 1400 字节提交
//   下游 sub_180409310 / sub_180403C10 读这个快照
//
// 本模块：1400 字节 POD + 类型化访问器。
//   init_snapshot()  复刻 sub_1801A6350 的初值（含 ⭐ 1272/1276 的 8 字节写）
//   build()          按 SNAPSHOT_BYTE_MAP 填宿主可见字段；其余保留初值
#pragma once

#include <cstddef>
#include <cstdint>
#include <cstring>

namespace anchor::snapshot
{

// ⭐ 快照大小：0x578 = 1400 字节 = 350 float（汇编 memcpy 实测，M2 验证项）
constexpr size_t kSnapshotBytes  = 1400;
constexpr size_t kSnapshotFloats = 350;

// 1400 字节布局。用 bytes 保证逐字节可比对，用访问器读写类型化字段。
struct Snapshot
{
    alignas(8) uint8_t bytes[kSnapshotBytes]{};

    // ── 类型化访问 ──
    float  f(size_t byteOffset) const { float v; std::memcpy(&v, bytes + byteOffset, 4); return v; }
    void   set_f(size_t byteOffset, float v) { std::memcpy(bytes + byteOffset, &v, 4); }
    uint8_t b(size_t byteOffset) const { return bytes[byteOffset]; }
    void   set_b(size_t byteOffset, uint8_t v) { bytes[byteOffset] = v; }
    uint16_t u16(size_t byteOffset) const { uint16_t v; std::memcpy(&v, bytes + byteOffset, 2); return v; }
    void   set_u16(size_t byteOffset, uint16_t v) { std::memcpy(bytes + byteOffset, &v, 2); }
    uint32_t u32(size_t byteOffset) const { uint32_t v; std::memcpy(&v, bytes + byteOffset, 4); return v; }
    void   set_u32(size_t byteOffset, uint32_t v) { std::memcpy(bytes + byteOffset, &v, 4); }
    uint64_t u64(size_t byteOffset) const { uint64_t v; std::memcpy(&v, bytes + byteOffset, 8); return v; }
    void   set_u64(size_t byteOffset, uint64_t v) { std::memcpy(bytes + byteOffset, &v, 8); }
};

// 宿主参数输入（对应 45 个宿主参数中快照用到的那些）
// 值与 JUCE 参数对象里的 float 一致（bool 用 0/1，choice 用索引 float）
struct HostParams
{
    float hrtfProfile = 0;        // 索引 → 字节 4
    float wet = 1;               // effectStrength 源 → 字节 1288（但被覆写为 1.0）
    float bypass = 0;            // → 字节 36（>0.5 置 1）
    float output = 0;            // 输出增益 dB → 内部

    float azimuth = 0;           // 度
    float elevation = 0;         // 度
    float sourceDistance = 1;    // m（实际范围 [0,50]）

    float motion = 0;            // choice 索引 → 字节 8（+ 内部转换）
    float duration = 8;
    float motionLoop = 0;
    float radius = 3;
    float motionHeight = 0;
    float heading = 0;
    float reverse = 0;
    float closest = 1;

    float startX = 0, startY = 0.3f, startZ = -20;
    float endX = 0,   endY = 0.3f,   endZ = 20;

    float sourceMode = 0;        // choice（0=Source / 1=Stereo Preserve）→ 字节 49
    float pathMode = 0;
    float pathSmooth = 0;
    float orbitCenter = 0;
    float orbitStart = 0;
    float orbitTilt = 0;
    float monoMonitor = 0;       // → 字节 39
    float controlSource = 0;
    float motionPaused = 0;
    float autoGain = 1;          // ⭐ 默认 1（D-024）→ 字节 50
    float motionEnabled = 1;     // → 字节 48
    float motionModel = 1;
    float motionShape = 0;
    float motionPlayback = 1;
    float motionEasing = 0;

    float centerX = 0, centerY = 0, centerZ = 0;
    float radiusEnd = 1, heightEnd = 5, turns = 1, sweepEnd = 60, figureWidth = 2;
    float motionSync = 0;
    float environmentSize = 0.3f;

    // 内部/运行时（非宿主参数，但快照需要）
    float stereoAvailable = 0;   // 字节 49 的原始立体声标志（由 sourceMode 推导）
    float duckFlag1 = 0;         // 字节 42
    float duckFlag2 = 0;         // 字节 40
    float duckFlag3 = 0;         // 字节 41
};

// 宿主时序（sub_1801ABC20 的 a2）
struct HostTiming
{
    int   numSamples = 0;        // *(int*)a2
    int   sampleCount = 0;       // *(int*)(a2+4)
    float* inL = nullptr;        // **(a2+16)
    float* inR = nullptr;        // *((a2+16)+8)
    bool  playing = false;
    double bpm     = 120.0;      // 用于 tempo（字节 1328/1329 附近）
    double ppqPos  = 0.0;
};

// 复刻 sub_1801A6350 的初值基线（必须先于 build 调用）
void init_snapshot(Snapshot& s);

// 按 SNAPSHOT_BYTE_MAP 填宿主可见字段。内部状态字段保留 init 的值。
// sourcePos: 由 getSourcePos(azimuth,elevation,distance) 算出的直角坐标 {x,y,z}
// timing:    宿主时序（提供则写字节 1296..1336 的时序字段）
void build(Snapshot& s, const HostParams& p, const HostTiming* timing = nullptr);

// 便捷：球坐标 → 源位置（sub_18034C1B0 的协议：clamp 距离 [0,50]，
//   输出直角坐标 x/y/z 供字节 52/56/60 使用）
void get_source_pos(const HostParams& p, float& x, float& y, float& z);

} // namespace anchor::snapshot
