# `write_MOTION_PATH`

- **地址**：`0x18034f200`
- **大小**：3717 字节
- **模块**：preset

**地址**：`0x18034f200`  
**范围**：`0x18034f200` – `0x180350085`（3717 字节）  
**伪代码行数**：593  
**模块**：`preset`  
**说明**：写 MOTION_PATH 子树（593 行）


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_18034F200(__int64 a1, __int64 *a2)
{
  float v4; // eax
  struct _RTL_CRITICAL_SECTION *v5; // xmm0_8
  int v6; // edx
  float v7; // ecx
  __int64 v8; // rax
  char v9; // r15
  float v10; // xmm12_4
  __m128 v11; // xmm6
  __m128 v12; // xmm7
  float v13; // xmm8_4
  double v14; // xmm0_8
  double *v15; // rcx
  double *v16; // rax
  double v17; // xmm2_8
  int v18; // ecx
  int v19; // r8d
  _QWORD *v20; // rdx
  struct _RTL_CRITICAL_SECTION *v21; // xmm11_8
  __m128 *v22; // rax
  __m128 *v23; // rcx
  __int64 v24; // rsi
  __int64 i; // rdx
  __m128 *v26; // rcx
  __m128 *v27; // rax
  __int64 v28; // rax
  struct _RTL_CRITICAL_SECTION *v29; // xmm9_8
  float v30; // xmm13_4
  double v31; // xmm0_8
  __int64 *v32; // rcx
  double *v33; // rax
  __int64 j; // rbx
  void *v35; // r8
  __m128 *v36; // rbx
  __int64 k; // rsi
  __m128 v38; // xmm6
  __int64 result; // rax
  __int64 v40; // [rsp+38h] [rbp-D0h] BYREF
  __int64 v41; // [rsp+40h] [rbp-C8h] BYREF
  __int64 v42; // [rsp+48h] [rbp-C0h] BYREF
  int Block; // [rsp+50h] [rbp-B8h] BYREF
  void *Block_8[2]; // [rsp+58h] [rbp-B0h] BYREF
  void *v45; // [rsp+68h] [rbp-A0h]
  __int64 v46[4]; // [rsp+70h] [rbp-98h] BYREF
  void *v47[4]; // [rsp+90h] [rbp-78h] BYREF
  __int64 v48; // [rsp+B0h] [rbp-58h] BYREF
  double v49; // [rsp+B8h] [rbp-50h] BYREF
  __int64 v50; // [rsp+C0h] [rbp-48h] BYREF
  _QWORD v51[7]; // [rsp+C8h] [rbp-40h]
  _QWORD v52[5]; // [rsp+100h] [rbp-8h] BYREF
  _BYTE v53[1024]; // [rsp+128h] [rbp+20h] BYREF
  int v54; // [rsp+528h] [rbp+420h]
  __int128 v55[65]; // [rsp+538h] [rbp+430h] BYREF
  __int64 v56; // [rsp+948h] [rbp+840h] BYREF
  float v57; // [rsp+950h] [rbp+848h]
  _QWORD v58[2]; // [rsp+958h] [rbp+850h] BYREF
  __int64 v59; // [rsp+968h] [rbp+860h]
  float v60; // [rsp+970h] [rbp+868h]
  char v61[16]; // [rsp+978h] [rbp+870h] BYREF
  _BYTE v62[16]; // [rsp+988h] [rbp+880h] BYREF
  _BYTE v63[16]; // [rsp+998h] [rbp+890h] BYREF
  _BYTE v64[16]; // [rsp+9A8h] [rbp+8A0h] BYREF
  __m128 v65[65]; // [rsp+9B8h] [rbp+8B0h] BYREF

  sub_18002FF20(a1: (char *)&v42, a2: "MOTION_PATH");
  __wind
  {
    sub_180143790(a1: a2, a2: v52, a3: &v42);
    sub_180032FC0(a1: &v42);
  }
  __unwind
  {
    sub_180032FC0(a1: &v42);
  }
  __wind
  {
    if ( v52[0] != 0 )
      sub_180144F10(a1: a2, a2: v52, a3: 0);
    sub_18034C610(a1, a2: v53);
    if ( *(_BYTE *)(a1 + 57080) != 0 )
    {
      v4 = *(float *)(a1 + 57072);
      v5 = (struct _RTL_CRITICAL_SECTION *)_mm_unpacklo_ps(
                                             (__m128)_mm_cvtsi32_si128(*(_DWORD *)(a1 + 57064)),
                                             (__m128)_mm_cvtsi32_si128(*(_DWORD *)(a1 + 57068))).m128_u64[0];
    }
    else
    {
      v6 = **(_DWORD **)(a1 + 4808);
      v7 = **(float **)(a1 + 4816);
      LODWORD(v56) = **(_DWORD **)(a1 + 4800);
      HIDWORD(v56) = v6;
      v57 = v7;
      v8 = sub_1801A8C70(a1: v61, a2: &v56);
      v5 = *(struct _RTL_CRITICAL_SECTION **)v8;
      v4 = *(float *)(v8 + 8);
    }
    v56 = (__int64)v5;
    v57 = v4;
    v9 = *(_BYTE *)(a1 + 57080);
    v10 = *(float *)(a1 + 57076);
    if ( *(_BYTE *)(a1 + 58208) != 0 )
    {
      *(_OWORD *)Block_8 = 0;
      v45 = nullptr;
      v56 = a1 + 54952;
      EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 54952));
      __wind
      {
        __wind
        {
          if ( Block_8 != (void **)(a1 + 58128) )
            sub_18034BEB0(
              a1: Block_8,
              a2: *(_QWORD *)(a1 + 58128),
              a3: (*(_QWORD *)(a1 + 58136) - *(_QWORD *)(a1 + 58128)) / 24LL);
          v11 = (__m128)_mm_cvtsi32_si128(*(_DWORD *)(a1 + 58212));
          v12 = (__m128)_mm_cvtsi32_si128(*(_DWORD *)(a1 + 58216));
          v13 = *(float *)(a1 + 58220);
          LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 54952));
          v50 = 0x405E000000000000LL;
          v48 = 0;
          v14 = *(double *)(a1 + 58192) - *(double *)(a1 + 58168);
          v49 = v14;
          v15 = (double *)&v48;
          if ( v14 >= 0.0 )
            v15 = &v49;
          v16 = (double *)&v50;
          if ( v14 <= 120.0 )
            v16 = v15;
        }
        __unwind
        {
          sub_18001A830(a1: (LPCRITICAL_SECTION *)&v56);
        }
        v17 = *v16;
        v18 = *(_DWORD *)(a1 + 58216);
        v19 = *(_DWORD *)(a1 + 58220);
        v20 = Block_8[1];
        if ( Block_8[0] != Block_8[1] && v17 > *((double *)Block_8[1] - 1) + 0.00001 )
        {
          LODWORD(v58[0]) = *(_DWORD *)(a1 + 58212);
          HIDWORD(v58[0]) = v18;
          LODWORD(v58[1]) = v19;
          v59 = *(_QWORD *)&v17;
          if ( Block_8[1] == v45 )
          {
            sub_180064B60(a1: (const void **)Block_8, a2: (_BYTE *)Block_8[1], a3: (__int64)v58);
          }
          else
          {
            *(_OWORD *)Block_8[1] = *(_OWORD *)v58;
            v20[2] = v59;
            Block_8[1] = (char *)Block_8[1] + 24;
          }
        }
        Block = 0;
        v21 = (struct _RTL_CRITICAL_SECTION *)_mm_unpacklo_ps(v11, v12).m128_u64[0];
        v56 = (__int64)v21;
        v57 = v13;
        v22 = (__m128 *)sub_180406AA0(a1: v55, a2: (__int64 *)Block_8, a3: &v56, a4: 0.050000001, a5: (float *)&Block);
        v23 = v65;
        v24 = 8;
        for ( i = 8; i != 0; --i )
        {
          *v23 = *v22;
          v23[1] = v22[1];
          v23[2] = v22[2];
          v23[3] = v22[3];
          v23[4] = v22[4];
          v23[5] = v22[5];
          v23[6] = v22[6];
          v23 += 8;
          v23[-1] = v22[7];
          v22 += 8;
        }
        v23->m128_u64[0] = v22->m128_u64[0];
        if ( sub_180407140(a1: v65) )
        {
          v26 = (__m128 *)v53;
          v27 = v65;
          do
          {
            *v26 = *v27;
            v26[1] = v27[1];
            v26[2] = v27[2];
            v26[3] = v27[3];
            v26[4] = v27[4];
            v26[5] = v27[5];
            v26[6] = v27[6];
            v26 += 8;
            v26[-1] = v27[7];
            v27 += 8;
            --v24;
          }
          while ( v24 != 0 );
          v26->m128_u64[0] = v27->m128_u64[0];
          v9 = 1;
          v10 = *(float *)(a1 + 58228);
          sub_1800324F0(a1: (__int64)&v56, a2: 0.0);
          __eh34_enter_wind_state(3, 5);
          sub_18002FF20(a1: (char *)&v40, a2: "motionEditX");
          __eh34_enter_wind_state(5, 6);
          sub_180145990(a1: a2, a2: (int)&v40, a3: (int)&v56, a4: 0);
          if ( __eh34_unwind(6) )
          {
unwind_state_6:
            sub_180032FC0(a1: &v40);
            __eh34_continue_unwinding(6, 5);
          }
          __eh34_exit_wind_state(6, 5);
          sub_180032FC0(a1: &v40);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: 0.0);
          sub_18002FF20(a1: (char *)&v40, a2: "motionEditY");
          __eh34_enter_wind_state(5, 6);
          sub_180145990(a1: a2, a2: (int)&v40, a3: (int)&v56, a4: 0);
          __eh34_exit_wind_state(6, 5);
          sub_180032FC0(a1: &v40);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: 0.0);
          sub_18002FF20(a1: (char *)&v40, a2: "motionEditZ");
          __eh34_enter_wind_state(5, 6);
          sub_180145990(a1: a2, a2: (int)&v40, a3: (int)&v56, a4: 0);
          __eh34_exit_wind_state(6, 5);
          sub_180032FC0(a1: &v40);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: v11.m128_f32[0]);
          sub_18002FF20(a1: (char *)&v40, a2: "motionReferenceX");
          __eh34_enter_wind_state(5, 6);
          sub_180145990(a1: a2, a2: (int)&v40, a3: (int)&v56, a4: 0);
          __eh34_exit_wind_state(6, 5);
          sub_180032FC0(a1: &v40);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: v12.m128_f32[0]);
          sub_18002FF20(a1: (char *)&v40, a2: "motionReferenceY");
          __eh34_enter_wind_state(5, 6);
          sub_180145990(a1: a2, a2: (int)&v40, a3: (int)&v56, a4: 0);
          __eh34_exit_wind_state(6, 5);
          sub_180032FC0(a1: &v40);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: v13);
          sub_18002FF20(a1: (char *)&v40, a2: "motionReferenceZ");
          __eh34_enter_wind_state(5, 6);
          sub_180145990(a1: a2, a2: (int)&v40, a3: (int)&v56, a4: 0);
          if ( __eh34_unwind(6) )
            goto unwind_state_6;
          __eh34_exit_wind_state(6, 5);
          sub_180032FC0(a1: &v40);
          sub_180033B40(a1: (__int64)&v56);
          v56 = (__int64)v21;
          v57 = v13;
          v28 = sub_1801B07A0(a1: v61, a2: &v56);
          v29 = *(struct _RTL_CRITICAL_SECTION **)v28;
          v51[0] = "azimuth";
          v51[1] = "elevation";
          v51[2] = "sourceDistance";
          v51[3] = "controlSource";
          v51[4] = "motionPaused";
          v51[5] = "pathMode";
          v51[6] = "duration";
          v56 = (__int64)v29;
          v58[0] = v29;
          v30 = *(float *)(v28 + 8);
          v58[1] = LODWORD(v30) | 0x3F80000000000000LL;
          v59 = 0x3F8000003F800000LL;
          *(_QWORD *)v61 = 0x405E000000000000LL;
          v56 = 0x3FC0000000000000LL;
          v31 = *((double *)Block_8[1] - 1);
          v32 = &v56;
          if ( v31 >= 0.125 )
            v32 = (__int64 *)((char *)Block_8[1] - 8);
          v33 = (double *)v61;
          if ( v31 <= 120.0 )
            v33 = (double *)v32;
          v60 = *v33;
          for ( j = 0; j < 7; ++j )
          {
            if ( __eh34_unwind(5) )
            {
unwind_state_5:
              sub_180033B40(a1: (__int64)&v56);
              __eh34_continue_unwinding(5, 3);
            }
            __eh34_exit_wind_state(5, 3);
            sub_180032530(a1: &v56, a2: (unsigned __int8 *)v51[j]);
            __eh34_enter_wind_state(3, 5);
            sub_18002FF20(a1: (char *)&v40, a2: "id");
            __eh34_enter_wind_state(5, 6);
            sub_180143A60(a1: a2, a2: v47, a3: (__int64)&v40, a4: (__int64)&v56);
            sub_180032FC0(a1: &v40);
            sub_180033B40(a1: (__int64)&v56);
            if ( __eh34_unwind(6) )
              goto unwind_state_6;
            __eh34_exit_wind_state(6, 5);
            if ( __eh34_unwind(5) )
              goto unwind_state_5;
            __eh34_exit_wind_state(5, 3);
            __wind
            {
              __wind
              {
                if ( v47[0] != nullptr )
                {
                  sub_1800324F0(a1: (__int64)v61, a2: *((float *)v58 + j));
                  sub_18002FF20(a1: (char *)&v41, a2: "value");
                  __wind
                  {
                    sub_180145990(a1: (__int64 *)v47, a2: (int)&v41, a3: (int)v61, a4: 0);
                    sub_180032FC0(a1: &v41);
                    sub_180033B40(a1: (__int64)v61);
                  }
                  __unwind
                  {
                    sub_180032FC0(a1: &v41);
                  }
                }
              }
              __unwind
              {
                sub_180033B40(a1: (__int64)v61);
              }
            }
            __unwind
            {
              sub_1801420C0(a1: v47);
            }
            __eh34_enter_wind_state(3, 5);
            sub_1801420C0(a1: v47);
          }
          sub_1800324F0(a1: (__int64)&v56, a2: *(float *)&v29);
          sub_18002FF20(a1: (char *)&v41, a2: "manualAzimuth");
          __eh34_enter_wind_state(5, 12);
          sub_180145990(a1: a2, a2: (int)&v41, a3: (int)&v56, a4: 0);
          sub_180032FC0(a1: &v41);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: *((float *)&v29 + 1));
          if ( __eh34_unwind(12) )
          {
unwind_state_12:
            sub_180032FC0(a1: &v41);
            __eh34_continue_unwinding(12, 5);
          }
          __eh34_exit_wind_state(12, 5);
          sub_18002FF20(a1: (char *)&v41, a2: "manualElevation");
          __eh34_enter_wind_state(5, 12);
          sub_180145990(a1: a2, a2: (int)&v41, a3: (int)&v56, a4: 0);
          sub_180032FC0(a1: &v41);
          sub_180033B40(a1: (__int64)&v56);
          sub_1800324F0(a1: (__int64)&v56, a2: v30);
          if ( __eh34_unwind(12) )
            goto unwind_state_12;
          __eh34_exit_wind_state(12, 5);
          sub_18002FF20(a1: (char *)&v41, a2: "manualDistance");
          __eh34_enter_wind_state(5, 12);
          sub_180145990(a1: a2, a2: (int)&v41, a3: (int)&v56, a4: 0);
          sub_180032FC0(a1: &v41);
          sub_180033B40(a1: (__int64)&v56);
          if ( __eh34_unwind(12) )
            goto unwind_state_12;
          __eh34_exit_wind_state(12, 5);
          if ( __eh34_unwind(5) )
            goto unwind_state_5;
          __eh34_exit_wind_state(5, 3);
        }
      }
      __unwind
      {
        sub_1800BA970(a1: Block_8);
      }
      v35 = Block_8[0];
      if ( Block_8[0] != nullptr )
      {
        if ( (unsigned __int64)(24 * ((signed __int64)((__int64)v45 - (unsigned __int64)Block_8[0]) / 24)) >= 0x1000 )
        {
          v35 = *((void **)Block_8[0] - 1);
          if ( (unsigned __int64)((char *)Block_8[0] - (char *)v35 - 8) > 0x1F )
            invoke_watson(Expression: nullptr, FunctionName: nullptr, FileName: nullptr, LineNo: 0, Reserved: 0);
        }
        j_j_free_0(Block: v35);
      }
    }
    else
    {
      v13 = v57;
      v12.m128_i32[0] = HIDWORD(v56);
      v11.m128_i32[0] = v56;
    }
    sub_18002FF20(a1: (char *)&v41, a2: "MOTION_PATH");
    __wind
    {
      sub_180141C50(a1: v46, a2: &v41);
      sub_180032FC0(a1: &v41);
      sub_1800324D0(a1: &v56, a2: 2);
    }
    __unwind
    {
      sub_180032FC0(a1: &v41);
    }
    __wind
    {
      __eh34_enter_wind_state(15, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "schema");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      if ( __eh34_unwind(17) )
      {
unwind_state_17:
        sub_180032FC0(a1: &v40);
        __eh34_continue_unwinding(17, 16);
      }
      __eh34_exit_wind_state(17, 16);
      if ( __eh34_unwind(16) )
      {
unwind_state_16:
        sub_180033B40(a1: (__int64)&v56);
        __eh34_continue_unwinding(16, 15);
      }
      __eh34_exit_wind_state(16, 15);
      sub_180032530(a1: &v56, a2: "offset-from-path-origin");
      __eh34_enter_wind_state(15, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "coordinateSpace");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      sub_180032590(a1: &v56, a2: v9);
      if ( __eh34_unwind(17) )
        goto unwind_state_17;
      __eh34_exit_wind_state(17, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "fixedOrigin");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      sub_1800324F0(a1: (__int64)&v56, a2: v11.m128_f32[0]);
      __eh34_exit_wind_state(17, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "originX");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      sub_1800324F0(a1: (__int64)&v56, a2: v12.m128_f32[0]);
      __eh34_exit_wind_state(17, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "originY");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      sub_1800324F0(a1: (__int64)&v56, a2: v13);
      __eh34_exit_wind_state(17, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "originZ");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      sub_1800324F0(a1: (__int64)&v56, a2: v10);
      if ( __eh34_unwind(17) )
        goto unwind_state_17;
      __eh34_exit_wind_state(17, 16);
      sub_18002FF20(a1: (char *)&v40, a2: "gainReference");
      __eh34_enter_wind_state(16, 17);
      sub_180145990(a1: v46, a2: (int)&v40, a3: (int)&v56, a4: 0);
      sub_180032FC0(a1: &v40);
      sub_180033B40(a1: (__int64)&v56);
      if ( __eh34_unwind(17) )
        goto unwind_state_17;
      __eh34_exit_wind_state(17, 16);
      if ( __eh34_unwind(16) )
        goto unwind_state_16;
      __eh34_exit_wind_state(16, 15);
      if ( v54 > 0 )
      {
        v36 = (__m128 *)v53;
        for ( k = (unsigned int)v54; k != 0; --k )
        {
          v38 = *v36;
          sub_18002FF20(a1: (char *)&v40, a2: "NODE");
          __wind
          {
            sub_180141C50(a1: v47, a2: &v40);
            sub_180032FC0(a1: &v40);
            sub_1800324F0(a1: (__int64)v62, a2: v38.m128_f32[0]);
          }
          __unwind
          {
            sub_180032FC0(a1: &v40);
          }
          __wind
          {
            __wind
            {
              sub_18002FF20(a1: (char *)&v42, a2: "x");
              __wind
              {
                sub_180145990(a1: (__int64 *)v47, a2: (int)&v42, a3: (int)v62, a4: 0);
                sub_180032FC0(a1: &v42);
                sub_180033B40(a1: (__int64)v62);
                sub_1800324F0(a1: (__int64)v63, a2: _mm_shuffle_ps(v38, v38, 85).m128_f32[0]);
              }
              __unwind
              {
                sub_180032FC0(a1: &v42);
              }
            }
            __unwind
            {
              sub_180033B40(a1: (__int64)v62);
            }
            __wind
            {
              sub_18002FF20(a1: (char *)&Block, a2: "y");
              __wind
              {
                sub_180145990(a1: (__int64 *)v47, a2: (int)&Block, a3: (int)v63, a4: 0);
                sub_180032FC0(a1: &Block);
                sub_180033B40(a1: (__int64)v63);
                sub_1800324F0(a1: (__int64)v64, a2: _mm_shuffle_ps(v38, v38, 170).m128_f32[0]);
              }
              __unwind
              {
                sub_180032FC0(a1: &Block);
              }
            }
            __unwind
            {
              sub_180033B40(a1: (__int64)v63);
            }
            __wind
            {
              sub_18002FF20(a1: v61, a2: "z");
              __wind
              {
                sub_180145990(a1: (__int64 *)v47, a2: (int)v61, a3: (int)v64, a4: 0);
                sub_180032FC0(a1: v61);
                sub_180033B40(a1: (__int64)v64);
                sub_1800324F0(a1: (__int64)v58, a2: _mm_shuffle_ps(v38, v38, 255).m128_f32[0]);
              }
              __unwind
              {
                sub_180032FC0(a1: v61);
              }
            }
            __unwind
            {
              sub_180033B40(a1: (__int64)v64);
            }
            __wind
            {
              sub_18002FF20(a1: (char *)&v56, a2: "time");
              __wind
              {
                sub_180145990(a1: (__int64 *)v47, a2: (int)&v56, a3: (int)v58, a4: 0);
                sub_180032FC0(a1: &v56);
                sub_180033B40(a1: (__int64)v58);
              }
              __unwind
              {
                sub_180032FC0(a1: &v56);
              }
            }
            __unwind
            {
              sub_180033B40(a1: (__int64)v58);
            }
            sub_180142E10(a1: v46, a2: v47, a3: 0);
            sub_1801420C0(a1: v47);
          }
          __unwind
          {
            sub_1801420C0(a1: v47);
          }
          ++v36;
        }
      }
      sub_180142E10(a1: a2, a2: v46, a3: 0);
      sub_1801420C0(a1: v46);
      result = sub_1801420C0(a1: v52);
    }
    __unwind
    {
      sub_1801420C0(a1: v46);
    }
  }
  __unwind
  {
    sub_1801420C0(a1: v52);
  }
  return result;
}
```
