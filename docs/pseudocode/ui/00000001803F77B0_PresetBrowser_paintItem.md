# `PresetBrowser_paintItem`

- **地址**：`0x1803f77b0`
- **大小**：2204 字节
- **模块**：ui

**地址**：`0x1803f77b0`  
**范围**：`0x1803f77b0` – `0x1803f804c`（2204 字节）  
**伪代码行数**：302  
**模块**：`ui`  
**说明**：paintListBoxItem


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1803F77B0(__int64 a1, int a2, __int64 a3, int a4, int a5)
{
  __int64 v8; // r12
  __int64 v9; // r14
  int v10; // ecx
  int v11; // eax
  bool v12; // r15
  __int64 v13; // rax
  float v14; // xmm11_4
  int v15; // r13d
  __m128 v16; // xmm13
  __m128 v17; // xmm7
  __m128 v18; // xmm6
  int v19; // ebx
  _DWORD *v20; // rax
  __int64 v21; // rax
  unsigned int *v22; // rax
  __m128 v23; // xmm6
  __m128 v24; // xmm8
  int v25; // ebx
  _DWORD *v26; // rax
  __int64 v27; // rax
  unsigned int *v28; // rax
  __int64 *v29; // rdi
  __int64 v30; // rax
  __int64 v31; // rbx
  __int64 v32; // rdx
  __int64 v33; // rax
  int v34; // edx
  bool v35; // bl
  __int64 v36; // rax
  unsigned int *v37; // rax
  __int64 v38; // rbx
  __int64 v39; // rdx
  __int64 v40; // rax
  __int64 v41; // rdx
  __int64 v42; // rbx
  char *v43; // rdx
  __int64 *v44; // rax
  __int64 v45; // rax
  __int64 v46; // rax
  void (__fastcall ***v47)(_QWORD, __int64); // rcx
  int v48; // ebx
  __int64 v49; // rax
  __int64 v50; // rax
  __int64 v51; // [rsp+28h] [rbp-D8h]
  __int64 v52[2]; // [rsp+40h] [rbp-C0h] BYREF
  int v53; // [rsp+50h] [rbp-B0h] BYREF
  int v54; // [rsp+54h] [rbp-ACh]
  float v55; // [rsp+58h] [rbp-A8h]
  float v56; // [rsp+5Ch] [rbp-A4h]
  _QWORD *v57[2]; // [rsp+80h] [rbp-80h] BYREF
  __int128 v58; // [rsp+90h] [rbp-70h] BYREF
  __int128 v59; // [rsp+A0h] [rbp-60h] BYREF
  _QWORD v60[4]; // [rsp+B0h] [rbp-50h] BYREF
  int v61; // [rsp+D0h] [rbp-30h]
  __int64 v62; // [rsp+E0h] [rbp-20h] BYREF
  __int64 v63; // [rsp+E8h] [rbp-18h] BYREF
  __int64 v64; // [rsp+F0h] [rbp-10h]
  _BYTE v65[8]; // [rsp+F8h] [rbp-8h] BYREF
  void *Block; // [rsp+100h] [rbp+0h]
  int v67; // [rsp+10Ch] [rbp+Ch]
  _BYTE v68[24]; // [rsp+110h] [rbp+10h] BYREF
  _BYTE v69[56]; // [rsp+128h] [rbp+28h] BYREF
  _BYTE v70[24]; // [rsp+160h] [rbp+60h] BYREF
  _BYTE v71[40]; // [rsp+178h] [rbp+78h] BYREF
  _BYTE v72[256]; // [rsp+1A0h] [rbp+A0h] BYREF
  int v73; // [rsp+2E8h] [rbp+1E8h] BYREF
  int v74; // [rsp+2F8h] [rbp+1F8h]

  if ( a2 < 0 )
    return;
  v74 = a4;
  LODWORD(v57[0]) = 0;
  v8 = *(_QWORD *)(a1 + 3488);
  if ( a2 >= (int)((*(_QWORD *)(a1 + 3496) - v8) / 48) )
    return;
  v9 = 48LL * a2;
  if ( *(_BYTE *)(a1 + 3458) == 0 )
    goto LABEL_9;
  v10 = *(_DWORD *)(v9 + v8);
  v11 = *(_DWORD *)(a1 + 3432);
  if ( v10 < 0 )
  {
    if ( v11 < 0 && sub_180034170(a1: (const char **)(v9 + v8 + 24), a2: (const char **)(a1 + 3448)) )
    {
      v12 = true;
      goto LABEL_10;
    }
LABEL_9:
    v12 = false;
    goto LABEL_10;
  }
  v12 = v11 == v10;
LABEL_10:
  v13 = sub_18038F370(a1: &v62, a2: a1 - 176);
  v58 = *(_OWORD *)v13;
  v59 = *(_OWORD *)(v13 + 16);
  qmemcpy(v60, (const void *)(v13 + 32), sizeof(v60));
  v61 = *(_DWORD *)(v13 + 64);
  v14 = (float)(a4 - 10);
  v15 = a5;
  v16 = (__m128)COERCE_UNSIGNED_INT((float)(a5 - 6));
  if ( v12 )
  {
    sub_18011DA20(a1: (char *)&v58 + 4, a2: &v73, a3: DWORD2(v59));
    v17 = (__m128)COERCE_UNSIGNED_INT((float)(a4 - 10));
    v17.m128_f32[0] = v14 + 5.0;
    v18 = v16;
    v18.m128_f32[0] = v16.m128_f32[0] + 3.0;
    v19 = v73;
    sub_18011DA20(a1: &v73, a2: v52, a3: HIDWORD(v59));
    v21 = ((__int64 (*)(_DWORD, _DWORD, _DWORD, _DWORD, __int64, ...))sub_18009E1F0)(
            a1: (unsigned int)&v62,
            a2: *v20,
            a3: 5.0,
            a4: v19,
            a5: _mm_unpacklo_ps(v17, v18).m128_i64[0],
            0);
    __eh34_enter_wind_state(-1, 0);
    sub_1801356F0(a1: a3, a2: v21);
    if ( __eh34_unwind(0) )
    {
unwind_state_0:
      sub_1800ACF70(a1: &v62);
      __eh34_propagate_exception_into_caller(0, -1);
    }
    __eh34_exit_wind_state(0, -1);
    v67 = 0;
    free(Block);
    v53 = 1084227584;
    v54 = 1077936128;
    v55 = v14;
    v56 = v16.m128_f32[0];
    sub_1800E29D0(a1: a3, a2: &v53);
    v22 = (unsigned int *)sub_18013E680(a1: (char *)&v59 + 8, a2: v52);
    sub_180134C60(a1: a3, a2: *v22);
    v53 = 1085276160;
    v54 = 1080033280;
    v55 = fmaxf(v14 - 1.0, 0.0);
    v56 = fmaxf(v16.m128_f32[0] - 1.0, 0.0);
    sub_1800DCD90(a1: a3, a2: &v53);
  }
  v23 = (__m128)COERCE_UNSIGNED_INT((float)v15);
  v23.m128_f32[0] = (float)(v23.m128_f32[0] * 0.5) - 12.0;
  v24 = v23;
  v25 = *(_DWORD *)sub_18013E680(a1: v60, a2: &v73);
  v26 = (_DWORD *)sub_18013E680(a1: &v59, a2: v52);
  LOBYTE(v51) = 0;
  v24.m128_f32[0] = v23.m128_f32[0] + 24.0;
  v27 = ((__int64 (*)(_DWORD, _DWORD, _DWORD, _DWORD, __int64, ...))sub_18009E1F0)(
          a1: (unsigned int)&v62,
          a2: *v26,
          a3: 12.0,
          a4: v25,
          a5: _mm_unpacklo_ps((__m128)0x42100000u, v24).m128_i64[0],
          v51);
  __eh34_enter_wind_state(-1, 0);
  sub_1801356F0(a1: a3, a2: v27);
  if ( __eh34_unwind(0) )
    goto unwind_state_0;
  __eh34_exit_wind_state(0, -1);
  v67 = 0;
  free(Block);
  v53 = 1094713344;
  v54 = v23.m128_i32[0];
  v55 = 24.0;
  v56 = 24.0;
  sub_1800E01F0(a1: a3, a2: &v53);
  v28 = (unsigned int *)sub_18013E680(a1: (char *)&v58 + 12, a2: &v73);
  sub_180134C60(a1: a3, a2: *v28);
  v53 = 1094713344;
  v54 = v23.m128_i32[0];
  v55 = 24.0;
  v56 = 24.0;
  sub_1800D9600(a1: a3, a2: &v53);
  sub_1800A4210(a1: v71);
  __wind
  {
    if ( *(_BYTE *)(a1 + 576) != 0 )
    {
      sub_180134C60(a1: a3, a2: DWORD1(v59));
      v29 = sub_1800308A0(a1: v52, a2: "preset");
      v57[0] = v29;
      __wind
      {
        sub_180385530(a1: (int)&v62);
        v30 = sub_180133DC0(a1: &v53);
        sub_1800C4F00(a1: &v62, a2: v30);
        __wind
        {
          v31 = sub_18013C900(a1: v70);
          v33 = sub_1800A4250(a1: &v53, a2: v32, a3: 1, a4: 2);
          sub_18013A900(a1: a3, a2: &v62, a3: v33, a4: v31);
        }
        __unwind
        {
          sub_18001A270(a1: (__int64)&v62);
        }
        sub_18001A270(a1: (__int64)&v62);
        sub_180032FC0(a1: v29);
      }
      __unwind
      {
        sub_180032FC0(a1: v57[0]);
      }
    }
    else
    {
      __wind
      {
        v34 = *(_DWORD *)(v9 + v8);
        v35 = v34 == 4 || v34 == 14;
        sub_1800A4210(a1: &v53);
        LODWORD(v57[0]) = 2;
        sub_180139B70(a1: &v53);
        sub_18011FD20(a1: &v53);
        sub_18011FD20(a1: &v53);
        sub_18011FD20(a1: &v53);
        sub_1800CC5D0(a1: &v53);
        if ( v35 )
        {
          sub_180139B70(a1: &v53);
          sub_18011FD20(a1: &v53);
        }
        v36 = sub_180133220(a1: v70);
        sub_1800C4F00(a1: &v53, a2: v36);
        sub_1800AFBE0(a1: v71, a2: &v53);
      }
      __unwind
      {
        if ( ((__int64)v57[0] & 2) != 0 )
        {
          LODWORD(v57[0]) &= ~2u;
          sub_18001A270(a1: (__int64)&v53);
        }
      }
      sub_18001A270(a1: (__int64)&v53);
      v37 = (unsigned int *)sub_18013E680(a1: &v59, a2: &v73);
      sub_180134C60(a1: a3, a2: *v37);
      v38 = sub_18013C900(a1: v70);
      v40 = sub_1800A4250(a1: &v53, a2: v39, a3: 1, a4: 2);
      sub_18013A900(a1: a3, a2: v71, a3: v40, a4: v38);
    }
    if ( *(_BYTE *)(v9 + v8 + 40) != 0 )
      v41 = (unsigned int)v59;
    else
      v41 = *(unsigned int *)sub_18013E680(a1: (char *)&v59 + 4, a2: &v73);
    sub_180134C60(a1: a3, a2: v41);
    v42 = sub_18036F610(a1: &v62);
    __wind
    {
      v43 = "Medium";
      if ( v12 )
        v43 = "SemiBold";
      v44 = sub_1800308A0(a1: v52, a2: (unsigned __int8 *)v43);
      v45 = sub_18013F7A0(a1: v42, a2: v72, a3: v44);
      v46 = sub_1800A0930(a1: v57, a2: v45);
      __wind
      {
        sub_1801355B0(a1: a3, a2: v46);
      }
      __unwind
      {
        sub_18001A9C0(a1: (__int64 *)v57);
      }
      sub_18001A9C0(a1: (__int64 *)v57);
      sub_18001AF70(a1: (__int64)v69);
      sub_18001AF70(a1: (__int64)v68);
      sub_180032CE0(a1: (__int64)v65);
      v47 = (void (__fastcall ***)(_QWORD, __int64))v64;
      if ( v64 != 0 && _InterlockedExchangeAdd((volatile signed __int32 *)(v64 + 8), 0xFFFFFFFF) == 1 )
        (**v47)(a1: v47, a2: 1);
      sub_180032FC0(a1: &v63);
      sub_180032FC0(a1: &v62);
    }
    __unwind
    {
      sub_1800AD520(a1: &v62);
    }
    v48 = v74 - 60;
    sub_180369590(a1: a3, a2: v9 + v8 + 8, a3: 48, a4: 5, a5: v74 - 60, a6: 21, a7: 1, a8: 1);
    v49 = sub_18036F610(a1: v72);
    v50 = sub_1800A0930(a1: v52, a2: v49);
    __wind
    {
      sub_1801355B0(a1: a3, a2: v50);
    }
    __unwind
    {
      sub_18001A9C0(a1: v52);
    }
    sub_18001A9C0(a1: v52);
    sub_180134C60(a1: a3, a2: DWORD1(v59));
    sub_180369590(a1: a3, a2: v9 + v8 + 16, a3: 48, a4: 27, a5: v48, a6: 17, a7: 1, a8: 1);
  }
  __unwind
  {
    sub_18001A270(a1: (__int64)v71);
  }
  sub_18001A270(a1: (__int64)v71);
}
```
