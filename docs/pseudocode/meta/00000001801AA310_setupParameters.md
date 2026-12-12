# `setupParameters`

- **地址**：`0x1801aa310`
- **大小**：4306 字节
- **模块**：meta

**地址**：`0x1801aa310`  
**范围**：`0x1801aa310` – `0x1801ab3e2`（4306 字节）  
**伪代码行数**：707  
**模块**：`meta`  
**说明**：38 个宿主参数注册表


---

## 伪代码（Hex-Rays）

```c
_QWORD *__fastcall sub_1801AA310(_QWORD *a1, __int64 a2, __int64 a3, int a4)
{
  int v5; // r9d
  int v6; // r9d
  int v7; // r9d
  int v8; // r9d
  int v9; // eax
  int v10; // r9d
  int v11; // r9d
  int v12; // r9d
  int v13; // r9d
  int v14; // r9d
  _BYTE *v15; // rsi
  __int64 v16; // rbx
  _QWORD *v17; // rax
  int v18; // r9d
  int v19; // xmm0_4
  __int64 v20; // rbx
  int v21; // edi
  _QWORD *v22; // rax
  __int64 *v23; // r14
  int v24; // eax
  int v25; // eax
  int v26; // r9d
  int v27; // r9d
  int v28; // eax
  __int64 v29; // r9
  __int64 v30; // r9
  int v31; // eax
  int v32; // eax
  int v33; // eax
  int v34; // eax
  int v35; // r9d
  _QWORD *v36; // rbx
  int v37; // r9d
  int v38; // r9d
  int v39; // r9d
  int v40; // r9d
  int v41; // eax
  int v42; // eax
  __int64 v43; // rax
  __int64 v44; // rax
  __int64 v45; // rax
  __int64 v46; // rax
  __int64 v47; // r13
  char *v48; // rbx
  char *v49; // rsi
  char *v50; // r14
  char *v51; // r15
  int v52; // eax
  int v53; // ebx
  __int64 v54; // rax
  int v55; // edi
  __int64 v56; // rdx
  __int64 v57; // rdx
  __int64 v58; // rdx
  __int64 v59; // rdx
  __int64 v60; // r8
  __int64 v61; // r9
  _QWORD *result; // rax
  __int64 v63; // [rsp+8h] [rbp-100h] BYREF
  char *v64; // [rsp+48h] [rbp-C0h] BYREF
  const char **v65; // [rsp+50h] [rbp-B8h]
  _QWORD *v66; // [rsp+58h] [rbp-B0h] BYREF
  __int64 v67; // [rsp+60h] [rbp-A8h]
  _QWORD *v68; // [rsp+68h] [rbp-A0h] BYREF
  _QWORD *v69; // [rsp+70h] [rbp-98h] BYREF
  char **v70; // [rsp+78h] [rbp-90h] BYREF
  _QWORD *v71; // [rsp+80h] [rbp-88h]
  _BYTE v72[8]; // [rsp+88h] [rbp-80h] BYREF
  int v73; // [rsp+90h] [rbp-78h]
  _QWORD *v74; // [rsp+98h] [rbp-70h]
  _QWORD v75[8]; // [rsp+A0h] [rbp-68h] BYREF
  _QWORD v76[8]; // [rsp+E0h] [rbp-28h] BYREF
  _BYTE v77[216]; // [rsp+120h] [rbp+18h] BYREF
  const char *v78; // [rsp+1F8h] [rbp+F0h] BYREF
  const char *v79; // [rsp+200h] [rbp+F8h]
  const char *v80; // [rsp+208h] [rbp+100h]
  const char *v81; // [rsp+210h] [rbp+108h] BYREF
  const char *v82; // [rsp+218h] [rbp+110h] BYREF
  const char *v83; // [rsp+220h] [rbp+118h] BYREF
  _QWORD v84[8]; // [rsp+228h] [rbp+120h] BYREF
  __int128 v85; // [rsp+268h] [rbp+160h]
  _QWORD v86[6]; // [rsp+278h] [rbp+170h] BYREF
  __int128 v87; // [rsp+2A8h] [rbp+1A0h]
  _BYTE v88[16]; // [rsp+2B8h] [rbp+1B0h] BYREF
  char v89; // [rsp+2C8h] [rbp+1C0h] BYREF
  char *v90; // [rsp+300h] [rbp+1F8h]
  char v91; // [rsp+308h] [rbp+200h] BYREF
  char *v92; // [rsp+340h] [rbp+238h]
  _BYTE v93[16]; // [rsp+348h] [rbp+240h] BYREF
  char v94; // [rsp+358h] [rbp+250h] BYREF
  char *v95; // [rsp+390h] [rbp+288h]
  char v96; // [rsp+398h] [rbp+290h] BYREF
  char *v97; // [rsp+3D0h] [rbp+2C8h]
  _BYTE v98[16]; // [rsp+3D8h] [rbp+2D0h] BYREF
  char v99; // [rsp+3E8h] [rbp+2E0h] BYREF
  char *v100; // [rsp+420h] [rbp+318h]
  char v101; // [rsp+428h] [rbp+320h] BYREF
  char *v102; // [rsp+460h] [rbp+358h]
  __m128i si128; // [rsp+468h] [rbp+360h] BYREF
  char v104; // [rsp+478h] [rbp+370h]
  char v105; // [rsp+480h] [rbp+378h] BYREF
  char *v106; // [rsp+4B8h] [rbp+3B0h]
  char v107; // [rsp+4C0h] [rbp+3B8h] BYREF
  char *v108; // [rsp+4F8h] [rbp+3F0h]
  char v109; // [rsp+500h] [rbp+3F8h] BYREF
  char *v110; // [rsp+538h] [rbp+430h]
  _QWORD v111[3]; // [rsp+548h] [rbp+440h] BYREF
  _QWORD v112[6]; // [rsp+560h] [rbp+458h] BYREF
  __int64 v113; // [rsp+590h] [rbp+488h] BYREF

  __wind
  {
    v74 = a1;
    *a1 = 0;
    a1[1] = 0;
    a1[2] = 0;
    v21 = 1;
    LODWORD(v67) = 1;
    v66 = a1;
    v69 = a1;
    v68 = a1;
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"wet",
      a3: (unsigned int)"Mix",
      a4,
      a5: 1065353216,
      a6: 981668463,
      a7: 1065353216,
      a8: 1065353216);
    sub_1801A81F0(a1: &v69, a2: "bypass", a3: "Bypass", a4: 0);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"output",
      a3: (unsigned int)"Output",
      a4: v5,
      a5: 1094713344,
      a6: 1036831949,
      a7: 0,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"azimuth",
      a3: (unsigned int)"Azimuth",
      a4: v6,
      a5: 1127481344,
      a6: 953267991,
      a7: 0,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"elevation",
      a3: (unsigned int)"Elevation",
      a4: v7,
      a5: 1119092736,
      a6: 953267991,
      a7: 0,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"sourceDistance",
      a3: (unsigned int)"Distance (m)",
      a4: v8,
      a5: 1118648402,
      a6: 925353388,
      a7: 1065353216,
      a8: 1053609165);
    v78 = "Static";
    v79 = "Linear";
    v80 = "Orbit";
    v81 = "Flyby";
    v82 = "Oscillation";
    v64 = (char *)&v78;
    v65 = &v83;
    v9 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(a1: (unsigned int)&v68, a2: (unsigned int)"motion", a3: (unsigned int)"Motion", a4: v9, a5: 0);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"duration",
      a3: (unsigned int)"Motion Seconds",
      a4: v10,
      a5: 1123024896,
      a6: 981668463,
      a7: 1090519040,
      a8: 1051931443);
    sub_1801A81F0(a1: &v69, a2: "motionLoop", a3: "Motion Loop", a4: 0);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"radius",
      a3: (unsigned int)"Orbit Radius",
      a4: v11,
      a5: 1112014848,
      a6: 1008981770,
      a7: 1077936128,
      a8: 1053609165);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"motionHeight",
      a3: (unsigned int)"Orbit Height",
      a4: v12,
      a5: 1106247680,
      a6: 1008981770,
      a7: 0,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"heading",
      a3: (unsigned int)"Motion Heading",
      a4: v13,
      a5: 1127481344,
      a6: 1036831949,
      a7: 0,
      a8: 1065353216);
    sub_1801A81F0(a1: &v69, a2: "reverse", a3: "Reverse Motion", a4: 0);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"closest",
      a3: (unsigned int)"Flyby Miss Distance",
      a4: v14,
      a5: 1092616192,
      a6: 1008981770,
      a7: 1065353216,
      a8: 1065353216);
    v112[0] = "startX";
    v112[1] = "startY";
    v112[2] = "startZ";
    v112[3] = "endX";
    v112[4] = "endY";
    v112[5] = "endZ";
    v23 = v112;
    do
    {
      v15 = (_BYTE *)*v23;
      v16 = sub_1800308A0(a1: &v78, a2: *v23);
      __wind
      {
        v17 = (_QWORD *)sub_180030EA0(a1: &v70, a2: "Z");
        if ( (unsigned __int8)sub_180039690(a1: v16, a2: *v17) != 0 )
        {
          if ( *v15 == 115 )
            v19 = -1046478848;
          else
            v19 = 1101004800;
        }
        else
        {
          v20 = sub_1800308A0(a1: v72, a2: v15);
          __wind
          {
            v21 |= 2u;
            LODWORD(v67) = v21;
            v22 = (_QWORD *)sub_180030EA0(a1: &v64, a2: "Y");
            if ( (unsigned __int8)sub_180039690(a1: v20, a2: *v22) != 0 )
              v19 = 1050253722;
            else
              v19 = 0;
          }
          __unwind
          {
            if ( (v67 & 2) != 0 )
            {
              LODWORD(v67) = v67 & 0xFFFFFFFD;
              sub_180032FC0(a1: v72);
            }
          }
        }
        sub_1801A7D60(
          a1: (unsigned int)&v66,
          a2: (_DWORD)v15,
          a3: (_DWORD)v15,
          a4: v18,
          a5: 1112014848,
          a6: 1008981770,
          a7: v19,
          a8: 1065353216);
        if ( (v21 & 2) != 0 )
        {
          v21 &= ~2u;
          LODWORD(v67) = v21;
          sub_180032FC0(a1: v72);
        }
        sub_180032FC0(a1: &v78);
      }
      __unwind
      {
        sub_180032FC0(a1: &v78);
      }
      ++v23;
    }
    while ( v23 != &v113 );
    v64 = "Source";
    v65 = (const char **)"Stereo Preserve";
    v70 = &v64;
    v71 = &v66;
    v24 = sub_180030D40(a1: &v78, a2: &v70);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"sourceMode",
      a3: (unsigned int)"Input Rendering",
      a4: v24,
      a5: 1);
    sub_1801A81F0(a1: &v69, a2: "pathMode", a3: "Custom Path", a4: 0);
    sub_1801A81F0(a1: &v69, a2: "pathSmooth", a3: "Smooth Path", a4: 0);
    v64 = "Listener";
    v65 = (const char **)"Custom";
    v70 = &v64;
    v71 = &v66;
    v25 = sub_180030D40(a1: &v78, a2: &v70);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"orbitCenter",
      a3: (unsigned int)"Orbit Center",
      a4: v25,
      a5: 0);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"orbitStart",
      a3: (unsigned int)"Orbit Start",
      a4: v26,
      a5: 1127481344,
      a6: 1036831949,
      a7: 0,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"orbitTilt",
      a3: (unsigned int)"Orbit Plane",
      a4: v27,
      a5: 1119092736,
      a6: 1036831949,
      a7: 0,
      a8: 1065353216);
    sub_1801A81F0(a1: &v69, a2: "monoMonitor", a3: "Mono Monitor (affects output)", a4: 0);
    v78 = "Manual";
    v79 = "Internal Motion";
    v80 = "Host Automation";
    v64 = (char *)&v78;
    v65 = &v81;
    v28 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"controlSource",
      a3: (unsigned int)"Position Control",
      a4: v28,
      a5: 0);
    sub_1801A81F0(a1: &v69, a2: "motionPaused", a3: "Pause Internal Motion", a4: 0);
    LOBYTE(v29) = 1;
    sub_1801A81F0(a1: &v69, a2: "autoGain", a3: "Auto Gain", a4: v29);
    LOBYTE(v30) = 1;
    sub_1801A81F0(a1: &v69, a2: "motionEnabled", a3: "Internal Motion Enabled", a4: v30);
    v64 = "Legacy";
    v65 = (const char **)"Spatial Precision";
    v70 = &v64;
    v71 = &v66;
    v31 = sub_180030D40(a1: &v78, a2: &v70);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"motionModel",
      a3: (unsigned int)"Motion Model Compatibility",
      a4: v31,
      a5: 1);
    v78 = "Legacy";
    v79 = "Spiral";
    v80 = "Helix";
    v81 = "Sweep";
    v82 = "Figure Eight";
    v64 = (char *)&v78;
    v65 = &v83;
    v32 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"motionShape",
      a3: (unsigned int)"Extended Motion",
      a4: v32,
      a5: 0);
    v78 = "Legacy";
    v79 = "Once";
    v80 = "Loop";
    v81 = "Ping Pong";
    v64 = (char *)&v78;
    v65 = &v82;
    v33 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"motionPlayback",
      a3: (unsigned int)"Motion Playback",
      a4: v33,
      a5: 1);
    v78 = "Linear";
    v79 = "Ease In";
    v80 = "Ease Out";
    v81 = "Ease In Out";
    v64 = (char *)&v78;
    v65 = &v82;
    v34 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"motionEasing",
      a3: (unsigned int)"Motion Easing",
      a4: v34,
      a5: 0);
    v111[0] = "centerX";
    v111[1] = "centerY";
    v111[2] = "centerZ";
    v36 = v111;
    do
    {
      sub_1801A7D60(
        a1: (unsigned int)&v66,
        a2: *v36,
        a3: *v36,
        a4: v35,
        a5: 1112014848,
        a6: 1008981770,
        a7: 0,
        a8: 1065353216);
      ++v36;
    }
    while ( v36 != v112 );
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"radiusEnd",
      a3: (unsigned int)"End Radius",
      a4: v35,
      a5: 1112014848,
      a6: 1008981770,
      a7: 1065353216,
      a8: 1053609165);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"heightEnd",
      a3: (unsigned int)"End Height",
      a4: v37,
      a5: 1112014848,
      a6: 1008981770,
      a7: 1084227584,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"turns",
      a3: (unsigned int)"Motion Turns",
      a4: v38,
      a5: 1090519040,
      a6: 981668463,
      a7: 1065353216,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"sweepEnd",
      a3: (unsigned int)"Sweep End Angle",
      a4: v39,
      a5: 1127481344,
      a6: 1036831949,
      a7: 1119092736,
      a8: 1065353216);
    sub_1801A7D60(
      a1: (unsigned int)&v66,
      a2: (unsigned int)"figureWidth",
      a3: (unsigned int)"Figure Eight Width",
      a4: v40,
      a5: 1112014848,
      a6: 1008981770,
      a7: 0x40000000,
      a8: 1053609165);
    v78 = "CIPIC 124";
    v79 = "SADIE D1";
    v80 = "SADIE H12";
    v64 = (char *)&v78;
    v65 = &v81;
    v41 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"hrtfProfile",
      a3: (unsigned int)"HRTF Profile",
      a4: v41,
      a5: 0);
    v78 = "Free";
    v79 = "1/4";
    v80 = "1/2";
    v81 = "1 bar";
    v82 = "2 bars";
    v83 = "4 bars";
    v64 = (char *)&v78;
    v65 = (const char **)v84;
    v42 = sub_180030D40(a1: &v70, a2: &v64);
    sub_1801A8440(
      a1: (unsigned int)&v68,
      a2: (unsigned int)"motionSync",
      a3: (unsigned int)"Motion Sync",
      a4: v42,
      a5: 0);
    memset(v84, 0, sizeof(v84));
    v85 = 0;
    memset(v86, 0, sizeof(v86));
    v87 = 0;
    sub_18002FFB0(a1: v84);
    LODWORD(v84[1]) = 0;
    WORD2(v84[1]) = 256;
    BYTE6(v84[1]) = 0;
    *((_QWORD *)&v85 + 1) = 0;
    *((_QWORD *)&v87 + 1) = 0;
    __wind
    {
      v43 = sub_1800308A0(a1: &v78, a2: "%");
      v44 = sub_1801A5C30(a1: v84, a2: v98, a3: v43);
      __wind
      {
        v75[0] = &std::_Func_impl_no_alloc<_lambda_756f33d8ad92b14952ea5425c025d21f_,juce::String,float,int>::`vftable';
        v75[7] = v75;
        v45 = sub_1801A5D50(a1: v44, a2: v93, a3: v75);
        __wind
        {
          v76[0] = &std::_Func_impl_no_alloc<_lambda_49d841c8699c66123f5df8ec1ad70f91_,float,juce::String const &>::`vftable';
          v76[7] = v76;
          v46 = sub_1801A5E20(a1: v45, a2: v88, a3: v76);
          v47 = v46;
          __wind
          {
            si128 = _mm_load_si128((const __m128i *)&xmmword_180449D20);
            v104 = 0;
            v48 = nullptr;
            v106 = nullptr;
            v49 = nullptr;
            v108 = nullptr;
            v50 = nullptr;
            v110 = nullptr;
            __wind
            {
              sub_1800308A0(a1: v72, a2: "depth");
              __wind
              {
                v73 = 1;
                v51 = (char *)sub_18040AE70(Size: 0x1E8u);
                v64 = v51;
                if ( v51 != nullptr )
                {
                  v70 = (char **)v77;
                  v52 = sub_180059DD0(a1: v77, a2: &si128);
                  __wind
                  {
                    __wind
                    {
                      v53 = v52;
                      sub_1800308A0(a1: &v69, a2: "Space");
                    }
                    __unwind
                    {
                      sub_18005B020(a1: v70);
                    }
                    __wind
                    {
                      v21 |= 4u;
                      LODWORD(v67) = v21;
                      v54 = sub_18005A670(
                              a1: (_DWORD)v51,
                              a2: (unsigned int)v72,
                              a3: (unsigned int)&v69,
                              a4: v53,
                              a5: 0,
                              a6: v47);
                      v50 = v110;
                      v49 = v108;
                      v48 = v106;
                    }
                    __unwind
                    {
                      if ( (v67 & 4) != 0 )
                      {
                        LODWORD(v67) = v67 & 0xFFFFFFFB;
                        sub_180032FC0(a1: &v69);
                      }
                    }
                  }
                  __unwind
                  {
                    j_j_free_0(Block: v64);
                  }
                }
                else
                {
                  v54 = 0;
                }
                v68 = (_QWORD *)v54;
                v55 = v21 | 8;
                LODWORD(v67) = v55;
                if ( (v55 & 4) != 0 )
                {
                  LODWORD(v67) = v55 & 0xFFFFFFFB;
                  sub_180032FC0(a1: &v69);
                }
                sub_1801A6070(a1, a2: &v68);
                sub_180032FC0(a1: v72);
                if ( v50 != nullptr )
                {
                  LOBYTE(v56) = v50 != &v109;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v50 + 32LL))(a1: v50, a2: v56);
                }
                if ( v49 != nullptr )
                {
                  LOBYTE(v56) = v49 != &v107;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v49 + 32LL))(a1: v49, a2: v56);
                }
                if ( v48 != nullptr )
                {
                  LOBYTE(v56) = v48 != &v105;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v48 + 32LL))(a1: v48, a2: v56);
                }
                if ( v92 != nullptr )
                {
                  LOBYTE(v56) = v92 != &v91;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v92 + 32LL))(a1: v92, a2: v56);
                  v92 = nullptr;
                }
                if ( v90 != nullptr )
                {
                  LOBYTE(v56) = v90 != &v89;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v90 + 32LL))(a1: v90, a2: v56);
                  v90 = nullptr;
                }
                sub_180032FC0(a1: v88);
                if ( v97 != nullptr )
                {
                  LOBYTE(v57) = v97 != &v96;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v97 + 32LL))(a1: v97, a2: v57);
                  v97 = nullptr;
                }
                if ( v95 != nullptr )
                {
                  LOBYTE(v57) = v95 != &v94;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v95 + 32LL))(a1: v95, a2: v57);
                  v95 = nullptr;
                }
                sub_180032FC0(a1: v93);
                if ( v102 != nullptr )
                {
                  LOBYTE(v58) = v102 != &v101;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v102 + 32LL))(a1: v102, a2: v58);
                  v102 = nullptr;
                }
                if ( v100 != nullptr )
                {
                  LOBYTE(v58) = v100 != &v99;
                  (*(void (__fastcall **)(char *, __int64))(*(_QWORD *)v100 + 32LL))(a1: v100, a2: v58);
                  v100 = nullptr;
                }
                sub_180032FC0(a1: v98);
                if ( *((_QWORD *)&v87 + 1) != 0 )
                {
                  LOBYTE(v59) = *((_QWORD *)&v87 + 1) != (_QWORD)v86;
                  (*(void (__fastcall **)(_QWORD, __int64))(**((_QWORD **)&v87 + 1) + 32LL))(
                    a1: *((_QWORD *)&v87 + 1),
                    a2: v59);
                  *((_QWORD *)&v87 + 1) = 0;
                }
                if ( *((_QWORD *)&v85 + 1) != 0 )
                {
                  LOBYTE(v59) = *((_QWORD *)&v85 + 1) != (_QWORD)&v84[2];
                  (*(void (__fastcall **)(_QWORD, __int64))(**((_QWORD **)&v85 + 1) + 32LL))(
                    a1: *((_QWORD *)&v85 + 1),
                    a2: v59);
                  *((_QWORD *)&v85 + 1) = 0;
                }
                sub_180032FC0(a1: v84);
                result = a1;
              }
              __unwind
              {
                sub_18001B190(a1: v72);
              }
            }
            __unwind
            {
              sub_18005B020(a1: &si128);
            }
          }
          __unwind
          {
            sub_18001B180(a1: v88);
          }
        }
        __unwind
        {
          sub_18001B180(a1: v93);
        }
      }
      __unwind
      {
        sub_18001B180(a1: v98);
      }
    }
    __unwind
    {
      sub_18001B180(a1: v84);
    }
  }
  __unwind
  {
    if ( (v67 & 1) != 0 )
    {
      LODWORD(v67) = v67 & 0xFFFFFFFE;
      sub_1800AC940(a1: v74, a2: &v63, a3: v60, a4: v61);
    }
  }
  return result;
}
```
