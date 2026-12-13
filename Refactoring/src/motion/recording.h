// M3 · 轨迹录制 + 时间参数化 Douglas-Peucker 简化
//
// 依据：IDA sub_18034D790 / sub_18034E420 / sub_180406AA0 / sub_180406150
//       （子代理 record-research 汇编核对，推翻文档 5 处错误）
//
// ⚠️ 关键修正：
//   1. 0.38 平滑在【追加】路径（所有写入点都过 0.38 低通），不在"不追加"路径
//   2. 简化阈值 = 0.05f（硬编码），非文档说的任意值
//   3. 输出节点是相对【末点】的偏移 {dx,dy,dz,tNorm}，非绝对坐标
//   4. duration 下限 = 0.125s
//   5. 关键帧抽取是逐点扫描（步长1），阈值 0.02f
#pragma once

#include <cstddef>
#include <vector>

namespace anchor::motion
{

// RecordSample：24 字节（float xyz + padding + double time）
struct RecordSample
{
    float x, y, z;
    double time;
};

constexpr int   kMaxRecordSamples = 4096;   // 0x1000
constexpr double kMaxRecordSeconds = 120.0;
constexpr float  kSmoothCoef = 0.3799999952316284f;  // 0x3EC28F5C
constexpr float  kMoveThreshold = 0.15000000596046448f; // 0x3E19999A
constexpr double kTimeThreshold = 0.01;      // 10ms
constexpr double kStrictAdvance = 1e-5;
constexpr float  kSimplifyTol = 0.05000000074505806f; // 0x3D4CCCCD
constexpr float  kKeyframeThresh = 0.019999999552965164f; // 0x3CA3D70A

// 路径节点（简化输出）：相对末点偏移 + 归一化时间，16 字节
struct PathNodeOut
{
    float dx, dy, dz, tNorm;
};

// 录制器（sub_18034D790 的采样策略）
class Recorder
{
public:
    void reset();
    // 写入位置 + 采样决策。clock 秒。返回是否因满/超时停止。
    bool write(float x, float y, float z, double clock);
    const std::vector<RecordSample>& samples() const { return samples_; }
    double startClock() const { return t0_; }
    bool stopped() const { return stopped_; }

private:
    std::vector<RecordSample> samples_;
    double t0_ = 0.0;
    bool started_ = false;
    bool stopped_ = false;
};

// 关键帧抽取（sub_18034E420 的预处理）：截取 [firstMove-1, lastMove+1] 并时间归零
// 返回处理后的样本数组
std::vector<RecordSample> extract_keyframes(const std::vector<RecordSample>& in);

// 时间参数化 Douglas-Peucker 简化（sub_180406AA0）
// 输出 ≤64 个节点（相对末点偏移 + tNorm∈[0,1]）
// lastPos = 录制最后位置（简化坐标相对它）
// 返回实际使用的容差（最后一次 maxD）
float simplify_path(const std::vector<RecordSample>& samples,
                    float lastX, float lastY, float lastZ,
                    std::vector<PathNodeOut>& out,
                    float threshold = kSimplifyTol);

} // namespace anchor::motion
