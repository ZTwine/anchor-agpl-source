# `setStateInformation`

- **地址**：`0x1801ad7d0`
- **大小**：12229 字节
- **模块**：preset

**地址**：`0x1801ad7d0`  
**范围**：`0x1801ad7d0` – `0x1801b0795`（12229 字节）  
**伪代码行数**：2489  
**模块**：`preset`  
**说明**：⭐ 状态恢复（2489 行，多版本迁移）


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1801AD7D0(__int64 a1)
{
  void *v2; // rbx
  _QWORD *v3; // rax
  int v4; // ecx
  __int64 v5; // rax
  double v6; // xmm0_8
  float v7; // xmm7_4
  __int64 v8; // rax
  double v9; // xmm0_8
  float v10; // xmm6_4
  __int64 v11; // rbx
  __int64 v12; // rax
  __int64 v13; // rbx
  __int64 v14; // rax
  __int64 v15; // rbx
  __int64 v16; // rax
  double v17; // xmm0_8
  float v18; // xmm8_4
  __int64 v19; // rbx
  __int64 v20; // rax
  double v21; // xmm0_8
  float v22; // xmm7_4
  __int64 v23; // rbx
  __int64 v24; // rax
  double v25; // xmm0_8
  float v26; // xmm6_4
  __int16 v27; // ax
  float *v28; // rdx
  int *v29; // rcx
  float *v30; // rax
  float v31; // xmm13_4
  __int16 v32; // ax
  float *v33; // rdx
  int *v34; // rcx
  float *v35; // rax
  float v36; // xmm15_4
  __int16 v37; // ax
  float *v38; // rdx
  int *v39; // rcx
  float *v40; // rax
  float v41; // xmm6_4
  float v42; // xmm10_4
  float v43; // xmm9_4
  _QWORD *v44; // rbx
  __int64 v45; // rax
  __int64 v46; // r12
  _QWORD *v47; // rax
  __int64 v48; // rax
  __int64 v49; // rdi
  __int64 v50; // rdi
  const char *v51; // rsi
  char v52; // di
  _BYTE *v53; // rbx
  char *v54; // rsi
  __int64 v55; // r12
  _QWORD *v56; // rax
  __int64 v57; // rax
  __int64 v58; // rdi
  __int64 v59; // rdi
  char *v60; // rsi
  __int64 v61; // r12
  _QWORD *v62; // rax
  __int64 v63; // rax
  __int64 v64; // rdi
  __int64 v65; // rdi
  char *v66; // rsi
  unsigned __int64 v67; // r15
  __int64 v68; // r12
  _QWORD *v69; // rax
  __int64 v70; // rax
  __int64 v71; // rdi
  __int64 v72; // rdi
  __int64 v73; // rbx
  __int64 v74; // rax
  double v75; // xmm0_8
  __int64 v76; // r14
  __int64 v77; // rbx
  __int64 v78; // rax
  int v79; // esi
  __m128i v80; // xmm0
  __m128i v81; // xmm0
  __m128i v82; // xmm0
  __int64 v83; // rax
  double v84; // xmm0_8
  __int16 v85; // ax
  float *v86; // rdx
  int *v87; // rcx
  __int32 *p_X; // rax
  __int64 v89; // rax
  __int64 v90; // rax
  double v91; // xmm0_8
  __int16 v92; // ax
  float *v93; // rdx
  int *v94; // rcx
  __int32 *v95; // rax
  __int64 v96; // rax
  double v97; // xmm0_8
  __int16 v98; // ax
  float *v99; // rdx
  int *v100; // rcx
  __int32 *v101; // rax
  __int64 v102; // rax
  double v103; // xmm0_8
  __int16 v104; // ax
  float *v105; // rdx
  int *v106; // rcx
  __int32 *v107; // rax
  __int64 v108; // rax
  __int64 v109; // rbx
  __int64 v110; // rax
  double v111; // xmm0_8
  __int16 v112; // ax
  float *v113; // rdx
  __int32 *v114; // rcx
  __int32 *v115; // rax
  __int64 v116; // rax
  double v117; // xmm0_8
  __int16 v118; // ax
  float *v119; // rdx
  int *v120; // rcx
  __int32 *v121; // rax
  __int64 v122; // rax
  double v123; // xmm6_8
  __int64 *v124; // r12
  __int64 v125; // rdi
  char v126; // bl
  __int64 v127; // rdi
  __int64 v128; // rbx
  int v129; // edi
  float v130; // xmm6_4
  float v131; // xmm9_4
  float v132; // xmm8_4
  __int16 v133; // ax
  float *v134; // rdx
  float *v135; // rcx
  float *v136; // rax
  float v137; // xmm6_4
  float v138; // xmm7_4
  float v139; // xmm10_4
  float v140; // xmm9_4
  float v141; // xmm8_4
  __int32 v142; // xmm3_4
  __int64 v143; // rax
  double v144; // xmm0_8
  __int16 v145; // ax
  float *v146; // rdx
  int *v147; // rcx
  __int32 *v148; // rax
  __int64 v149; // rax
  double v150; // xmm0_8
  __int16 v151; // ax
  float *v152; // rdx
  int *v153; // rcx
  __int32 *v154; // rax
  __int64 v155; // rax
  double v156; // xmm0_8
  __int16 v157; // ax
  float *v158; // rdx
  int *v159; // rcx
  __int32 *v160; // rax
  __int64 v161; // rax
  _QWORD *v162; // rcx
  __int64 v163; // rax
  _BYTE *v164; // rbx
  _QWORD *v165; // r14
  _QWORD *v166; // rsi
  __int64 v167; // rax
  __int64 v168; // r12
  __int64 v169; // r13
  __int64 v170; // rdi
  __int64 v171; // rax
  double v172; // xmm0_8
  float v173; // xmm6_4
  __int64 v174; // r13
  __int64 (__fastcall ***v175)(_QWORD, _BYTE *); // rcx
  _BYTE *v176; // rdi
  __int64 (__fastcall ***v177)(_QWORD, _BYTE *); // rcx
  _BYTE *v178; // r13
  __int64 (__fastcall ***v179)(_QWORD, _BYTE *); // rcx
  __int64 v180; // rdx
  float v181; // xmm0_4
  __int64 v182; // r13
  int v183; // esi
  int v184; // esi
  __int64 v185; // rax
  int v186; // esi
  double v187; // xmm0_8
  int v188; // esi
  int v189; // esi
  __int64 v190; // rax
  char v191; // al
  __int64 v192; // rax
  __int64 v193; // rax
  int v194; // esi
  int v195; // esi
  int v196; // esi
  __int64 v197; // rax
  char v198; // al
  __int64 v199; // rax
  __int64 v200; // rax
  int v201; // esi
  unsigned __int32 v202; // eax
  __int64 v203; // r9
  unsigned __int64 v204; // rcx
  __int64 v205; // rbx
  __int64 v206; // r8
  __int64 v207; // rdi
  __int64 v208; // rbx
  __int64 v209; // rdi
  __int64 v210; // rbx
  __int64 v211; // rdi
  __int64 v212; // rbx
  __int64 v213; // rdi
  __int64 v214; // rbx
  unsigned __int64 v215; // rdx
  __int32 **v216; // r8
  __int32 **v217; // rdx
  void *v219; // rbx
  _BYTE *v220; // [rsp+38h] [rbp-D0h] BYREF
  int X; // [rsp+40h] [rbp-C8h] BYREF
  float v222; // [rsp+48h] [rbp-C0h] BYREF
  int v223; // [rsp+50h] [rbp-B8h] BYREF
  __int64 v224; // [rsp+58h] [rbp-B0h] BYREF
  _BYTE *v225; // [rsp+60h] [rbp-A8h] BYREF
  _BYTE v226[32]; // [rsp+68h] [rbp-A0h] BYREF
  _BYTE v227[32]; // [rsp+88h] [rbp-80h] BYREF
  int v228; // [rsp+A8h] [rbp-60h] BYREF
  int v229; // [rsp+B0h] [rbp-58h] BYREF
  int v230; // [rsp+B8h] [rbp-50h] BYREF
  int v231; // [rsp+C0h] [rbp-48h] BYREF
  int v232; // [rsp+C8h] [rbp-40h] BYREF
  int v233; // [rsp+D0h] [rbp-38h] BYREF
  int v234; // [rsp+D8h] [rbp-30h] BYREF
  int v235; // [rsp+E0h] [rbp-28h] BYREF
  int v236; // [rsp+E8h] [rbp-20h] BYREF
  _DWORD v237[4]; // [rsp+F0h] [rbp-18h] BYREF
  int v238; // [rsp+100h] [rbp-8h] BYREF
  int v239; // [rsp+108h] [rbp+0h] BYREF
  int v240; // [rsp+110h] [rbp+8h] BYREF
  __int64 v241; // [rsp+118h] [rbp+10h]
  int v242; // [rsp+120h] [rbp+18h] BYREF
  int v243; // [rsp+128h] [rbp+20h] BYREF
  int v244; // [rsp+130h] [rbp+28h] BYREF
  float v245; // [rsp+138h] [rbp+30h] BYREF
  int v246; // [rsp+140h] [rbp+38h] BYREF
  int v247; // [rsp+148h] [rbp+40h] BYREF
  int v248; // [rsp+150h] [rbp+48h] BYREF
  int v249; // [rsp+158h] [rbp+50h] BYREF
  float v250; // [rsp+160h] [rbp+58h] BYREF
  _DWORD v251[4]; // [rsp+168h] [rbp+60h] BYREF
  void *Block; // [rsp+178h] [rbp+70h] BYREF
  float v253; // [rsp+180h] [rbp+78h] BYREF
  int v254; // [rsp+188h] [rbp+80h] BYREF
  int v255; // [rsp+190h] [rbp+88h] BYREF
  _QWORD v256[4]; // [rsp+198h] [rbp+90h] BYREF
  __int64 v257; // [rsp+1B8h] [rbp+B0h] BYREF
  _BYTE v258[16]; // [rsp+1C0h] [rbp+B8h] BYREF
  _BYTE *v259; // [rsp+1D0h] [rbp+C8h] BYREF
  int v260; // [rsp+1D8h] [rbp+D0h]
  int v261; // [rsp+1DCh] [rbp+D4h]
  _BYTE v262[16]; // [rsp+1E0h] [rbp+D8h] BYREF
  _QWORD v263[4]; // [rsp+1F0h] [rbp+E8h] BYREF
  _QWORD v264[2]; // [rsp+210h] [rbp+108h] BYREF
  _QWORD v265[2]; // [rsp+220h] [rbp+118h] BYREF
  _BYTE v266[16]; // [rsp+230h] [rbp+128h] BYREF
  _QWORD v267[4]; // [rsp+240h] [rbp+138h] BYREF
  _BYTE v268[32]; // [rsp+260h] [rbp+158h] BYREF
  _BYTE v269[16]; // [rsp+280h] [rbp+178h] BYREF
  _QWORD v270[2]; // [rsp+290h] [rbp+188h] BYREF
  _BYTE v271[24]; // [rsp+2A0h] [rbp+198h] BYREF
  float v272; // [rsp+2B8h] [rbp+1B0h] BYREF
  float v273; // [rsp+2BCh] [rbp+1B4h]
  int v274; // [rsp+2C0h] [rbp+1B8h]
  int v275; // [rsp+2C4h] [rbp+1BCh]
  char v276; // [rsp+2C8h] [rbp+1C0h]
  _BYTE v277[56]; // [rsp+2D0h] [rbp+1C8h] BYREF
  _BYTE *v278; // [rsp+308h] [rbp+200h]
  _BYTE v279[56]; // [rsp+310h] [rbp+208h] BYREF
  _BYTE *v280; // [rsp+348h] [rbp+240h]
  _BYTE v281[56]; // [rsp+350h] [rbp+248h] BYREF
  _BYTE *v282; // [rsp+388h] [rbp+280h]
  _QWORD v283[3]; // [rsp+398h] [rbp+290h] BYREF
  _QWORD v284[6]; // [rsp+3B0h] [rbp+2A8h] BYREF
  __int64 v285; // [rsp+3E0h] [rbp+2D8h] BYREF

  v241 = a1;
  X = 0;
  *(_BYTE *)(a1 + 3269) = 0;
  *(_BYTE *)(a1 + 59300) = 1;
  _InterlockedIncrement((volatile signed __int32 *)(a1 + 59296));
  sub_18005F9E0(a1: &Block);
  __wind
  {
    v2 = Block;
    if ( Block != nullptr
      && (v3 = (_QWORD *)sub_180030EA0(a1: v265, a2: "WONDRIFT"), (unsigned __int8)sub_1800411E0(a1: v2, a2: *v3) != 0) )
    {
      *(_BYTE *)(a1 + 59301) = 0;
      v257 = a1;
      EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
      v4 = *(_DWORD *)(a1 + 52440);
      *(_DWORD *)(a1 + 52440) = v4 + 1;
      if ( v4 == 0 )
        _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
      __wind
      {
        *(_BYTE *)(a1 + 4552) = 0;
        *(_BYTE *)(a1 + 4704) = 0;
        *(_BYTE *)(a1 + 4706) = 0;
        *(_BYTE *)(a1 + 4707) = 1;
        sub_180143490(a1: v226, a2: Block);
        __wind
        {
          v225 = v226;
          sub_1801A86D0(a1: &v225, a2: "distance");
          sub_1801A86D0(a1: &v225, a2: "scene");
          sub_1801A86D0(a1: &v225, a2: "output");
          sub_1801A86D0(a1: &v225, a2: "speed");
          sub_1801A86D0(a1: &v225, a2: "environment");
          sub_180032530(a1: &v259, a2: "outputBoost");
          __eh34_enter_wind_state(2, 3);
          sub_18002FF20(a1: &v220, a2: "id");
          __eh34_enter_wind_state(3, 4);
          sub_180143A60(a1: v226, a2: v267, a3: &v220, a4: &v259);
          if ( __eh34_unwind(4) )
          {
unwind_state_4:
            sub_180032FC0(a1: &v220);
            __eh34_continue_unwinding(4, 3);
          }
          __eh34_exit_wind_state(4, 3);
          __wind
          {
            sub_180032FC0(a1: &v220);
            sub_180033B40(a1: &v259);
          }
          __unwind
          {
            sub_1801420C0(a1: v267);
          }
          if ( __eh34_unwind(3) )
          {
unwind_state_3:
            sub_180033B40(a1: &v259);
            __eh34_continue_unwinding(3, 2);
          }
          __eh34_exit_wind_state(3, 2);
          __wind
          {
            if ( v267[0] != 0 )
            {
              sub_180032530(a1: v265, a2: "output");
              __wind
              {
                sub_18002FF20(a1: &v222, a2: "id");
                __wind
                {
                  sub_180143A60(a1: v226, a2: v268, a3: &v222, a4: v265);
                  sub_180032FC0(a1: &v222);
                  sub_180033B40(a1: v265);
                  sub_1800324D0(a1: &v259, a2: 0);
                }
                __unwind
                {
                  sub_180032FC0(a1: &v222);
                }
              }
              __unwind
              {
                sub_180033B40(a1: v265);
              }
              __wind
              {
                __wind
                {
                  sub_18002FF20(a1: &v220, a2: "value");
                  __eh34_enter_wind_state(13, 14);
                  v5 = sub_180143E70(a1: v268, a2: v263, a3: &v220, a4: &v259);
                  v6 = sub_180034420(a1: v5);
                  v7 = *(float *)&v6;
                  sub_180033B40(a1: v263);
                  sub_180032FC0(a1: &v220);
                  sub_180033B40(a1: &v259);
                  sub_1800324D0(a1: &v259, a2: 0);
                  if ( __eh34_unwind(14) )
                  {
unwind_state_14:
                    sub_180032FC0(a1: &v220);
                    __eh34_continue_unwinding(14, 13);
                  }
                  __eh34_exit_wind_state(14, 13);
                  sub_18002FF20(a1: &v220, a2: "value");
                  __eh34_enter_wind_state(13, 14);
                  v8 = sub_180143E70(a1: v267, a2: v263, a3: &v220, a4: &v259);
                  v9 = sub_180034420(a1: v8);
                  v10 = *(float *)&v9;
                  sub_180033B40(a1: v263);
                  sub_180032FC0(a1: &v220);
                  sub_180033B40(a1: &v259);
                  if ( fdclass(X: v7) <= 0 && fdclass(X: v10) <= 0 )
                  {
                    sub_1800324F0(a1: &v259);
                    if ( __eh34_unwind(14) )
                      goto unwind_state_14;
                    __eh34_exit_wind_state(14, 13);
                    sub_18002FF20(a1: &v220, a2: "value");
                    __eh34_enter_wind_state(13, 14);
                    sub_180145990(a1: v268, a2: &v220, a3: &v259, a4: 0);
                    sub_180032FC0(a1: &v220);
                    sub_180033B40(a1: &v259);
                  }
                  if ( __eh34_unwind(14) )
                    goto unwind_state_14;
                  __eh34_exit_wind_state(14, 13);
                }
                __unwind
                {
                  sub_180033B40(a1: &v259);
                }
                sub_180144F10(a1: v226, a2: v267, a3: 0);
                sub_1801420C0(a1: v268);
              }
              __unwind
              {
                sub_1801420C0(a1: v268);
              }
            }
          }
          __unwind
          {
            sub_1801420C0(a1: v267);
          }
          sub_1801420C0(a1: v267);
          sub_180032530(a1: v265, a2: "mode");
          __eh34_enter_wind_state(2, 15);
          sub_18002FF20(a1: &v222, a2: "id");
          __eh34_enter_wind_state(15, 16);
          v11 = sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v265);
          sub_1800324D0(a1: &v259, a2: 0);
          __eh34_enter_wind_state(16, 17);
          __eh34_enter_wind_state(17, 18);
          sub_18002FF20(a1: &v220, a2: "value");
          __eh34_enter_wind_state(18, 19);
          v12 = sub_180143E70(a1: v11, a2: v263, a3: &v220, a4: &v259);
          sub_180034400(a1: v12);
          sub_180033B40(a1: v263);
          sub_180032FC0(a1: &v220);
          sub_180033B40(a1: &v259);
          sub_1801420C0(a1: v227);
          sub_180032FC0(a1: &v222);
          sub_180033B40(a1: v265);
          if ( __eh34_unwind(19) )
          {
unwind_state_19:
            sub_180032FC0(a1: &v220);
            __eh34_continue_unwinding(19, 18);
          }
          __eh34_exit_wind_state(19, 18);
          if ( __eh34_unwind(18) )
          {
unwind_state_18:
            sub_180033B40(a1: &v259);
            __eh34_continue_unwinding(18, 17);
          }
          __eh34_exit_wind_state(18, 17);
          if ( __eh34_unwind(17) )
          {
unwind_state_17:
            sub_1801420C0(a1: v227);
            __eh34_continue_unwinding(17, 16);
          }
          __eh34_exit_wind_state(17, 16);
          if ( __eh34_unwind(16) )
          {
unwind_state_16:
            sub_180032FC0(a1: &v222);
            __eh34_continue_unwinding(16, 15);
          }
          __eh34_exit_wind_state(16, 15);
          if ( __eh34_unwind(15) )
          {
unwind_state_15:
            sub_180033B40(a1: v265);
            __eh34_continue_unwinding(15, 2);
          }
          __eh34_exit_wind_state(15, 2);
          sub_180032530(a1: v265, a2: "distance");
          __eh34_enter_wind_state(2, 15);
          sub_18002FF20(a1: &v222, a2: "id");
          __eh34_enter_wind_state(15, 16);
          v13 = sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v265);
          sub_1800324D0(a1: &v259, a2: 1);
          __eh34_enter_wind_state(16, 17);
          __eh34_enter_wind_state(17, 18);
          sub_18002FF20(a1: &v220, a2: "value");
          __eh34_enter_wind_state(18, 19);
          v14 = sub_180143E70(a1: v13, a2: v263, a3: &v220, a4: &v259);
          sub_180034420(a1: v14);
          sub_180033B40(a1: v263);
          sub_180032FC0(a1: &v220);
          sub_180033B40(a1: &v259);
          sub_1801420C0(a1: v227);
          sub_180032FC0(a1: &v222);
          sub_180033B40(a1: v265);
          if ( __eh34_unwind(19) )
            goto unwind_state_19;
          __eh34_exit_wind_state(19, 18);
          if ( __eh34_unwind(18) )
            goto unwind_state_18;
          __eh34_exit_wind_state(18, 17);
          if ( __eh34_unwind(17) )
            goto unwind_state_17;
          __eh34_exit_wind_state(17, 16);
          if ( __eh34_unwind(16) )
            goto unwind_state_16;
          __eh34_exit_wind_state(16, 15);
          if ( __eh34_unwind(15) )
            goto unwind_state_15;
          __eh34_exit_wind_state(15, 2);
          sub_1801A86D0(a1: &v225, a2: "posX");
          sub_1801A86D0(a1: &v225, a2: "posY");
          sub_1801A86D0(a1: &v225, a2: "posZ");
          sub_180032530(a1: v265, a2: "posX");
          __eh34_enter_wind_state(2, 15);
          sub_18002FF20(a1: &v222, a2: "id");
          __eh34_enter_wind_state(15, 16);
          v15 = sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v265);
          __eh34_enter_wind_state(16, 17);
          sub_1800324D0(a1: &v259, a2: 0);
          __eh34_enter_wind_state(17, 18);
          sub_18002FF20(a1: &v220, a2: "value");
          __eh34_enter_wind_state(18, 19);
          v16 = sub_180143E70(a1: v15, a2: v263, a3: &v220, a4: &v259);
          v17 = sub_180034420(a1: v16);
          v18 = *(float *)&v17;
          sub_180033B40(a1: v263);
          sub_180032FC0(a1: &v220);
          sub_180033B40(a1: &v259);
          sub_1801420C0(a1: v227);
          sub_180032FC0(a1: &v222);
          sub_180033B40(a1: v265);
          if ( __eh34_unwind(19) )
            goto unwind_state_19;
          __eh34_exit_wind_state(19, 18);
          if ( __eh34_unwind(18) )
            goto unwind_state_18;
          __eh34_exit_wind_state(18, 17);
          if ( __eh34_unwind(17) )
            goto unwind_state_17;
          __eh34_exit_wind_state(17, 16);
          if ( __eh34_unwind(16) )
            goto unwind_state_16;
          __eh34_exit_wind_state(16, 15);
          if ( __eh34_unwind(15) )
            goto unwind_state_15;
          __eh34_exit_wind_state(15, 2);
          sub_180032530(a1: v265, a2: "posY");
          __eh34_enter_wind_state(2, 15);
          sub_18002FF20(a1: &v222, a2: "id");
          __eh34_enter_wind_state(15, 16);
          v19 = sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v265);
          sub_1800324D0(a1: &v259, a2: 0);
          __eh34_enter_wind_state(16, 17);
          __eh34_enter_wind_state(17, 18);
          sub_18002FF20(a1: &v220, a2: "value");
          __eh34_enter_wind_state(18, 19);
          v20 = sub_180143E70(a1: v19, a2: v263, a3: &v220, a4: &v259);
          v21 = sub_180034420(a1: v20);
          v22 = *(float *)&v21;
          sub_180033B40(a1: v263);
          sub_180032FC0(a1: &v220);
          sub_180033B40(a1: &v259);
          sub_1801420C0(a1: v227);
          sub_180032FC0(a1: &v222);
          sub_180033B40(a1: v265);
          if ( __eh34_unwind(19) )
            goto unwind_state_19;
          __eh34_exit_wind_state(19, 18);
          if ( __eh34_unwind(18) )
            goto unwind_state_18;
          __eh34_exit_wind_state(18, 17);
          if ( __eh34_unwind(17) )
            goto unwind_state_17;
          __eh34_exit_wind_state(17, 16);
          if ( __eh34_unwind(16) )
            goto unwind_state_16;
          __eh34_exit_wind_state(16, 15);
          if ( __eh34_unwind(15) )
            goto unwind_state_15;
          __eh34_exit_wind_state(15, 2);
          sub_180032530(a1: v265, a2: "posZ");
          __eh34_enter_wind_state(2, 15);
          sub_18002FF20(a1: &v222, a2: "id");
          __eh34_enter_wind_state(15, 16);
          v23 = sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v265);
          sub_1800324D0(a1: &v259, a2: 0xFFFFFFFFLL);
          __eh34_enter_wind_state(16, 17);
          __eh34_enter_wind_state(17, 18);
          sub_18002FF20(a1: &v220, a2: "value");
          __eh34_enter_wind_state(18, 19);
          v24 = sub_180143E70(a1: v23, a2: v263, a3: &v220, a4: &v259);
          v25 = sub_180034420(a1: v24);
          v26 = *(float *)&v25;
          sub_180033B40(a1: v263);
          sub_180032FC0(a1: &v220);
          sub_180033B40(a1: &v259);
          sub_1801420C0(a1: v227);
          sub_180032FC0(a1: &v222);
          sub_180033B40(a1: v265);
          LODWORD(v224) = 1112014848;
          v228 = -1035468800;
          v250 = v18;
          v27 = fdclass(X: v18);
          v28 = &v250;
          if ( v27 > 0 )
            v28 = (float *)&v228;
          v29 = &v228;
          if ( *v28 >= -50.0 )
            v29 = (int *)v28;
          v30 = (float *)&v224;
          if ( *v28 <= 50.0 )
            v30 = (float *)v29;
          v31 = *v30;
          LODWORD(v224) = 1112014848;
          v229 = -1035468800;
          *(float *)v251 = v22;
          v32 = fdclass(X: v22);
          v33 = (float *)v251;
          if ( v32 > 0 )
            v33 = (float *)&v229;
          v34 = &v229;
          if ( *v33 >= -50.0 )
            v34 = (int *)v33;
          v35 = (float *)&v224;
          if ( *v33 <= 50.0 )
            v35 = (float *)v34;
          v36 = *v35;
          LODWORD(v224) = 1112014848;
          v230 = -1035468800;
          v253 = v26;
          v37 = fdclass(X: v26);
          v38 = &v253;
          if ( v37 > 0 )
            v38 = (float *)&v230;
          v39 = &v230;
          if ( *v38 >= -50.0 )
            v39 = (int *)v38;
          v40 = (float *)&v224;
          if ( *v38 <= 50.0 )
            v40 = (float *)v39;
          v41 = *v40;
          v42 = hypotf(X: v31, Y: *v40);
          v43 = hypotf(X: v42, Y: v36);
          if ( v42 > 0.0000099999997 )
            atan2f(Y: v31, X: -v41);
          if ( v43 > 0.0000099999997 )
            atan2f(Y: v36, X: v42);
          if ( __eh34_unwind(19) )
            goto unwind_state_19;
          __eh34_exit_wind_state(19, 18);
          if ( __eh34_unwind(18) )
            goto unwind_state_18;
          __eh34_exit_wind_state(18, 17);
          if ( __eh34_unwind(17) )
            goto unwind_state_17;
          __eh34_exit_wind_state(17, 16);
          if ( __eh34_unwind(16) )
            goto unwind_state_16;
          __eh34_exit_wind_state(16, 15);
          if ( __eh34_unwind(15) )
            goto unwind_state_15;
          __eh34_exit_wind_state(15, 2);
          sub_1801A86D0(a1: &v225, a2: "azimuth");
          sub_1801A86D0(a1: &v225, a2: "elevation");
          sub_1801A86D0(a1: &v225, a2: "sourceDistance");
          v283[0] = "posX";
          v283[1] = "posY";
          v283[2] = "posZ";
          v44 = v283;
          do
          {
            sub_180032530(a1: &v259, a2: *v44);
            __eh34_enter_wind_state(2, 3);
            sub_18002FF20(a1: &v220, a2: "id");
            __eh34_enter_wind_state(3, 4);
            sub_180143A60(a1: v226, a2: v263, a3: &v220, a4: &v259);
            if ( __eh34_unwind(4) )
              goto unwind_state_4;
            __eh34_exit_wind_state(4, 3);
            __wind
            {
              sub_180032FC0(a1: &v220);
              sub_180033B40(a1: &v259);
            }
            __unwind
            {
              sub_1801420C0(a1: v263);
            }
            if ( __eh34_unwind(3) )
              goto unwind_state_3;
            __eh34_exit_wind_state(3, 2);
            __eh34_enter_wind_state(2, 22);
            if ( v263[0] != 0 )
              sub_180144F10(a1: v226, a2: v263, a3: 0);
            sub_1801420C0(a1: v263);
            if ( __eh34_unwind(22) )
            {
unwind_state_22:
              sub_1801420C0(a1: v263);
              __eh34_continue_unwinding(22, 2);
            }
            __eh34_exit_wind_state(22, 2);
            ++v44;
          }
          while ( v44 != v284 );
          sub_180032530(a1: &v259, a2: "spherical-v1");
          __eh34_enter_wind_state(2, 3);
          sub_18002FF20(a1: &v220, a2: "positionModel");
          __eh34_enter_wind_state(3, 4);
          sub_180145990(a1: v226, a2: &v220, a3: &v259, a4: 0);
          sub_180032FC0(a1: &v220);
          sub_180033B40(a1: &v259);
          sub_1800324D0(a1: &v259, a2: 0);
          if ( __eh34_unwind(4) )
            goto unwind_state_4;
          __eh34_exit_wind_state(4, 3);
          sub_18002FF20(a1: &v220, a2: "dspVersion");
          __eh34_enter_wind_state(3, 4);
          v45 = sub_180143E70(a1: v226, a2: v263, a3: &v220, a4: &v259);
          sub_180034400(a1: v45);
          __wind
          {
            sub_1801A86D0(a1: &v225, a2: "autoGain");
            sub_180033B40(a1: v263);
            sub_180032FC0(a1: &v220);
            sub_180033B40(a1: &v259);
            v51 = (const char *)off_180448080;
            v182 = a1 + 352;
            v265[0] = a1 + 352;
            v53 = v225;
          }
          __unwind
          {
            sub_180033B40(a1: v263);
          }
          if ( __eh34_unwind(4) )
            goto unwind_state_4;
          __eh34_exit_wind_state(4, 3);
          if ( __eh34_unwind(3) )
            goto unwind_state_3;
          __eh34_exit_wind_state(3, 2);
          do
          {
            v46 = *(_QWORD *)v51;
            v47 = (_QWORD *)sub_180030EA0(a1: v270, a2: *(_QWORD *)v51);
            v48 = sub_1801A4C40(a1: v182, a2: *v47);
            v49 = v48;
            if ( v48 != 0 )
            {
              (*(void (__fastcall **)(__int64))(*(_QWORD *)v48 + 24LL))(a1: v48);
              sub_18005D080(a1: v49);
              sub_180032530(a1: &v259, a2: v46);
              __eh34_enter_wind_state(2, 3);
              sub_18002FF20(a1: &v220, a2: "id");
              __eh34_enter_wind_state(3, 4);
              v50 = *(_QWORD *)sub_180143A60(a1: v53, a2: v227, a3: &v220, a4: &v259);
              sub_1801420C0(a1: v227);
              if ( __eh34_unwind(4) )
                goto unwind_state_4;
              __eh34_exit_wind_state(4, 3);
              sub_180032FC0(a1: &v220);
              sub_180033B40(a1: &v259);
              if ( __eh34_unwind(3) )
                goto unwind_state_3;
              __eh34_exit_wind_state(3, 2);
              if ( v50 == 0 )
              {
                sub_18002FF20(a1: &v222, a2: "PARAM");
                __eh34_enter_wind_state(2, 24);
                sub_180141C50(a1: v263, a2: &v222);
                sub_180032FC0(a1: &v222);
                if ( __eh34_unwind(24) )
                {
unwind_state_24:
                  sub_180032FC0(a1: &v222);
                  __eh34_continue_unwinding(24, 2);
                }
                __eh34_exit_wind_state(24, 2);
                __eh34_enter_wind_state(2, 22);
                sub_180032530(a1: v264, a2: v46);
                __eh34_enter_wind_state(22, 26);
                sub_18002FF20(a1: &v224, a2: "id");
                __eh34_enter_wind_state(26, 27);
                sub_180145990(a1: v263, a2: &v224, a3: v264, a4: 0);
                sub_180032FC0(a1: &v224);
                sub_180033B40(a1: v264);
                sub_1800324F0(a1: v258);
                if ( __eh34_unwind(27) )
                {
unwind_state_27:
                  sub_180032FC0(a1: &v224);
                  __eh34_continue_unwinding(27, 26);
                }
                __eh34_exit_wind_state(27, 26);
                if ( __eh34_unwind(26) )
                {
unwind_state_26:
                  sub_180033B40(a1: v264);
                  __eh34_continue_unwinding(26, 22);
                }
                __eh34_exit_wind_state(26, 22);
                __eh34_enter_wind_state(22, 28);
                sub_18002FF20(a1: &X, a2: "value");
                __eh34_enter_wind_state(28, 29);
                sub_180145990(a1: v263, a2: &X, a3: v258, a4: 0);
                sub_180032FC0(a1: &X);
                sub_180033B40(a1: v258);
                if ( __eh34_unwind(29) )
                {
unwind_state_29:
                  sub_180032FC0(a1: &X);
                  __eh34_continue_unwinding(29, 28);
                }
                __eh34_exit_wind_state(29, 28);
                if ( __eh34_unwind(28) )
                {
unwind_state_28:
                  sub_180033B40(a1: v258);
                  __eh34_continue_unwinding(28, 22);
                }
                __eh34_exit_wind_state(28, 22);
                sub_180142E10(a1: v53, a2: v263, a3: 0);
                sub_1801420C0(a1: v263);
                if ( __eh34_unwind(22) )
                  goto unwind_state_22;
                __eh34_exit_wind_state(22, 2);
              }
            }
            v51 += 8;
          }
          while ( v51 != "posX" );
          sub_18002FF20(a1: &v220, a2: "spatialV5");
          v52 = sub_1801440B0(a1: v226, a2: &v220);
          sub_180032FC0(a1: &v220);
          if ( v52 == 0 )
          {
            sub_1801A86D0(a1: &v225, a2: "orbitCenter");
            v53 = v225;
          }
          v54 = (char *)off_1804481C0;
          do
          {
            v55 = *(_QWORD *)v54;
            v56 = (_QWORD *)sub_180030EA0(a1: v270, a2: *(_QWORD *)v54);
            v57 = sub_1801A4C40(a1: v182, a2: *v56);
            v58 = v57;
            if ( v57 != 0 )
            {
              (*(void (__fastcall **)(__int64))(*(_QWORD *)v57 + 24LL))(a1: v57);
              sub_18005D080(a1: v58);
              sub_180032530(a1: &v259, a2: v55);
              __eh34_enter_wind_state(2, 3);
              sub_18002FF20(a1: &v220, a2: "id");
              __eh34_enter_wind_state(3, 4);
              v59 = *(_QWORD *)sub_180143A60(a1: v53, a2: v227, a3: &v220, a4: &v259);
              sub_1801420C0(a1: v227);
              if ( __eh34_unwind(4) )
                goto unwind_state_4;
              __eh34_exit_wind_state(4, 3);
              sub_180032FC0(a1: &v220);
              sub_180033B40(a1: &v259);
              if ( __eh34_unwind(3) )
                goto unwind_state_3;
              __eh34_exit_wind_state(3, 2);
              if ( v59 == 0 )
              {
                sub_18002FF20(a1: &v222, a2: "PARAM");
                __eh34_enter_wind_state(2, 24);
                sub_180141C50(a1: v263, a2: &v222);
                sub_180032FC0(a1: &v222);
                if ( __eh34_unwind(24) )
                  goto unwind_state_24;
                __eh34_exit_wind_state(24, 2);
                __eh34_enter_wind_state(2, 22);
                sub_180032530(a1: v264, a2: v55);
                __eh34_enter_wind_state(22, 26);
                sub_18002FF20(a1: &v224, a2: "id");
                __eh34_enter_wind_state(26, 27);
                sub_180145990(a1: v263, a2: &v224, a3: v264, a4: 0);
                sub_180032FC0(a1: &v224);
                sub_180033B40(a1: v264);
                sub_1800324F0(a1: v258);
                if ( __eh34_unwind(27) )
                  goto unwind_state_27;
                __eh34_exit_wind_state(27, 26);
                if ( __eh34_unwind(26) )
                  goto unwind_state_26;
                __eh34_exit_wind_state(26, 22);
                __eh34_enter_wind_state(22, 28);
                sub_18002FF20(a1: &X, a2: "value");
                __eh34_enter_wind_state(28, 29);
                sub_180145990(a1: v263, a2: &X, a3: v258, a4: 0);
                sub_180032FC0(a1: &X);
                sub_180033B40(a1: v258);
                if ( __eh34_unwind(29) )
                  goto unwind_state_29;
                __eh34_exit_wind_state(29, 28);
                if ( __eh34_unwind(28) )
                  goto unwind_state_28;
                __eh34_exit_wind_state(28, 22);
                sub_180142E10(a1: v53, a2: v263, a3: 0);
                sub_1801420C0(a1: v263);
                if ( __eh34_unwind(22) )
                  goto unwind_state_22;
                __eh34_exit_wind_state(22, 2);
              }
            }
            v54 += 8;
          }
          while ( v54 != "recipe" );
          v60 = (char *)off_180448270;
          do
          {
            v61 = *(_QWORD *)v60;
            v62 = (_QWORD *)sub_180030EA0(a1: v270, a2: *(_QWORD *)v60);
            v63 = sub_1801A4C40(a1: v182, a2: *v62);
            v64 = v63;
            if ( v63 != 0 )
            {
              (*(void (__fastcall **)(__int64))(*(_QWORD *)v63 + 24LL))(a1: v63);
              sub_18005D080(a1: v64);
              sub_180032530(a1: &v259, a2: v61);
              __eh34_enter_wind_state(2, 3);
              sub_18002FF20(a1: &v220, a2: "id");
              __eh34_enter_wind_state(3, 4);
              v65 = *(_QWORD *)sub_180143A60(a1: v53, a2: v227, a3: &v220, a4: &v259);
              sub_1801420C0(a1: v227);
              if ( __eh34_unwind(4) )
                goto unwind_state_4;
              __eh34_exit_wind_state(4, 3);
              sub_180032FC0(a1: &v220);
              sub_180033B40(a1: &v259);
              if ( __eh34_unwind(3) )
                goto unwind_state_3;
              __eh34_exit_wind_state(3, 2);
              if ( v65 == 0 )
              {
                sub_18002FF20(a1: &v222, a2: "PARAM");
                __eh34_enter_wind_state(2, 24);
                sub_180141C50(a1: v263, a2: &v222);
                sub_180032FC0(a1: &v222);
                if ( __eh34_unwind(24) )
                  goto unwind_state_24;
                __eh34_exit_wind_state(24, 2);
                __eh34_enter_wind_state(2, 22);
                sub_180032530(a1: v264, a2: v61);
                __eh34_enter_wind_state(22, 26);
                sub_18002FF20(a1: &v224, a2: "id");
                __eh34_enter_wind_state(26, 27);
                sub_180145990(a1: v263, a2: &v224, a3: v264, a4: 0);
                sub_180032FC0(a1: &v224);
                sub_180033B40(a1: v264);
                sub_1800324F0(a1: v258);
                if ( __eh34_unwind(27) )
                  goto unwind_state_27;
                __eh34_exit_wind_state(27, 26);
                if ( __eh34_unwind(26) )
                  goto unwind_state_26;
                __eh34_exit_wind_state(26, 22);
                __eh34_enter_wind_state(22, 28);
                sub_18002FF20(a1: &X, a2: "value");
                __eh34_enter_wind_state(28, 29);
                sub_180145990(a1: v263, a2: &X, a3: v258, a4: 0);
                sub_180032FC0(a1: &X);
                sub_180033B40(a1: v258);
                if ( __eh34_unwind(29) )
                  goto unwind_state_29;
                __eh34_exit_wind_state(29, 28);
                if ( __eh34_unwind(28) )
                  goto unwind_state_28;
                __eh34_exit_wind_state(28, 22);
                sub_180142E10(a1: v53, a2: v263, a3: 0);
                sub_1801420C0(a1: v263);
                if ( __eh34_unwind(22) )
                  goto unwind_state_22;
                __eh34_exit_wind_state(22, 2);
              }
            }
            v60 += 8;
          }
          while ( v60 != "spatialExtension" );
          v66 = (char *)off_1804482D8;
          v67 = 0;
          do
          {
            v68 = *(_QWORD *)v66;
            v69 = (_QWORD *)sub_180030EA0(a1: v270, a2: *(_QWORD *)v66);
            v70 = sub_1801A4C40(a1: v182, a2: *v69);
            v71 = v70;
            if ( v70 != 0 )
            {
              (*(void (__fastcall **)(__int64))(*(_QWORD *)v70 + 24LL))(a1: v70);
              sub_18005D080(a1: v71);
              sub_180032530(a1: &v259, a2: v68);
              __eh34_enter_wind_state(2, 3);
              sub_18002FF20(a1: &v220, a2: "id");
              __eh34_enter_wind_state(3, 4);
              v72 = *(_QWORD *)sub_180143A60(a1: v53, a2: v227, a3: &v220, a4: &v259);
              sub_1801420C0(a1: v227);
              if ( __eh34_unwind(4) )
                goto unwind_state_4;
              __eh34_exit_wind_state(4, 3);
              sub_180032FC0(a1: &v220);
              sub_180033B40(a1: &v259);
              if ( __eh34_unwind(3) )
                goto unwind_state_3;
              __eh34_exit_wind_state(3, 2);
              if ( v72 == 0 )
              {
                sub_18002FF20(a1: &v222, a2: "PARAM");
                __eh34_enter_wind_state(2, 24);
                sub_180141C50(a1: v263, a2: &v222);
                sub_180032FC0(a1: &v222);
                if ( __eh34_unwind(24) )
                  goto unwind_state_24;
                __eh34_exit_wind_state(24, 2);
                __eh34_enter_wind_state(2, 22);
                sub_180032530(a1: v264, a2: v68);
                __eh34_enter_wind_state(22, 26);
                sub_18002FF20(a1: &v224, a2: "id");
                __eh34_enter_wind_state(26, 27);
                sub_180145990(a1: v263, a2: &v224, a3: v264, a4: 0);
                sub_180032FC0(a1: &v224);
                sub_180033B40(a1: v264);
                sub_1800324F0(a1: v258);
                if ( __eh34_unwind(27) )
                  goto unwind_state_27;
                __eh34_exit_wind_state(27, 26);
                if ( __eh34_unwind(26) )
                  goto unwind_state_26;
                __eh34_exit_wind_state(26, 22);
                __eh34_enter_wind_state(22, 28);
                sub_18002FF20(a1: &X, a2: "value");
                __eh34_enter_wind_state(28, 29);
                sub_180145990(a1: v263, a2: &X, a3: v258, a4: 0);
                sub_180032FC0(a1: &X);
                sub_180033B40(a1: v258);
                if ( __eh34_unwind(29) )
                  goto unwind_state_29;
                __eh34_exit_wind_state(29, 28);
                if ( __eh34_unwind(28) )
                  goto unwind_state_28;
                __eh34_exit_wind_state(28, 22);
                sub_180142E10(a1: v53, a2: v263, a3: 0);
                sub_1801420C0(a1: v263);
                if ( __eh34_unwind(22) )
                  goto unwind_state_22;
                __eh34_exit_wind_state(22, 2);
              }
            }
            v66 += 8;
          }
          while ( v66 != "innovationFamily" );
          sub_180032530(a1: v258, a2: "motion");
          __wind
          {
            X = 1;
            sub_18002FF20(a1: &v223, a2: "id");
            __wind
            {
              X = 3;
              v73 = sub_180143A60(a1: v226, a2: v268, a3: &v223, a4: v258);
              sub_1800324D0(a1: v264, a2: 0);
              __wind
              {
                __wind
                {
                  X = 15;
                  sub_18002FF20(a1: v266, a2: "value");
                  __wind
                  {
                    X = 31;
                    v74 = sub_180143E70(a1: v73, a2: v267, a3: v266, a4: v264);
                    v79 = 63;
                    LODWORD(v224) = 63;
                    X = 63;
                    v75 = sub_180034420(a1: v74);
                    __wind
                    {
                      v76 = v241;
                      if ( *(float *)&v75 > 0.0 )
                      {
                        __eh34_enter_wind_state(35, 36);
                        __eh34_enter_wind_state(36, 37);
                        __eh34_enter_wind_state(37, 38);
                        __eh34_enter_wind_state(38, 39);
                        __eh34_enter_wind_state(39, 40);
                      }
                      else
                      {
                        sub_180032530(a1: v270, a2: "pathMode");
                        __eh34_enter_wind_state(35, 36);
                        X = 127;
                        sub_18002FF20(a1: &v222, a2: "id");
                        __eh34_enter_wind_state(36, 37);
                        X = 255;
                        v77 = sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v270);
                        sub_1800324D0(a1: &v259, a2: 0);
                        __eh34_enter_wind_state(37, 38);
                        __eh34_enter_wind_state(38, 39);
                        X = 1023;
                        sub_18002FF20(a1: &v220, a2: "value");
                        __eh34_enter_wind_state(39, 40);
                        X = 2047;
                        v78 = sub_180143E70(a1: v77, a2: v263, a3: &v220, a4: &v259);
                        v79 = 4095;
                        LODWORD(v224) = 4095;
                        X = 4095;
                        sub_180034420(a1: v78);
                      }
                      __wind
                      {
                        sub_1801A86D0(a1: &v225, a2: "controlSource");
                        if ( (v79 & 0x800) != 0 )
                        {
                          v79 &= ~0x800u;
                          LODWORD(v224) = v79;
                          sub_180033B40(a1: v263);
                        }
                        if ( (v79 & 0x400) != 0 )
                        {
                          v79 &= ~0x400u;
                          LODWORD(v224) = v79;
                          sub_180032FC0(a1: &v220);
                        }
                        if ( (v79 & 0x200) != 0 )
                        {
                          v79 &= ~0x200u;
                          LODWORD(v224) = v79;
                          sub_180033B40(a1: &v259);
                        }
                        if ( (v79 & 0x100) != 0 )
                        {
                          v79 &= ~0x100u;
                          LODWORD(v224) = v79;
                          sub_1801420C0(a1: v227);
                        }
                        if ( (v79 & 0x80u) != 0 )
                        {
                          v79 &= ~0x80u;
                          LODWORD(v224) = v79;
                          sub_180032FC0(a1: &v222);
                        }
                        if ( (v79 & 0x40) != 0 )
                        {
                          v79 &= ~0x40u;
                          LODWORD(v224) = v79;
                          sub_180033B40(a1: v270);
                        }
                        if ( (v79 & 0x20) != 0 )
                        {
                          v79 &= ~0x20u;
                          LODWORD(v224) = v79;
                          sub_180033B40(a1: v267);
                        }
                        if ( (v79 & 0x10) != 0 )
                        {
                          v79 &= ~0x10u;
                          LODWORD(v224) = v79;
                          sub_180032FC0(a1: v266);
                        }
                        if ( (v79 & 8) != 0 )
                        {
                          v79 &= ~8u;
                          LODWORD(v224) = v79;
                          sub_180033B40(a1: v264);
                        }
                        if ( (v79 & 4) != 0 )
                        {
                          v79 &= ~4u;
                          LODWORD(v224) = v79;
                          sub_1801420C0(a1: v268);
                        }
                        if ( (v79 & 2) != 0 )
                        {
                          v79 &= ~2u;
                          LODWORD(v224) = v79;
                          sub_180032FC0(a1: &v223);
                        }
                        if ( (v79 & 1) != 0 )
                        {
                          v79 &= ~1u;
                          LODWORD(v224) = v79;
                          sub_180033B40(a1: v258);
                        }
                      }
                      __unwind
                      {
                        if ( (X & 0x800) != 0 )
                        {
                          X &= ~0x800u;
                          sub_180033B40(a1: v263);
                        }
                      }
                      if ( __eh34_unwind(40) )
                      {
                        if ( (X & 0x400) != 0 )
                        {
                          X &= ~0x400u;
                          sub_180032FC0(a1: &v220);
                        }
                        __eh34_continue_unwinding(40, 39);
                      }
                      __eh34_exit_wind_state(40, 39);
                      if ( __eh34_unwind(39) )
                      {
                        if ( (X & 0x200) != 0 )
                        {
                          X &= ~0x200u;
                          sub_180033B40(a1: &v259);
                        }
                        __eh34_continue_unwinding(39, 38);
                      }
                      __eh34_exit_wind_state(39, 38);
                      if ( __eh34_unwind(38) )
                      {
                        if ( (X & 0x100) != 0 )
                        {
                          X &= ~0x100u;
                          sub_1801420C0(a1: v227);
                        }
                        __eh34_continue_unwinding(38, 37);
                      }
                      __eh34_exit_wind_state(38, 37);
                      if ( __eh34_unwind(37) )
                      {
                        if ( (X & 0x80) != 0 )
                        {
                          X &= ~0x80u;
                          sub_180032FC0(a1: &v222);
                        }
                        __eh34_continue_unwinding(37, 36);
                      }
                      __eh34_exit_wind_state(37, 36);
                      if ( __eh34_unwind(36) )
                      {
                        if ( (X & 0x40) != 0 )
                        {
                          X &= ~0x40u;
                          sub_180033B40(a1: v270);
                        }
                        __eh34_continue_unwinding(36, 35);
                      }
                      __eh34_exit_wind_state(36, 35);
                    }
                    __unwind
                    {
                      if ( (X & 0x20) != 0 )
                      {
                        X &= ~0x20u;
                        sub_180033B40(a1: v267);
                      }
                    }
                  }
                  __unwind
                  {
                    if ( (X & 0x10) != 0 )
                    {
                      X &= ~0x10u;
                      sub_180032FC0(a1: v266);
                    }
                  }
                }
                __unwind
                {
                  if ( (X & 8) != 0 )
                  {
                    X &= ~8u;
                    sub_180033B40(a1: v264);
                  }
                }
              }
              __unwind
              {
                if ( (X & 4) != 0 )
                {
                  X &= ~4u;
                  sub_1801420C0(a1: v268);
                }
              }
            }
            __unwind
            {
              if ( (X & 2) != 0 )
              {
                X &= ~2u;
                sub_180032FC0(a1: &v223);
              }
            }
          }
          __unwind
          {
            if ( (X & 1) != 0 )
            {
              X &= ~1u;
              sub_180033B40(a1: v258);
            }
          }
          v220 = v226;
          *(double *)v80.m128i_i64 = sub_1801A8010(a1: &v220, a2: "crossaxisClipOffsetX");
          _InterlockedExchange((volatile __int32 *)(v76 + 54276), _mm_cvtsi128_si32(v80));
          *(double *)v81.m128i_i64 = sub_1801A8010(a1: &v220, a2: "crossaxisClipOffsetY");
          _InterlockedExchange((volatile __int32 *)(v76 + 54280), _mm_cvtsi128_si32(v81));
          *(double *)v82.m128i_i64 = sub_1801A8010(a1: &v220, a2: "crossaxisClipOffsetZ");
          _InterlockedExchange((volatile __int32 *)(v76 + 54284), _mm_cvtsi128_si32(v82));
          sub_1800324F0(a1: &v259);
          __eh34_enter_wind_state(2, 3);
          sub_18002FF20(a1: &v223, a2: "crossaxisMotionScale");
          __wind
          {
            v83 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: &v259);
            X = 1077936128;
            v231 = 1036831949;
            v84 = sub_180034420(a1: v83);
            v254 = LODWORD(v84);
            v85 = fdclass(X: *(float *)&v84);
            v86 = (float *)&v254;
            if ( v85 > 0 )
              v86 = (float *)&v231;
            v87 = &v231;
            if ( *v86 >= 0.1 )
              v87 = (int *)v86;
            p_X = &X;
            if ( *v86 <= 3.0 )
              p_X = v87;
            _InterlockedExchange((volatile __int32 *)(v76 + 54300), *p_X);
            sub_180033B40(a1: v263);
          }
          __unwind
          {
            sub_180032FC0(a1: &v223);
          }
          sub_180032FC0(a1: &v223);
          sub_180033B40(a1: &v259);
          sub_1800324D0(a1: v270, a2: 0);
          if ( __eh34_unwind(3) )
            goto unwind_state_3;
          __eh34_exit_wind_state(3, 2);
          __wind
          {
            sub_18002FF20(a1: &v223, a2: "dspVersion");
            __wind
            {
              v89 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v270);
              v129 = sub_180034400(a1: v89);
              v222 = *(float *)&v129;
              sub_180033B40(a1: v263);
              sub_180032FC0(a1: &v223);
              sub_180033B40(a1: v270);
              sub_1800324F0(a1: v264);
            }
            __unwind
            {
              sub_180032FC0(a1: &v223);
            }
          }
          __unwind
          {
            sub_180033B40(a1: v270);
          }
          __wind
          {
            sub_18002FF20(a1: &v223, a2: "motionEditX");
            __wind
            {
              v90 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v264);
              X = 1125515264;
              v232 = -1021968384;
              v91 = sub_180034420(a1: v90);
              v255 = LODWORD(v91);
              v92 = fdclass(X: *(float *)&v91);
              v93 = (float *)&v255;
              if ( v92 > 0 )
                v93 = (float *)&v232;
              v94 = &v232;
              if ( *v93 >= -150.0 )
                v94 = (int *)v93;
              v95 = &X;
              if ( *v93 <= 150.0 )
                v95 = v94;
              _InterlockedExchange((volatile __int32 *)(v76 + 54288), *v95);
              sub_180033B40(a1: v263);
              sub_180032FC0(a1: &v223);
              sub_180033B40(a1: v264);
              sub_1800324F0(a1: v258);
            }
            __unwind
            {
              sub_180032FC0(a1: &v223);
            }
          }
          __unwind
          {
            sub_180033B40(a1: v264);
          }
          __wind
          {
            sub_18002FF20(a1: &v223, a2: "motionEditY");
            __wind
            {
              v96 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v258);
              X = 1125515264;
              v233 = -1021968384;
              v97 = sub_180034420(a1: v96);
              v246 = LODWORD(v97);
              v98 = fdclass(X: *(float *)&v97);
              v99 = (float *)&v246;
              if ( v98 > 0 )
                v99 = (float *)&v233;
              v100 = &v233;
              if ( *v99 >= -150.0 )
                v100 = (int *)v99;
              v101 = &X;
              if ( *v99 <= 150.0 )
                v101 = v100;
              _InterlockedExchange((volatile __int32 *)(v76 + 54292), *v101);
              sub_180033B40(a1: v263);
              sub_180032FC0(a1: &v223);
              sub_180033B40(a1: v258);
              sub_1800324F0(a1: v266);
            }
            __unwind
            {
              sub_180032FC0(a1: &v223);
            }
          }
          __unwind
          {
            sub_180033B40(a1: v258);
          }
          __wind
          {
            sub_18002FF20(a1: &v223, a2: "motionEditZ");
            __wind
            {
              v102 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v266);
              X = 1125515264;
              v234 = -1021968384;
              v103 = sub_180034420(a1: v102);
              v242 = LODWORD(v103);
              v104 = fdclass(X: *(float *)&v103);
              v105 = (float *)&v242;
              if ( v104 > 0 )
                v105 = (float *)&v234;
              v106 = &v234;
              if ( *v105 >= -150.0 )
                v106 = (int *)v105;
              v107 = &X;
              if ( *v105 <= 150.0 )
                v107 = v106;
              _InterlockedExchange((volatile __int32 *)(v76 + 54296), *v107);
              sub_180033B40(a1: v263);
              sub_180032FC0(a1: &v223);
              sub_180033B40(a1: v266);
              sub_1800324F0(a1: v271);
            }
            __unwind
            {
              sub_180032FC0(a1: &v223);
            }
          }
          __unwind
          {
            sub_180033B40(a1: v266);
          }
          __eh34_enter_wind_state(2, 51);
          sub_18002FF20(a1: v266, a2: "motionPhase");
          __wind
          {
            v108 = sub_180143E70(a1: v226, a2: v267, a3: v266, a4: v271);
            __wind
            {
              v109 = v108;
              sub_18002FF20(a1: &v223, a2: "motionTravel");
              __wind
              {
                v110 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v109);
                X = 0x40000000;
                v235 = 0;
                v111 = sub_180034420(a1: v110);
                v243 = LODWORD(v111);
                v112 = fdclass(X: *(float *)&v111);
                v113 = (float *)&v243;
                if ( v112 > 0 )
                  v113 = (float *)&v235;
                v114 = &v235;
                if ( *v113 >= 0.0 )
                  v114 = (__int32 *)v113;
                v115 = &X;
                if ( *v113 <= 2.0 )
                  v115 = v114;
                _InterlockedExchange((volatile __int32 *)(v76 + 54308), *v115);
                sub_180033B40(a1: v263);
                sub_180032FC0(a1: &v223);
                sub_180033B40(a1: v267);
                sub_180032FC0(a1: v266);
                sub_180033B40(a1: v271);
                sub_1800324F0(a1: v269);
              }
              __unwind
              {
                sub_180032FC0(a1: &v223);
              }
            }
            __unwind
            {
              sub_180033B40(a1: v267);
            }
          }
          __unwind
          {
            sub_180032FC0(a1: v266);
          }
          if ( __eh34_unwind(51) )
          {
unwind_state_51:
            sub_180033B40(a1: v271);
            __eh34_continue_unwinding(51, 2);
          }
          __eh34_exit_wind_state(51, 2);
          __eh34_enter_wind_state(2, 55);
          sub_18002FF20(a1: &v223, a2: "motionDirectionPhase");
          __wind
          {
            v116 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v269);
            X = 1065353216;
            v236 = -1082130432;
            v117 = sub_180034420(a1: v116);
            v244 = LODWORD(v117);
            v118 = fdclass(X: *(float *)&v117);
            v119 = (float *)&v244;
            if ( v118 > 0 )
              v119 = (float *)&v236;
            v120 = &v236;
            if ( *v119 >= -1.0 )
              v120 = (int *)v119;
            v121 = &X;
            if ( *v119 <= 1.0 )
              v121 = v120;
            _InterlockedExchange((volatile __int32 *)(v76 + 54312), *v121);
            sub_180033B40(a1: v263);
            sub_180032FC0(a1: &v223);
            sub_180033B40(a1: v269);
            _InterlockedIncrement((volatile signed __int32 *)(v76 + 54316));
            sub_1800324F0(a1: v268);
          }
          __unwind
          {
            sub_180032FC0(a1: &v223);
          }
          if ( __eh34_unwind(55) )
          {
unwind_state_55:
            sub_180033B40(a1: v269);
            __eh34_continue_unwinding(55, 2);
          }
          __eh34_exit_wind_state(55, 2);
          __eh34_enter_wind_state(2, 57);
          sub_18002FF20(a1: &v223, a2: "motionStartSeconds");
          __wind
          {
            v122 = sub_180143E70(a1: v226, a2: v263, a3: &v223, a4: v268);
            v123 = sub_180034440(a1: v122);
            sub_180033B40(a1: v263);
            sub_180032FC0(a1: &v223);
            sub_180033B40(a1: v268);
            if ( dclass(X: v123) > 0 )
              v123 = 0.0;
          }
          __unwind
          {
            sub_180032FC0(a1: &v223);
          }
          if ( __eh34_unwind(57) )
          {
unwind_state_57:
            sub_180033B40(a1: v268);
            __eh34_continue_unwinding(57, 2);
          }
          __eh34_exit_wind_state(57, 2);
          _InterlockedExchange64((volatile __int64 *)(v76 + 54320), *(__int64 *)&v123);
          v220 = v226;
          if ( v129 <= 9 && sub_1801A80E0(a1: &v220, a2: "controlSource") < 1.5 )
          {
            v284[0] = "azimuth";
            v284[1] = "manualAzimuth";
            v284[2] = "elevation";
            v284[3] = "manualElevation";
            v284[4] = "sourceDistance";
            v284[5] = "manualDistance";
            v124 = v284;
            do
            {
              v125 = *v124;
              v264[0] = v124[1];
              sub_18002FF20(a1: &v223, a2: v264[0]);
              v126 = sub_1801440B0(a1: v226, a2: &v223);
              sub_180032FC0(a1: &v223);
              if ( v126 != 0 )
              {
                sub_180032530(a1: v268, a2: v125);
                __eh34_enter_wind_state(2, 57);
                sub_18002FF20(a1: v258, a2: "id");
                __eh34_enter_wind_state(57, 59);
                v127 = sub_180143A60(a1: v226, a2: v227, a3: v258, a4: v268);
                __wind
                {
                  sub_18002FF20(a1: &X, a2: v264[0]);
                  __wind
                  {
                    v128 = sub_180143F20(a1: v226, a2: &X);
                    sub_18002FF20(a1: v266, a2: "value");
                    __wind
                    {
                      sub_180145990(a1: v127, a2: v266, a3: v128, a4: 0);
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: v266);
                    }
                    sub_180032FC0(a1: v266);
                    sub_180032FC0(a1: &X);
                    sub_1801420C0(a1: v227);
                    sub_180032FC0(a1: v258);
                    sub_180033B40(a1: v268);
                  }
                  __unwind
                  {
                    sub_180032FC0(a1: &X);
                  }
                }
                __unwind
                {
                  sub_1801420C0(a1: v227);
                }
                if ( __eh34_unwind(59) )
                {
unwind_state_59:
                  sub_180032FC0(a1: v258);
                  __eh34_continue_unwinding(59, 57);
                }
                __eh34_exit_wind_state(59, 57);
                if ( __eh34_unwind(57) )
                  goto unwind_state_57;
                __eh34_exit_wind_state(57, 2);
              }
              v124 += 2;
            }
            while ( v124 != &v285 );
            *(float *)&v129 = v222;
          }
          v130 = sub_1801A80E0(a1: &v220, a2: "azimuth");
          v131 = sub_1801A80E0(a1: &v220, a2: "elevation");
          X = sub_1801A80E0(a1: &v220, a2: "sourceDistance");
          if ( fdclass(X: v130) > 0 )
            v130 = 0.0;
          v132 = remainderf(X: v130, Y: 360.0) * 0.017453292;
          v222 = 90.0;
          v237[0] = -1028390912;
          v245 = v131;
          v133 = fdclass(X: v131);
          v134 = &v245;
          if ( v133 > 0 )
            v134 = (float *)v237;
          v135 = (float *)v237;
          if ( *v134 >= -90.0 )
            v135 = v134;
          v136 = &v222;
          if ( *v134 <= 90.0 )
            v136 = v135;
          v137 = *v136 * 0.017453292;
          v138 = cosf(X: v137);
          v139 = sinf(X: v132) * v138;
          v140 = sinf(X: v137);
          v141 = (float)-cosf(X: v132) * v138;
          LODWORD(v259) = 981668463;
          v142 = _mm_load_si128((const __m128i *)&xmmword_18042DF50).m128i_i32[0];
          HIDWORD(v259) = LODWORD(v139) & v142;
          v260 = LODWORD(v140) & v142;
          v261 = LODWORD(v141) & v142;
          v222 = fminf(50.0 / *(float *)sub_18040CFE0(a1: &v259, a2: v262, a3: 0), 86.610001);
          v251[2] = X;
          v237[2] = 0;
          fdclass(X: *(float *)&X);
          sub_1800324F0(a1: v268);
          __eh34_enter_wind_state(2, 57);
          sub_18002FF20(a1: v258, a2: "motionReferenceX");
          __eh34_enter_wind_state(57, 59);
          v143 = sub_180143E70(a1: v226, a2: v263, a3: v258, a4: v268);
          v222 = 50.0;
          v238 = -1035468800;
          v144 = sub_180034420(a1: v143);
          v247 = LODWORD(v144);
          v145 = fdclass(X: *(float *)&v144);
          v146 = (float *)&v247;
          if ( v145 > 0 )
            v146 = (float *)&v238;
          v147 = &v238;
          if ( *v146 >= -50.0 )
            v147 = (int *)v146;
          v148 = (__int32 *)&v222;
          if ( *v146 <= 50.0 )
            v148 = v147;
          _InterlockedExchange((volatile __int32 *)(v76 + 54336), *v148);
          sub_180033B40(a1: v263);
          if ( __eh34_unwind(59) )
            goto unwind_state_59;
          __eh34_exit_wind_state(59, 57);
          sub_180032FC0(a1: v258);
          sub_180033B40(a1: v268);
          sub_1800324F0(a1: v269);
          if ( __eh34_unwind(57) )
            goto unwind_state_57;
          __eh34_exit_wind_state(57, 2);
          __eh34_enter_wind_state(2, 55);
          sub_18002FF20(a1: v258, a2: "motionReferenceY");
          __wind
          {
            v149 = sub_180143E70(a1: v226, a2: v263, a3: v258, a4: v269);
            v222 = 50.0;
            v239 = -1035468800;
            v150 = sub_180034420(a1: v149);
            v248 = LODWORD(v150);
            v151 = fdclass(X: *(float *)&v150);
            v152 = (float *)&v248;
            if ( v151 > 0 )
              v152 = (float *)&v239;
            v153 = &v239;
            if ( *v152 >= -50.0 )
              v153 = (int *)v152;
            v154 = (__int32 *)&v222;
            if ( *v152 <= 50.0 )
              v154 = v153;
            _InterlockedExchange((volatile __int32 *)(v76 + 54340), *v154);
            sub_180033B40(a1: v263);
            sub_180032FC0(a1: v258);
            sub_180033B40(a1: v269);
            sub_1800324F0(a1: v271);
          }
          __unwind
          {
            sub_180032FC0(a1: v258);
          }
          if ( __eh34_unwind(55) )
            goto unwind_state_55;
          __eh34_exit_wind_state(55, 2);
          __eh34_enter_wind_state(2, 51);
          sub_18002FF20(a1: v258, a2: "motionReferenceZ");
          __wind
          {
            v155 = sub_180143E70(a1: v226, a2: v263, a3: v258, a4: v271);
            v222 = 50.0;
            v240 = -1035468800;
            v156 = sub_180034420(a1: v155);
            v249 = LODWORD(v156);
            v157 = fdclass(X: *(float *)&v156);
            v158 = (float *)&v249;
            if ( v157 > 0 )
              v158 = (float *)&v240;
            v159 = &v240;
            if ( *v158 >= -50.0 )
              v159 = (int *)v158;
            v160 = (__int32 *)&v222;
            if ( *v158 <= 50.0 )
              v160 = v159;
            _InterlockedExchange((volatile __int32 *)(v76 + 54344), *v160);
            sub_180033B40(a1: v263);
            sub_180032FC0(a1: v258);
            sub_180033B40(a1: v271);
          }
          __unwind
          {
            sub_180032FC0(a1: v258);
          }
          if ( __eh34_unwind(51) )
            goto unwind_state_51;
          __eh34_exit_wind_state(51, 2);
          if ( v129 > 9 )
          {
            sub_1801A86D0(a1: &v225, a2: "motionEnabled");
            sub_1801A86D0(a1: &v225, a2: "motionModel");
          }
          else
          {
            if ( sub_1801A80E0(a1: &v220, a2: "controlSource") > 0.5 )
              sub_1801A80E0(a1: &v220, a2: "controlSource");
            sub_1801A86D0(a1: &v225, a2: "motionEnabled");
            sub_1801A86D0(a1: &v225, a2: "motionModel");
            if ( sub_1801A80E0(a1: &v220, a2: "orbitCenter") > 0.5 )
            {
              sub_1801A86D0(a1: &v225, a2: "centerX");
              sub_1801A86D0(a1: &v225, a2: "centerY");
              sub_1801A86D0(a1: &v225, a2: "centerZ");
            }
          }
          sub_1801A86D0(a1: &v225, a2: "motionPlayback");
          v161 = sub_18005F1D0(a1: v76);
          v162 = *(_QWORD **)v161;
          v163 = *(_QWORD *)v161 + 8LL * *(int *)(v161 + 12);
          if ( v162 != (_QWORD *)v163 )
          {
            v164 = v225;
            v165 = v162;
            v166 = (_QWORD *)v163;
            while ( 1 )
            {
              v167 = _RTDynamicCast(
                       a1: *v165,
                       a2: 0,
                       a3: &juce::AudioProcessorParameter `RTTI Type Descriptor',
                       a4: &juce::RangedAudioParameter `RTTI Type Descriptor',
                       a5: 0);
              v168 = v167;
              if ( v167 != 0 )
                break;
LABEL_211:
              if ( ++v165 == v166 )
              {
                v79 = v224;
                v76 = v241;
                v182 = v265[0];
                goto LABEL_213;
              }
            }
            sub_18002FAE0(a1: &v220, a2: v167 + 104);
            __wind
            {
              (*(void (__fastcall **)(__int64))(*(_QWORD *)v168 + 24LL))(a1: v168);
              sub_18005D080(a1: v168);
              v169 = sub_180036DE0(a1: &v220);
              sub_180032530(a1: v268, a2: v169);
              __wind
              {
                sub_18002FF20(a1: v258, a2: "id");
                __wind
                {
                  v170 = *(_QWORD *)sub_180143A60(a1: v164, a2: &v259, a3: v258, a4: v268);
                  sub_1801420C0(a1: &v259);
                }
                __unwind
                {
                  sub_180032FC0(a1: v258);
                }
                sub_180032FC0(a1: v258);
                sub_180033B40(a1: v268);
              }
              __unwind
              {
                sub_180033B40(a1: v268);
              }
              if ( v170 == 0 )
              {
                sub_18002FF20(a1: &v223, a2: "PARAM");
                __wind
                {
                  sub_180141C50(a1: &v259, a2: &v223);
                  sub_180032FC0(a1: &v223);
                }
                __unwind
                {
                  sub_180032FC0(a1: &v223);
                }
                __wind
                {
                  sub_180032530(a1: v269, a2: v169);
                  __wind
                  {
                    sub_18002FF20(a1: v266, a2: "id");
                    __wind
                    {
                      sub_180145990(a1: &v259, a2: v266, a3: v269, a4: 0);
                      sub_180032FC0(a1: v266);
                      sub_180033B40(a1: v269);
                      sub_1800324F0(a1: v271);
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: v266);
                    }
                  }
                  __unwind
                  {
                    sub_180033B40(a1: v269);
                  }
                  __wind
                  {
                    sub_18002FF20(a1: &v225, a2: "value");
                    __wind
                    {
                      sub_180145990(a1: &v259, a2: &v225, a3: v271, a4: 0);
                      sub_180032FC0(a1: &v225);
                      sub_180033B40(a1: v271);
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: &v225);
                    }
                  }
                  __unwind
                  {
                    sub_180033B40(a1: v271);
                  }
                  sub_180142E10(a1: v164, a2: &v259, a3: 0);
                  sub_1801420C0(a1: &v259);
                }
                __unwind
                {
                  sub_1801420C0(a1: &v259);
                }
              }
              sub_1800324A0(a1: v267, a2: &v220);
              __wind
              {
                sub_18002FF20(a1: &v222, a2: "id");
                __wind
                {
                  sub_180143A60(a1: v226, a2: v227, a3: &v222, a4: v267);
                  sub_180032FC0(a1: &v222);
                  sub_180033B40(a1: v267);
                }
                __unwind
                {
                  sub_180032FC0(a1: &v222);
                }
              }
              __unwind
              {
                sub_180033B40(a1: v267);
              }
              __wind
              {
                sub_18002FF20(a1: &X, a2: "value");
                v171 = sub_180143F20(a1: v227, a2: &X);
                v172 = sub_180034420(a1: v171);
                v173 = *(float *)&v172;
                sub_180032FC0(a1: &X);
                v174 = (*(__int64 (__fastcall **)(__int64))(*(_QWORD *)v168 + 144LL))(a1: v168);
                v270[0] = v174;
                v272 = *(float *)v174;
                v273 = *(float *)(v174 + 4);
                v274 = *(_DWORD *)(v174 + 8);
                v275 = *(_DWORD *)(v174 + 12);
                v276 = *(_BYTE *)(v174 + 16);
                v259 = v277;
                v278 = nullptr;
                __wind
                {
                  v175 = *(__int64 (__fastcall ****)(_QWORD, _BYTE *))(v174 + 80);
                  if ( v175 != nullptr )
                    v278 = (_BYTE *)(**v175)(a1: v175, a2: v277);
                }
                __unwind
                {
                  sub_18001ACE0(a1: v259);
                }
                __wind
                {
                  v259 = v279;
                  v176 = nullptr;
                  v280 = nullptr;
                  v177 = *(__int64 (__fastcall ****)(_QWORD, _BYTE *))(v174 + 144);
                  if ( v177 != nullptr )
                  {
                    __wind
                    {
                      v176 = (_BYTE *)(**v177)(a1: v177, a2: v279);
                      v280 = v176;
                    }
                    __unwind
                    {
                      sub_18001ACE0(a1: v259);
                    }
                  }
                  __wind
                  {
                    __wind
                    {
                      v259 = v281;
                      v178 = nullptr;
                      v282 = nullptr;
                      v179 = *(__int64 (__fastcall ****)(_QWORD, _BYTE *))(v270[0] + 208LL);
                      if ( v179 != nullptr )
                      {
                        v178 = (_BYTE *)(**v179)(a1: v179, a2: v281);
                        v282 = v178;
                        v176 = v280;
                      }
                    }
                    __unwind
                    {
                      sub_18001ACE0(a1: v259);
                    }
                  }
                  __unwind
                  {
                    sub_18001ACE0(a1: v279);
                  }
                }
                __unwind
                {
                  sub_18001ACE0(a1: v277);
                }
                __wind
                {
                  if ( fdclass(X: v173) > 0 )
                  {
                    (*(void (__fastcall **)(__int64))(*(_QWORD *)v168 + 24LL))(a1: v168);
                    sub_18005D080(a1: v168);
                  }
                  else
                  {
                    v181 = v272;
                    if ( v272 <= v173 )
                      v181 = fminf(v273, v173);
                    if ( v181 == v173 )
                      goto LABEL_398;
                  }
                  sub_1800324F0(a1: v263);
                  __wind
                  {
                    sub_18002FF20(a1: v264, a2: "value");
                    __wind
                    {
                      sub_180145990(a1: v227, a2: v264, a3: v263, a4: 0);
                      sub_180032FC0(a1: v264);
                      sub_180033B40(a1: v263);
                      v178 = v282;
                      v176 = v280;
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: v264);
                    }
                  }
                  __unwind
                  {
                    sub_180033B40(a1: v263);
                  }
                }
                __unwind
                {
                  sub_18005B020(a1: &v272);
                }
              }
              __unwind
              {
                sub_1801420C0(a1: v227);
              }
            }
            __unwind
            {
              sub_180032FC0(a1: &v220);
            }
LABEL_398:
            if ( v178 != nullptr )
            {
              LOBYTE(v180) = v178 != v281;
              (*(void (__fastcall **)(_BYTE *, __int64))(*(_QWORD *)v178 + 32LL))(a1: v178, a2: v180);
              v282 = nullptr;
              v176 = v280;
            }
            if ( v176 != nullptr )
            {
              LOBYTE(v180) = v176 != v279;
              (*(void (__fastcall **)(_BYTE *, __int64))(*(_QWORD *)v176 + 32LL))(a1: v176, a2: v180);
              v280 = nullptr;
            }
            if ( v278 != nullptr )
            {
              LOBYTE(v180) = v278 != v277;
              (*(void (__fastcall **)(_BYTE *, __int64))(*(_QWORD *)v278 + 32LL))(a1: v278, a2: v180);
              v278 = nullptr;
            }
            sub_1801420C0(a1: v227);
            sub_180032FC0(a1: &v220);
            goto LABEL_211;
          }
LABEL_213:
          sub_180032530(a1: v263, a2: "sync");
          __wind
          {
            sub_18002FF20(a1: v264, a2: "id");
            __wind
            {
              sub_180143A60(a1: v226, a2: v256, a3: v264, a4: v263);
              sub_180032FC0(a1: v264);
              sub_180033B40(a1: v263);
              sub_1800324D0(a1: v268, a2: 0);
            }
            __unwind
            {
              sub_180032FC0(a1: v264);
            }
          }
          __unwind
          {
            sub_180033B40(a1: v263);
          }
          __wind
          {
            __wind
            {
              v183 = v79 | 0x1000;
              X = v183;
              sub_18002FF20(a1: &v223, a2: "value");
              __wind
              {
                v184 = v183 | 0x2000;
                X = v184;
                v185 = sub_180143E70(a1: v256, a2: v271, a3: &v223, a4: v268);
                v186 = v184 | 0x4000;
                v187 = sub_180034420(a1: v185);
                if ( *(float *)&v187 > 0.5 )
                  goto LABEL_217;
                sub_180032590(a1: v267, a2: 0);
                __wind
                {
                  __wind
                  {
                    v188 = v186 | 0x8000;
                    X = v188;
                    sub_18002FF20(a1: v258, a2: "syncMigrated");
                    __wind
                    {
                      v189 = v188 | 0x10000;
                      X = v189;
                      v190 = sub_180143E70(a1: v226, a2: v269, a3: v258, a4: v267);
                      v186 = v189 | 0x20000;
                      v191 = sub_180034460(a1: v190);
                    }
                    __unwind
                    {
                      if ( (X & 0x10000) != 0 )
                      {
                        X &= ~0x10000u;
                        sub_180032FC0(a1: v258);
                      }
                    }
                  }
                  __unwind
                  {
                    if ( (X & 0x8000) != 0 )
                    {
                      X &= ~0x8000u;
                      sub_180033B40(a1: v267);
                    }
                  }
                }
                __unwind
                {
                  if ( (X & 0x4000) != 0 )
                  {
                    X &= ~0x4000u;
                    sub_180033B40(a1: v271);
                  }
                }
                if ( v191 != 0 )
LABEL_217:
                  v191 = 1;
                *(_BYTE *)(v76 + 54365) = v191;
                if ( (v186 & 0x20000) != 0 )
                {
                  v186 &= ~0x20000u;
                  sub_180033B40(a1: v269);
                }
                if ( (v186 & 0x10000) != 0 )
                {
                  v186 &= ~0x10000u;
                  sub_180032FC0(a1: v258);
                }
                if ( (v186 & 0x8000) != 0 )
                {
                  v186 &= ~0x8000u;
                  sub_180033B40(a1: v267);
                }
                if ( (v186 & 0x4000) != 0 )
                {
                  v186 &= ~0x4000u;
                  sub_180033B40(a1: v271);
                }
                if ( (v186 & 0x2000) != 0 )
                {
                  v186 &= ~0x2000u;
                  sub_180032FC0(a1: &v223);
                }
                if ( (v186 & 0x1000) != 0 )
                {
                  v186 &= ~0x1000u;
                  sub_180033B40(a1: v268);
                }
              }
              __unwind
              {
                if ( (X & 0x2000) != 0 )
                {
                  X &= ~0x2000u;
                  sub_180032FC0(a1: &v223);
                }
              }
            }
            __unwind
            {
              if ( (X & 0x1000) != 0 )
              {
                X &= ~0x1000u;
                sub_180033B40(a1: v268);
              }
            }
            __eh34_enter_wind_state(92, 98);
            if ( v256[0] != 0 )
            {
              sub_1800324F0(a1: v267);
              sub_18002FF20(a1: v258, a2: "value");
              __eh34_enter_wind_state(98, 99);
              sub_180145990(a1: v256, a2: v258, a3: v267, a4: 0);
              sub_180032FC0(a1: v258);
              sub_180033B40(a1: v267);
              if ( __eh34_unwind(99) )
              {
unwind_state_99:
                sub_180032FC0(a1: v258);
                __eh34_continue_unwinding(99, 98);
              }
              __eh34_exit_wind_state(99, 98);
            }
            sub_180032590(a1: v267, a2: 0);
            sub_18002FF20(a1: v258, a2: "spatialV5");
            __eh34_enter_wind_state(98, 99);
            v192 = sub_180143E70(a1: v226, a2: v269, a3: v258, a4: v267);
            *(_BYTE *)(v76 + 54364) = sub_180034460(a1: v192);
            sub_180033B40(a1: v269);
            sub_180032FC0(a1: v258);
            sub_180033B40(a1: v267);
            if ( __eh34_unwind(99) )
              goto unwind_state_99;
            __eh34_exit_wind_state(99, 98);
            if ( __eh34_unwind(98) )
            {
unwind_state_98:
              sub_180033B40(a1: v267);
              __eh34_continue_unwinding(98, 92);
            }
            __eh34_exit_wind_state(98, 92);
            sub_18034C7C0(a1: v76, a2: v226);
            sub_180032590(a1: v268, a2: 0);
            __wind
            {
              sub_18002FF20(a1: v258, a2: "spatialV4");
              __wind
              {
                v193 = sub_180143E70(a1: v226, a2: v267, a3: v258, a4: v268);
                *(_BYTE *)(v76 + 54363) = sub_180034460(a1: v193);
                sub_180033B40(a1: v267);
                sub_180032FC0(a1: v258);
                sub_180033B40(a1: v268);
              }
              __unwind
              {
                sub_180032FC0(a1: v258);
              }
            }
            __unwind
            {
              sub_180033B40(a1: v268);
            }
            sub_18002FF20(a1: &v223, a2: "dspVersion");
            v194 = v186 | 0x40000;
            if ( (unsigned __int8)sub_1801440B0(a1: v226, a2: &v223) == 0 )
              goto LABEL_236;
            sub_180032590(a1: v267, a2: 0);
            __wind
            {
              __wind
              {
                v195 = v194 | 0x80000;
                X = v195;
                sub_18002FF20(a1: v258, a2: "legacyIntensity");
                __wind
                {
                  v196 = v195 | 0x100000;
                  X = v196;
                  v197 = sub_180143E70(a1: v226, a2: v268, a3: v258, a4: v267);
                  v194 = v196 | 0x200000;
                  v198 = sub_180034460(a1: v197);
                }
                __unwind
                {
                  if ( (X & 0x100000) != 0 )
                  {
                    X &= ~0x100000u;
                    sub_180032FC0(a1: v258);
                  }
                }
              }
              __unwind
              {
                if ( (X & 0x80000) != 0 )
                {
                  X &= ~0x80000u;
                  sub_180033B40(a1: v267);
                }
              }
            }
            __unwind
            {
              if ( (X & 0x40000) != 0 )
              {
                X &= ~0x40000u;
                sub_180032FC0(a1: &v223);
              }
            }
            if ( v198 != 0 )
LABEL_236:
              v198 = 1;
            *(_BYTE *)(v76 + 54361) = v198;
            if ( (v194 & 0x200000) != 0 )
            {
              v194 &= ~0x200000u;
              sub_180033B40(a1: v268);
            }
            if ( (v194 & 0x100000) != 0 )
            {
              v194 &= ~0x100000u;
              sub_180032FC0(a1: v258);
            }
            if ( (v194 & 0x80000) != 0 )
            {
              v194 &= ~0x80000u;
              sub_180033B40(a1: v267);
            }
            if ( (v194 & 0x40000) != 0 )
              sub_180032FC0(a1: &v223);
            sub_180032530(a1: v267, a2: "zh");
            __eh34_enter_wind_state(92, 98);
            sub_18002FF20(a1: v258, a2: "language");
            __eh34_enter_wind_state(98, 99);
            v199 = sub_180143E70(a1: v226, a2: v268, a3: v258, a4: v267);
            __wind
            {
              v200 = sub_1800343D0(a1: v199, a2: v265);
              *(_BYTE *)(v76 + 54362) = sub_1800341A0(a1: v200, a2: "en");
              sub_180032FC0(a1: v265);
              sub_180033B40(a1: v268);
              sub_180032FC0(a1: v258);
              sub_180033B40(a1: v267);
            }
            __unwind
            {
              sub_180033B40(a1: v268);
            }
            if ( __eh34_unwind(99) )
              goto unwind_state_99;
            __eh34_exit_wind_state(99, 98);
            if ( __eh34_unwind(98) )
              goto unwind_state_98;
            __eh34_exit_wind_state(98, 92);
            sub_1801A4F70(a1: v182, a2: v226);
            v201 = (int)sub_1801AB980(a1: v76, a2: "motionEnabled");
            v202 = _InterlockedExchangeAdd((volatile signed __int32 *)(v76 + 52848), 1u);
            v203 = v202 + 1;
            v204 = v202 % 0xAuLL;
            v205 = 5 * v204;
            v206 = (unsigned int)_InterlockedExchange((volatile __int32 *)(v76 + 40 * v204 + 52448), 1);
            if ( (_DWORD)v206 == 0 )
            {
              *(_DWORD *)(v76 + 40 * v204 + 52452) = v203;
              *(_DWORD *)(v76 + 40 * v204 + 52456) = sub_18003E830();
              *(_QWORD *)(v76 + 8 * v205 + 52464) = "motionEnabled";
              *(_QWORD *)(v76 + 8 * v205 + 52472) = "setStateInformation";
              *(_DWORD *)(v76 + 8 * v205 + 52480) = v201;
              *(_DWORD *)(v76 + 8 * v205 + 52448) = 0;
            }
            sub_180356570(a1: v76, a2: v226, a3: v206, a4: v203);
            v207 = *(_QWORD *)(v76 + 1960);
            v208 = *(_QWORD *)(v76 + 1952);
            if ( v208 != v207 )
            {
              do
              {
                sub_180032FC0(a1: v208);
                v208 += 1264;
              }
              while ( v208 != v207 );
              *(_QWORD *)(v76 + 1960) = *(_QWORD *)(v76 + 1952);
            }
            v209 = *(_QWORD *)(v76 + 1984);
            v210 = *(_QWORD *)(v76 + 1976);
            if ( v210 != v209 )
            {
              do
              {
                sub_180032FC0(a1: v210);
                v210 += 1264;
              }
              while ( v210 != v209 );
              *(_QWORD *)(v76 + 1984) = *(_QWORD *)(v76 + 1976);
            }
            *(_DWORD *)(v76 + 3264) = 0;
            *(_BYTE *)(v76 + 1896) = 0;
            v211 = *(_QWORD *)(v76 + 1912);
            v212 = *(_QWORD *)(v76 + 1904);
            if ( v212 != v211 )
            {
              do
              {
                sub_180032FC0(a1: v212);
                v212 += 1264;
              }
              while ( v212 != v211 );
              *(_QWORD *)(v76 + 1912) = *(_QWORD *)(v76 + 1904);
            }
            v213 = *(_QWORD *)(v76 + 1936);
            v214 = *(_QWORD *)(v76 + 1928);
            if ( v214 != v213 )
            {
              do
              {
                sub_180032FC0(a1: v214);
                v214 += 1264;
              }
              while ( v214 != v213 );
              *(_QWORD *)(v76 + 1936) = *(_QWORD *)(v76 + 1928);
            }
            v215 = 0;
            v216 = (__int32 **)(v76 + 54448);
            do
            {
              _InterlockedExchange((volatile __int32 *)(v76 + v215 + 54640), **v216++);
              v215 += 4LL;
            }
            while ( v215 < 0x60 );
            v217 = (__int32 **)(v76 + 54736);
            do
            {
              _InterlockedExchange((volatile __int32 *)(v76 + v67 + 54824), **v217++);
              v67 += 4LL;
            }
            while ( v67 < 0x2C );
            sub_18034B790(a1: v76, a2: v217, a3: v216);
          }
          __unwind
          {
            sub_1801420C0(a1: v256);
          }
          sub_1801420C0(a1: v256);
          sub_1801420C0(a1: v226);
          if ( (*(_DWORD *)(v76 + 52440))-- == 1 )
            _InterlockedIncrement((volatile signed __int32 *)(v76 + 52864));
          LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(v76 + 52392));
        }
        __unwind
        {
          sub_1801420C0(a1: v226);
        }
      }
      __unwind
      {
        sub_1801A7D30(a1: &v257);
      }
    }
    else
    {
      sub_1801A94C0(a1);
      *(_BYTE *)(a1 + 59302) = 1;
      *(_BYTE *)(a1 + 59301) = 1;
    }
    v219 = Block;
    if ( Block != nullptr )
    {
      sub_180033A90(a1: Block);
      j_j_free_0(Block: v219);
    }
  }
  __unwind
  {
    sub_180032CC0(a1: &Block);
  }
}
```
