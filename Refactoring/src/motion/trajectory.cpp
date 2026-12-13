#include "motion/trajectory.h"
#include "motion/easing.h"

#include <cmath>

namespace anchor::motion
{

static constexpr double k2Pi  = 6.283185307179586;              // 0x180439B98
static constexpr double kPi   = 3.141592653589793;              // 0x180439B90
static constexpr double kTan14 = 1.4;                           // 0x180788A60
static constexpr float  kDeg2Rad = 0.01745329238474369f;        // 0x3C8EFA35

void eval_trajectory(float out[3], const TrajState& s, double phase)
{
    double e = easing(phase, s.easingType);   // 主相位
    double v = e;                             // s = v12（case1/3 用）
    double x = 0.0, y = 0.0, z = 0.0;

    // Legacy+Loop 的往返余弦重塑（仅 type 1/3）
    const bool pingpong = (s.motionPlayback == 0 && s.motionLoop &&
                           (s.type == 1 || s.type == 3));
    if (pingpong)
        v = 0.5 - std::cos(e * k2Pi) * 0.5;

    const int rev = s.reverse ? 1 : 0;

    switch (s.type)
    {
    case 1: { // Linear —— 用 v
        double u = s.reverse ? (1.0 - v) : v;
        x = s.startX + (s.endX - s.startX) * u;
        y = s.startY + (s.endY - s.startY) * u;
        z = s.startZ + (s.endZ - s.startZ) * u;
        break;
    }
    case 2: { // Orbit
        double sign = s.reverse ? -1.0 : 1.0;
        double th = (sign * e + s.initPhaseOff) * k2Pi
                    + (double) s.orbitStart * kPi / 180.0;
        x = std::sin(th) * s.radius;
        y = s.height;
        z = -std::cos(th) * s.radius;
        break;
    }
    case 3: { // Flyby —— g 全 double
        double g = std::tanh((v + v - 1.0) * kTan14) * 0.5;
        g = g / std::tanh(kTan14) + 0.5;
        if (s.reverse) g = 1.0 - g;
        float xb = s.startX + (s.endX - s.startX) * (float) g;
        float yb = s.startY + (s.endY - s.startY) * (float) g;
        float zb = s.startZ + (s.endZ - s.startZ) * (float) g;
        float dx = s.endX - s.startX;
        float dz = s.endZ - s.startZ;
        float L = std::hypotf(dx, dz);
        if (L > 1e-5f) {
            x = xb + dz * s.closest / L;
            z = zb - dx * s.closest / L;
        } else {
            x = xb + s.closest;
            z = zb;
        }
        y = yb;
        break;
    }
    case 4: { // Oscillation —— 用 e
        double u = 0.5 - std::cos(e * k2Pi) * 0.5;
        if (s.reverse) u = 1.0 - u;
        x = s.startX + (s.endX - s.startX) * u;
        y = s.startY + (s.endY - s.startY) * u;
        z = s.startZ + (s.endZ - s.startZ) * u;
        break;
    }
    case 5: // CustomPath —— 由上层用 eval_custom_path 单独处理
        x = y = z = 0.0;
        break;
    case 6: // Spiral
    case 7: { // Helix
        double sign = s.reverse ? -1.0 : 1.0;
        // 原版：×360 ×π ÷180（bit-exact 路径）
        double angle = ((s.turns * e * sign + s.initPhaseOff) * 360.0 + s.orbitStart)
                       * kPi / 180.0;
        if (s.type == 6) {
            double R = s.radius + (s.radiusEnd - s.radius) * e;
            x = std::sin(angle) * R;
            y = s.height;
            z = -std::cos(angle) * R;
        } else {
            double H = s.height + (s.heightEnd - s.height) * e;
            x = std::sin(angle) * s.radius;
            y = H;
            z = -std::cos(angle) * s.radius;
        }
        break;
    }
    case 8: { // Sweep
        double u = s.reverse ? (1.0 - e) : e;
        double angle = ((double)(s.sweepEnd - s.orbitStart) * u + s.orbitStart) * kPi / 180.0;
        x = std::sin(angle) * s.radius;
        y = s.height;
        z = -std::cos(angle) * s.radius;
        break;
    }
    case 9: { // FigureEight（Gerono 双纽线 + orbitStart 旋转）
        double sign = s.reverse ? -1.0 : 1.0;
        double omega = (sign * e + s.initPhaseOff) * k2Pi;
        double p = std::sin(2.0 * omega) * (s.figureWidth * 0.5);
        double q = std::cos(omega) * (-s.radius);
        float hd = s.orbitStart * kDeg2Rad;
        float sh = sinf(hd), ch = cosf(hd);
        x = p * ch - q * sh;
        y = s.height;
        z = q * ch + p * sh;
        break;
    }
    default: // Static(0) 及其他 —— 恒 (0,0,0)
        break;
    }

    out[0] = (float) x;
    out[1] = (float) y;
    out[2] = (float) z;
}

void apply_tail_transform(float out[3], const float local[3], const TrajState& s)
{
    const float tilt = s.orbitTilt * kDeg2Rad;
    const float yaw  = s.heading   * kDeg2Rad;
    const float st = sinf(tilt), ct = cosf(tilt);
    const float sy = sinf(yaw),  cy = cosf(yaw);

    // scale clamp [0.1, 3.0]，NaN → 0.1（cmovg 分支）
    float scale = s.scale;
    if (std::isnan(scale)) scale = 0.1f;
    if (scale < 0.1f) scale = 0.1f;
    if (scale > 3.0f) scale = 3.0f;

    // ① v63 = ct*z + st*y（绕 X tilt），y1 = ct*y - st*z
    const float v63 = ct * local[2] + st * local[1];
    const float y1  = ct * local[1] - st * local[2];
    const float x1  = local[0];

    // ② heading 绕 Y 偏航 + scale
    out[0] = (x1 * cy - v63 * sy) * scale;
    out[1] = y1 * scale;
    out[2] = (v63 * cy + sy * x1) * scale;
}

} // namespace anchor::motion
