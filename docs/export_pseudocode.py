#!/usr/bin/env python3
"""ANCHOR.vst3 伪代码批量导出器

用法（在 IDA MCP 的 execute_python 里）：
    exec(open(__file__.replace('.py', '.py')).read())

或直接调用 run(db)。

设计目标：
  - 每个函数导出为一个 .md 文件，含元信息 + 伪代码 + 反汇编（可选）
  - 按模块分目录（dsp / motion / ui / preset / engine / phonon / meta）
  - 输出到 docs/pseudocode/<module>/
  - 不产生大临时文件，直接写目标文件
"""

import os
import json
import datetime

OUT_ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "pseudocode")

# ── 函数清单：地址 -> (模块, 短名, 中文说明) ──
FUNCTIONS = {
    # ═══ meta / 插件入口与元数据 ═══
    0x1800012B0: ("meta", "GetPluginFactory", "VST3 插件工厂入口"),
    0x180019370: ("meta", "register_metadata", "元数据注册（Fx|Spatial, 1.0.0, VST 3.8.0）"),
    0x1801A6DE0: ("meta", "WondriftProcessor_ctor", "WondriftProcessor 构造函数"),
    0x1801A97D0: ("meta", "getName", "getName → ANCHOR"),
    0x1801A9800: ("meta", "getStateInformation", "状态保存"),
    0x1801ABC20: ("meta", "WondriftProcessor_process", "宿主 process 入口，构造 350-float 快照"),
    0x1801AA310: ("meta", "setupParameters", "38 个宿主参数注册表"),
    0x18005D1D0: ("meta", "paramID_hash", "ParamID = hashCode() & 0x7FFFFFFF"),
    0x180041340: ("meta", "String_hashCode", "juce::String::hashCode（乘数 31）"),
    0x18005D410: ("meta", "copyXmlToBinary", "XML → 二进制（magic 0x21324356）"),
    0x18005F9E0: ("meta", "getXmlFromBinary", "二进制 → XML"),

    # ═══ engine / DSP 引擎对象 ═══
    0x180401740: ("engine", "DspEngine_ctor", "DSP 引擎构造（宿主 a1+4824）"),
    0x180402E60: ("engine", "audioEngineInit", "音频引擎初始化 + 平滑常量"),
    0x180403C10: ("engine", "audioCallback", "引擎音频回调（立体声/单声道分派）"),
    0x180409100: ("engine", "paramSnapshot_commit", "参数快照提交（memcpy 0x578）"),
    0x180409310: ("engine", "processBlock", "⭐ 主处理函数（6.5KB）"),
    0x180405B00: ("engine", "prepare", "prepare / 状态初始化"),
    0x180405980: ("engine", "spaceStateInit", "空间状态初始化（16384 环形缓冲）"),

    # ═══ dsp / 空间与距离 ═══
    0x1804025E0: ("dsp", "spaceMacro_to_9params", "空间量 → 9 个宏参数"),
    0x180402750: ("dsp", "spaceBufferAlloc", "空间缓冲分配（0x20000）"),
    0x180408B30: ("dsp", "spaceMacro_combFilter", "⭐ 空间宏梳状滤波器"),
    0x1801A8B30: ("dsp", "spherical_to_cartesian", "球坐标→直角坐标（±50° 钳位）"),
    
    # ═══ motion / 运动模型 ═══
    0x180350C90: ("motion", "MotionState_fill", "⭐ 宿主参数 → MotionState（25 字段）"),
    0x1804072E0: ("motion", "motionState_advance", "⭐ 运动状态推进（相位/同步/反向）"),
    0x180407E30: ("motion", "trajectory_eval", "⭐ 8 种轨迹模型求值 + 尾部变换"),
    0x180408590: ("motion", "compose3D", "⭐ 3D 坐标合成（听者方位对齐）"),
    0x180407DA0: ("motion", "easing", "缓动函数（4 种）"),
    0x180408A30: ("motion", "beatsPerCycle", "motionSync → 每周期拍数"),
    0x180406690: ("motion", "customPath_eval", "自定义路径插值"),

    # ═══ preset / 预设 ═══
    0x1803F3520: ("preset", "preset_read", "预设读取 + 校验 + 迁移"),
    0x1803F4D60: ("preset", "preset_write", "预设写入（JSON）"),
    0x18004E990: ("preset", "base64_encode", "自定义 Base64 编码（字母表 .+）"),
    0x18004CD60: ("preset", "json_setInt", "JSON 写整数"),
    0x18004CC20: ("preset", "json_setValue", "JSON 写值"),
    0x18004F860: ("preset", "json_getString", "JSON 读字符串"),
    0x18034C3C0: ("preset", "clearCustomPath", "清空自定义路径节点"),

    # ═══ ui / 编辑器 ═══
    0x18035B3C0: ("ui", "WondriftEditor_ctor", "编辑器主构造（102KB）"),
    0x1803DEE70: ("ui", "project3D", "⭐ 三维投影（透视 + 正交）"),
    0x1803E5100: ("ui", "unproject", "屏幕 → 世界（给定 Y 平面）"),
    0x1803E3670: ("ui", "dragProject", "拖拽投影（anchor + delta → 反投影）"),
    0x1803E46C0: ("ui", "unprojectDirection", "方向向量反投影"),
    0x1803E3120: ("ui", "freeDrag", "自由拖拽（right/up 平面）"),
    0x1803E5FA0: ("ui", "SpatialView_mouseDown", "SpatialView::mouseDown"),
    0x1803E6C70: ("ui", "SpatialView_mouseDrag", "SpatialView::mouseDrag"),
    0x1803E7600: ("ui", "SpatialView_mouseUp", "SpatialView::mouseUp"),
    0x1803E7650: ("ui", "SpatialView_mouseWheelMove", "SpatialView::mouseWheelMove"),
    0x1803E7710: ("ui", "SpatialView_paint", "⭐ SpatialView::paint（19KB）"),
    0x1803F1F60: ("ui", "cameraDepthCull", "相机后方剔除（depth>0.2）"),
    0x1803E5350: ("ui", "panelHitTest", "面板命中测试"),
    0x1803F08F0: ("ui", "setViewMode", "切换视图模式（0/1/2）"),
    0x1803F0360: ("ui", "saveUiCamera", "相机持久化（uiCamera）"),
    0x18035A980: ("ui", "SpatialView_ctor", "SpatialView 构造"),
    0x18035AE50: ("ui", "SpatialWorkbench_ctor", "SpatialWorkbench 构造"),
    0x180353140: ("ui", "dragSource", "拖声源/路径"),
    0x1803E3D90: ("ui", "dragSpaceBox", "拖空间盒"),
    0x18034D640: ("ui", "spaceBoxApply", "空间盒应用"),
    0x1803726C0: ("ui", "drawParamPanel", "参数面板绘制"),
    0x18037CEB0: ("ui", "skinSwitch", "皮肤切换（Tungsten/Umbra/Legacy）"),
    0x18037D130: ("ui", "speakerLayout", "扬声器布局（Off/7.1.4/9.1.6）"),
    0x1803F59B0: ("ui", "PresetBrowser_ctor", "预设浏览器构造"),
    0x1803F6EF0: ("ui", "PresetBrowser_getNumRows", "ListBox getNumRows"),
    0x1803F77B0: ("ui", "PresetBrowser_paintItem", "paintListBoxItem"),
    0x1803F6F90: ("ui", "PresetBrowser_onSelect", "选中回调"),

    # ═══ 补充：状态迁移与辅助 ═══
    0x1801A8B30: ("dsp", "clamp3", "逐分量钳位 clamp3(x,-50,50) + NaN→-50（不是球坐标转换）"),
    0x1801AB980: ("meta", "getParamValue", "按名字取参数值"),
    0x1803F4D60: ("preset", "preset_write", "预设写入"),
    0x180350C90: ("motion", "MotionState_fill", "宿主参数→MotionState"),

    # ═══ 补充：引擎初始化与重建（第一轮遗漏）═══
    0x1801A6700: ("engine", "engineInit", "引擎初始化（清零缓冲 + 设置初值）"),
    0x1801A6350: ("engine", "initSnapshot", "初始化 350-float 快照（228 字节 + memset）"),
    0x1801A8F00: ("engine", "resetToDefaults", "重置默认值（spatialV4/V5/syncMigrated）"),
    0x1801B09D0: ("engine", "diagLog", "诊断日志（effective motion）"),
    0x180405640: ("engine", "hrtfTeardown", "HRTF 销毁（profile 切换前）"),
    0x1804058E0: ("engine", "rebuildSpatialContext", "重建空间化上下文（HRTF 切换）"),

    # ═══ 补充：遥测与辅助（processBlock 调用）═══
    0x1804049A0: ("dsp", "softClipHelper", "软削波 helper（ducking 用）"),
    0x180404A40: ("dsp", "peakStats", "峰值/电平统计器（a1+6000..6056）"),
    0x180404D50: ("dsp", "spectrumAnalysis", "频谱/相关性分析器（241 行）"),

    # ═══ 补充：球坐标与位置（第一轮遗漏）═══
    0x1801A8C70: ("dsp", "spherical_to_cartesian", "⭐ 真正的球坐标→直角坐标"),
    0x18034C1B0: ("dsp", "getSourcePos", "读 azimuth/elevation/sourceDistance → 直角坐标"),

    # ═══ 补充：状态树写入（getStateInformation 调用）═══
    0x18034F200: ("preset", "write_MOTION_PATH", "写 MOTION_PATH 子树（593 行）"),
    0x180357820: ("preset", "write_POSITION_AB", "写 POSITION_AB 子树（167 行）"),
    0x18034C7C0: ("preset", "spatialV4_migrator", "spatialV4→V5 迁移器（567 行）"),
    0x1801AD7D0: ("preset", "setStateInformation", "⭐ 状态恢复（2489 行，多版本迁移）"),

    # ═══ 补充：UI 布局与控件（第一轮遗漏）═══
    0x18038D710: ("ui", "layoutThreeViews", "排版三个 SpatialView（主/Top/Side）"),
    0x180368550: ("ui", "minSize", "窗口最小尺寸 1240x820"),
    0x18018E650: ("ui", "registerControl", "注册参数控件（48 个）"),
    0x180197890: ("ui", "createGroup", "创建 Group 容器（15 个）"),
    0x1803E1A00: ("ui", "drawTextLabel", "画文字标注（72x20 框）"),

    # ═══ 补充：UI 绘制与布局细节 ═══
    0x1803E5810: ("ui", "unknown_5810", "未确认语义"),
    0x1803F13A0: ("ui", "unknown_13A0", "未确认语义"),
    0x1803F1520: ("ui", "unknown_1520", "未确认语义"),
    0x1803E7100: ("ui", "SpatialView_slot1", "vtable slot[1]，语义未确认"),
}

# 去重（地址相同只留一个）
_seen = set()
CLEAN = []
for ea, (mod, name, desc) in FUNCTIONS.items():
    if ea in _seen:
        continue
    _seen.add(ea)
    CLEAN.append((ea, mod, name, desc))


def _sanitize(name):
    return "".join(c if c.isalnum() or c in "_-" else "_" for c in name)


def export_one(db, ea, module, name, desc, want_disasm=False):
    fs = db.functions
    func = fs.get_at(ea)
    if func is None:
        return None, "function not found"

    pseudo = str(fs.get_pseudocode(func))
    disasm = ""
    if want_disasm:
        try:
            lines = fs.get_disassembly(func)
            disasm = "\n".join(str(l) for l in lines)
        except Exception as e:
            disasm = f"(disassembly failed: {e})"

    outdir = os.path.join(OUT_ROOT, module)
    os.makedirs(outdir, exist_ok=True)
    fname = f"{ea:016X}_{_sanitize(name)}.md"
    path = os.path.join(outdir, fname)

    size = func.end_ea - func.start_ea
    nlines = pseudo.count("\n") + 1

    parts = []
    parts.append(f"# `{name}`\n")
    parts.append(f"**地址**：`{ea:#x}`  ")
    parts.append(f"**范围**：`{func.start_ea:#x}` – `{func.end_ea:#x}`（{size} 字节）  ")
    parts.append(f"**伪代码行数**：{nlines}  ")
    parts.append(f"**模块**：`{module}`  ")
    parts.append(f"**说明**：{desc}\n")
    parts.append("\n---\n\n## 伪代码（Hex-Rays）\n")
    parts.append("```c")
    parts.append(pseudo.rstrip())
    parts.append("```\n")

    if want_disasm and disasm:
        parts.append("\n---\n\n## 反汇编\n")
        parts.append("```asm")
        parts.append(disasm.rstrip())
        parts.append("```\n")

    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(parts))

    return path, None


def run(db, want_disasm=False, only=None):
    """导出全部函数。only = 模块名列表（如 ['dsp']）时只导该模块。"""
    ok, fail = [], []
    for ea, module, name, desc in CLEAN:
        if only and module not in only:
            continue
        try:
            path, err = export_one(db, ea, module, name, desc, want_disasm)
            if err:
                fail.append((hex(ea), name, err))
            else:
                ok.append(path)
        except Exception as e:
            fail.append((hex(ea), name, repr(e)))

    print(f"导出成功: {len(ok)}")
    print(f"导出失败: {len(fail)}")
    for h, n, e in fail:
        print(f"  FAIL {h} {n}: {e}")

    # 写索引
    idx_path = os.path.join(OUT_ROOT, "INDEX.md")
    with open(idx_path, "w", encoding="utf-8") as f:
        f.write("# ANCHOR.vst3 伪代码索引\n\n")
        f.write(f"生成时间：{datetime.datetime.now().isoformat(timespec='seconds')}\n\n")
        cur_mod = None
        for ea, module, name, desc in sorted(CLEAN, key=lambda x: (x[1], x[0])):
            if module != cur_mod:
                f.write(f"\n## {module}\n\n")
                f.write("| 地址 | 函数 | 说明 | 文件 |\n|---|---|---|---|\n")
                cur_mod = module
            fname = f"{ea:016X}_{_sanitize(name)}.md"
            f.write(f"| `{ea:#x}` | `{name}` | {desc} | [{fname}]({module}/{fname}) |\n")
    print(f"索引: {idx_path}")
    return ok, fail


if __name__ == "__main__":
    run(db)
