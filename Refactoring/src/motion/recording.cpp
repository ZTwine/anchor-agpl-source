#include "motion/recording.h"

#include <algorithm>
#include <cmath>

namespace anchor::motion
{

void Recorder::reset()
{
    samples_.clear();
    t0_ = 0.0;
    started_ = false;
    stopped_ = false;
}

bool Recorder::write(float x, float y, float z, double clock)
{
    if (stopped_) return true;

    if (!started_) { t0_ = clock; started_ = true; }
    const double t = std::fmax(clock - t0_, 0.0);

    // 停止条件
    if (t >= kMaxRecordSeconds || (int) samples_.size() >= kMaxRecordSamples)
    {
        stopped_ = true;
        return true;
    }

    // 采样决策（IDA LABEL_14 公共追加块）
    bool append = false;
    if (samples_.empty())
        append = true;                                    // 缓冲空 → 追加（无平滑）
    else
    {
        const double lastT = samples_.back().time;
        if (t - lastT >= kTimeThreshold)
            append = true;                                // ≥10ms → 追加
        else if (t > lastT + kStrictAdvance)
        {
            const float dx = x - samples_.back().x;
            const float dy = y - samples_.back().y;
            const float dz = z - samples_.back().z;
            const float d = std::sqrt(dx*dx + dy*dy + dz*dz);
            if (d > kMoveThreshold)
                append = true;                            // 位移>0.15 → 追加
            // 否则：空操作（文档写"平滑末点"是错的）
        }
    }

    if (append)
    {
        float nx = x, ny = y, nz = z;
        if (!samples_.empty())
        {
            // ⭐ 所有追加点都过 0.38 低通（含时间驱动路径）
            const auto& last = samples_.back();
            nx = last.x + (x - last.x) * kSmoothCoef;
            ny = last.y + (y - last.y) * kSmoothCoef;
            nz = last.z + (z - last.z) * kSmoothCoef;
        }
        samples_.push_back({ nx, ny, nz, t });
    }
    return false;
}

std::vector<RecordSample> extract_keyframes(const std::vector<RecordSample>& in)
{
    const int n = (int) in.size();
    if (n < 3) return in;

    // 逐点扫描（步长 1），阈值 0.02f，相对 point[0]
    int firstMove = -1, lastMove = -1;
    for (int i = 0; i < n; ++i)
    {
        const float dx = in[i].x - in[0].x;
        const float dy = in[i].y - in[0].y;
        const float dz = in[i].z - in[0].z;
        if (std::sqrt(dx*dx + dy*dy + dz*dz) > kKeyframeThresh)
        {
            if (firstMove < 0) firstMove = i;
            lastMove = i;
        }
    }
    if (firstMove < 0 || lastMove <= firstMove) return in;

    int s = (firstMove == 0) ? 0 : firstMove - 1;
    int e = std::min(lastMove + 1, n - 1);
    std::vector<RecordSample> out(in.begin() + s, in.begin() + e + 1);

    // 时间归零
    const double t0 = out.front().time;
    for (auto& p : out) p.time -= t0;
    return out;
}

// 时间参数化垂距（sub_180406150）
static float max_deviation(const std::vector<RecordSample>& n,
                           int a, int b, int& bestIdx)
{
    const double t0 = n[a].time, t1 = n[b].time;
    const double dt = std::fmax(t1 - t0, 1e-6);
    float maxD = 0.0f;
    bestIdx = 0;
    for (int i = a + 1; i < b; ++i)
    {
        const double u = (n[i].time - t0) / dt;
        const float px = (float)(n[a].x + (n[b].x - n[a].x) * u);
        const float py = (float)(n[a].y + (n[b].y - n[a].y) * u);
        const float pz = (float)(n[a].z + (n[b].z - n[a].z) * u);
        const float dx = n[i].x - px, dy = n[i].y - py, dz = n[i].z - pz;
        const float d = std::sqrt(dx*dx + dy*dy + dz*dz);
        if (d > maxD) { maxD = d; bestIdx = i; }
    }
    return maxD;
}

float simplify_path(const std::vector<RecordSample>& samples,
                    float lastX, float lastY, float lastZ,
                    std::vector<PathNodeOut>& out, float threshold)
{
    out.clear();
    const int n = (int) samples.size();
    if (n < 2 || samples.front().time >= samples.back().time)
        return 0.0f;

    std::vector<int> list = { 0, n - 1 };
    float usedTol = 0.0f;

    while (true)
    {
        float maxD = 0.0f;
        int bestIdx = 0, bestPos = 0;
        for (int k = 1; k < (int) list.size(); ++k)
        {
            int idx = 0;
            const float d = max_deviation(samples, list[k-1], list[k], idx);
            if (d > maxD) { maxD = d; bestIdx = idx; bestPos = k; }
        }
        usedTol = maxD;
        if (threshold >= maxD || (int) list.size() >= 64 || bestPos == 0)
            break;
        list.insert(list.begin() + bestPos, bestIdx);
    }

    const double T0 = samples.front().time;
    const double span = samples.back().time - T0;
    out.reserve(list.size());
    for (size_t i = 0; i < list.size(); ++i)
    {
        const auto& p = samples[list[i]];
        float u = (float) ((p.time - T0) / span);
        out.push_back({ p.x - lastX, p.y - lastY, p.z - lastZ, u });
    }
    out.front().tNorm = 0.0f;
    out.back().tNorm = 1.0f;
    return usedTol;
}

} // namespace anchor::motion
