# `SpatialView_mouseDown`

- **地址**：`0x1803e5fa0`
- **大小**：3268 字节
- **模块**：ui

**地址**：`0x1803e5fa0`  
**范围**：`0x1803e5fa0` – `0x1803e6c64`（3268 字节）  
**伪代码行数**：465  
**模块**：`ui`  
**说明**：SpatialView::mouseDown


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1803E5FA0(__int64 a1, float *a2)
{
  __int64 v4; // rcx
  __int64 v5; // rcx
  unsigned int v6; // eax
  float v7; // xmm3_4
  float v8; // xmm2_4
  __m128i v9; // xmm1
  int v10; // eax
  float v11; // xmm1_4
  float v12; // xmm0_4
  int v13; // r14d
  int v14; // xmm1_4
  char v15; // al
  int v16; // ecx
  __m128 v17; // xmm8
  int v18; // edx
  __m128 v19; // xmm10
  unsigned int v20; // eax
  __int32 v21; // xmm12_4
  bool v22; // sf
  __m128i v23; // xmm7
  int v24; // eax
  float v25; // xmm7_4
  float v26; // xmm6_4
  float *v27; // rax
  float v28; // xmm4_4
  float v29; // xmm0_4
  bool v30; // r15
  float v31; // xmm1_4
  float v32; // xmm2_4
  float v33; // xmm0_4
  bool v34; // si
  int v35; // r8d
  int v36; // r9d
  float *v37; // rax
  _DWORD *v38; // rax
  int v39; // edx
  int v40; // r8d
  __int64 v41; // rax
  __int128 v42; // xmm1
  __int64 v43; // rcx
  __int128 v44; // xmm0
  __int128 v45; // xmm0
  __int128 v46; // xmm1
  float X; // xmm1_4
  __m128i *v48; // rax
  __m128 v49; // xmm6
  __int32 v50; // esi
  float *v51; // rax
  __int64 *v52; // rax
  int v53; // r8d
  int v54; // r9d
  __int64 v55; // rsi
  __int64 v56; // r15
  float *v57; // rax
  __m128 v58; // xmm1
  float *v59; // rax
  float v60; // xmm7_4
  int v61; // esi
  unsigned __int32 v62; // xmm13_4
  float v63; // xmm8_4
  float v64; // xmm10_4
  float v65; // xmm6_4
  float *v66; // rax
  float v67; // xmm4_4
  float v68; // xmm3_4
  float v69; // xmm6_4
  float v70; // xmm2_4
  unsigned int v71; // eax
  __m128i v72; // xmm1
  int v73; // eax
  float v74; // xmm1_4
  float v75; // xmm0_4
  __int64 v76; // rcx
  int v77; // r8d
  int v78; // r9d
  __int64 v79; // rax
  int v80; // ecx
  _DWORD *v81; // rax
  int v82; // edx
  int v83; // r8d
  __int64 v84; // rax
  __int128 v85; // xmm1
  __int64 v86; // rcx
  __int128 v87; // xmm0
  __int128 v88; // xmm0
  __int128 v89; // xmm1
  char v90; // al
  __int64 v91; // rcx
  __int64 v92; // rax
  __int128 v93; // xmm1
  __int128 v94; // xmm0
  __int128 v95; // xmm0
  __int128 v96; // xmm1
  float v97; // [rsp+28h] [rbp-D8h]
  int v98; // [rsp+30h] [rbp-D0h] BYREF
  int v99; // [rsp+34h] [rbp-CCh]
  float v100; // [rsp+38h] [rbp-C8h]
  float v101[4]; // [rsp+40h] [rbp-C0h] BYREF
  int v102[2]; // [rsp+50h] [rbp-B0h] BYREF
  __int32 v103; // [rsp+58h] [rbp-A8h]
  unsigned __int64 v104; // [rsp+60h] [rbp-A0h] BYREF
  float v105; // [rsp+68h] [rbp-98h]
  int v106[2]; // [rsp+70h] [rbp-90h] BYREF
  _BYTE v107[1200]; // [rsp+90h] [rbp-70h] BYREF

  if ( *(_BYTE *)(a1 + 2213) != 0 && ((_BYTE)a2[4] & 0x10) != 0 )
  {
    sub_1803E3D90(a1);
    v4 = *(_QWORD *)(a1 + 440);
    *(_BYTE *)(a1 + 2213) = 0;
    *(_BYTE *)(a1 + 1060) = 0;
    if ( v4 != 0 )
      (*(void (__fastcall **)(__int64))(*(_QWORD *)v4 + 16LL))(a1: v4);
    sub_18018ABE0(a1);
  }
  if ( *(_BYTE *)(a1 + 1140) != 0 )
  {
    v5 = *(_QWORD *)(a1 + 440);
    *(_BYTE *)(a1 + 1140) = 0;
    *(_BYTE *)(a1 + 1060) = 0;
    if ( v5 != 0 )
      (*(void (__fastcall **)(__int64))(*(_QWORD *)v5 + 16LL))(a1: v5);
  }
  sub_1803E3D90(a1);
  sub_1803EF0F0(a1);
  v6 = 1;
  v7 = *a2;
  v8 = a2[1];
  if ( *(_DWORD *)(a1 + 64) - 24 > 1 )
    v6 = *(_DWORD *)(a1 + 64) - 24;
  v9 = _mm_cvtsi32_si128(v6);
  v10 = 24;
  v11 = _mm_cvtepi32_ps(v9).m128_f32[0];
  if ( *(_DWORD *)(a1 + 68) - 76 > 24 )
    v10 = *(_DWORD *)(a1 + 68) - 76;
  if ( v7 >= 12.0 && v8 >= 39.0 && (float)(v11 + 12.0) > v7 && (float)((float)v10 + 39.0) > v8 )
  {
    if ( (unsigned __int8)sub_1801812E0(a1) != 0 )
      sub_1801783A0(a1);
    v12 = *a2;
    v13 = 0;
    v14 = *((_DWORD *)a2 + 1);
    *(float *)(a1 + 1008) = *a2;
    *(_DWORD *)(a1 + 1012) = v14;
    *(float *)(a1 + 1000) = v12;
    *(_DWORD *)(a1 + 1004) = v14;
    *(_QWORD *)(a1 + 1016) = 0;
    *(_BYTE *)(a1 + 1097) = ((_DWORD)a2[4] & 4) != 0;
    v15 = (_BYTE)a2[4] & 1;
    *(_BYTE *)(a1 + 1096) = 0;
    *(_BYTE *)(a1 + 1098) = v15;
    *(_BYTE *)(a1 + 1094) = 1;
    if ( ((_BYTE)a2[4] & 0x10) != 0 )
    {
      sub_1803E34F0(a1, a2: &v104);
      v16 = *(_DWORD *)(a1 + 64) - 24;
      v17 = (__m128)(unsigned int)v104;
      v18 = *(_DWORD *)(a1 + 68) - 76;
      v19 = (__m128)HIDWORD(v104);
      v20 = 1;
      v21 = LODWORD(v105);
      v22 = *(_DWORD *)(a1 + 64) - 25 < 0;
      v98 = v104;
      if ( !(v22 ^ __OFSUB__(v16, 1) | (v16 == 1)) )
        v20 = v16;
      v99 = SHIDWORD(v104);
      v100 = v105;
      v23 = _mm_cvtsi32_si128(v20);
      v24 = 24;
      v25 = _mm_cvtepi32_ps(v23).m128_f32[0];
      if ( v18 > 24 )
        v24 = v18;
      v26 = (float)v24;
      v27 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v101, a3: &v98);
      v28 = *v27 + 12.0;
      v29 = v27[1] + 39.0;
      v30 = true;
      if ( v28 >= 15.0
        && v29 >= 42.0
        && (float)(fmaxf(v25 - 6.0, 0.0) + 15.0) > v28
        && (float)(fmaxf(v26 - 6.0, 0.0) + 42.0) > v29 )
      {
        v103 = v21;
        v104 = _mm_unpacklo_ps(v17, v19).m128_u64[0];
        *(_QWORD *)v102 = v104;
        if ( sub_1803F1F60(a1, a2: v102) > 0.2 )
          v30 = false;
      }
      v31 = *(float *)(a1 + 932);
      v32 = a2[1];
      v34 = false;
      if ( *a2 >= v31 )
      {
        v33 = *(float *)(a1 + 936);
        if ( v32 >= v33 && (float)(v31 + *(float *)(a1 + 940)) > *a2 && (float)(v33 + *(float *)(a1 + 944)) > v32 )
          v34 = true;
      }
      sub_1803F0CC0(a1, a2: v101);
      if ( v30 && (v34 || hypotf(X: v101[0] - *a2, Y: v101[1] - a2[1]) < 20.0) )
        *(double *)(a1 + 2232) = sub_18003E870() + 400.0;
      if ( (unsigned __int8)sub_1803E5F00(a1: *(_QWORD *)(a1 + 528)) != 0
        && ((_BYTE)a2[4] & 0x10) != 0
        && (v37 = (float *)sub_1803EC320(a1, a2: v101), hypotf(X: *v37 - *a2, Y: v37[1] - a2[1]) <= 9.0) )
      {
        v38 = *(_DWORD **)(a1 + 528);
        *(_DWORD *)(a1 + 1068) = 1;
        *(_WORD *)(a1 + 2215) = 0;
        v39 = v38[13570];
        v40 = v38[13571];
        *(_DWORD *)(a1 + 1072) = v38[13569];
        *(_DWORD *)(a1 + 1076) = v39;
        *(_DWORD *)(a1 + 1080) = v40;
        v41 = sub_1803EC3B0(a1, a2: v102);
        v42 = *(_OWORD *)(a1 + 732);
        v43 = *(_QWORD *)(a1 + 528);
        *(_QWORD *)(a1 + 1024) = *(_QWORD *)v41;
        v44 = *(_OWORD *)(a1 + 716);
        *(_DWORD *)(a1 + 1032) = *(_DWORD *)(v41 + 8);
        LODWORD(v41) = *(_DWORD *)(a1 + 788);
        *(_OWORD *)(a1 + 792) = v44;
        v45 = *(_OWORD *)(a1 + 748);
        *(_OWORD *)(a1 + 808) = v42;
        v46 = *(_OWORD *)(a1 + 764);
        *(_OWORD *)(a1 + 824) = v45;
        *(_QWORD *)&v45 = *(_QWORD *)(a1 + 780);
        *(_OWORD *)(a1 + 840) = v46;
        *(_QWORD *)(a1 + 856) = v45;
        *(_DWORD *)(a1 + 864) = v41;
        sub_1803556B0(a1: v43);
        *(_BYTE *)(a1 + 1093) = 1;
        sub_18018ABE0(a1);
      }
      else
      {
        X = *(float *)(a1 + 880);
        *(_QWORD *)v102 = v104;
        v97 = *(float *)(a1 + 884);
        v103 = LODWORD(v105);
        v48 = (__m128i *)sub_1803E5810(a1: (int)v106, a2: (int)v102, a3: v35, a4: v36, X, a6: v97);
        v49 = *(__m128 *)v48;
        v50 = v48[1].m128i_i32[0];
        if ( _mm_cvtsi128_si32(*v48) != 2
          || (v103 = v48[1].m128i_i32[0],
              *(double *)v102 = _mm_unpackhi_pd((__m128d)v49, (__m128d)v49).m128d_f64[0],
              sub_1803F1F60(a1, a2: v102) <= 0.2)
          || (unsigned __int8)sub_1803E5350(a1, a2: *(_QWORD *)a2) != 0
          || (v100 = *(float *)&v50,
              v99 = _mm_shuffle_ps(v49, v49, 255).m128_u32[0],
              v98 = _mm_shuffle_ps(v49, v49, 170).m128_u32[0],
              v51 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v101, a3: &v98),
              hypotf(X: (float)(*v51 + 12.0) - *a2, Y: (float)(v51[1] + 39.0) - a2[1]) >= 14.0) )
        {
          if ( *(_DWORD *)(a1 + 868) != 0
            || *(_DWORD *)(a1 + 2208) == 0
            || (unsigned __int8)sub_1803E5350(a1, a2: *(_QWORD *)a2) != 0
            || (v52 = (__int64 *)sub_1803F1520(a1: *(unsigned int *)(a1 + 2208)), v55 = *v52, v56 = v52[1], *v52 == v56) )
          {
LABEL_57:
            if ( (unsigned __int8)sub_1803E5F00(a1: *(_QWORD *)(a1 + 528)) == 0 )
              goto LABEL_85;
            if ( *(_BYTE *)(a1 + 1100) == 0 )
              goto LABEL_85;
            if ( *(_DWORD *)sub_180350C90(a1: *(_QWORD *)(a1 + 528), a2: (__int64)v107, a3: 0) != 5 )
              goto LABEL_85;
            if ( (unsigned __int8)sub_180350430(a1: *(_QWORD *)(a1 + 528)) != 0 )
              goto LABEL_85;
            if ( *(_BYTE *)(*(_QWORD *)(a1 + 528) + 58208LL) != 0 )
              goto LABEL_85;
            if ( (unsigned __int8)sub_1803E5350(a1, a2: *(_QWORD *)a2) != 0 )
              goto LABEL_85;
            v60 = 16.0;
            v61 = -1;
            if ( *(int *)(sub_18034C610(a1: *(_QWORD *)(a1 + 528), a2: v107) + 1024) <= 0 )
              goto LABEL_85;
            v62 = _mm_load_si128((const __m128i *)&xmmword_18042DF50).m128i_u32[0];
            do
            {
              sub_180351BD0(a1: *(_QWORD *)(a1 + 528), a2: &v98, a3: (unsigned int)v13);
              v63 = *(float *)&v98;
              v64 = *(float *)&v99;
              v65 = v100;
              v102[0] = v98;
              v102[1] = v99;
              v103 = LODWORD(v100);
              v66 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v101, a3: v102);
              v67 = *v66 + 12.0;
              v68 = v66[1] + 39.0;
              if ( *(_DWORD *)(a1 + 720) != 0
                || (v69 = v65 - *(float *)(a1 + 788),
                    v70 = -*(float *)(a1 + 740),
                    *(_QWORD *)v106 = *(_QWORD *)(a1 + 780),
                    (float)((float)((float)(v70
                                          * (float)(v64
                                                  - _mm_shuffle_ps(
                                                      (__m128)*(unsigned __int64 *)v106,
                                                      (__m128)*(unsigned __int64 *)v106,
                                                      85).m128_f32[0]))
                                  - (float)((float)((float)(v69 * *(float *)(a1 + 728))
                                                  + (float)((float)(v63 - *(float *)v106) * *(float *)(a1 + 732)))
                                          * *(float *)(a1 + 736)))
                          + *(float *)(a1 + 760)) > 0.2) )
              {
                v71 = 1;
                if ( *(_DWORD *)(a1 + 64) - 24 > 1 )
                  v71 = *(_DWORD *)(a1 + 64) - 24;
                v72 = _mm_cvtsi32_si128(v71);
                v73 = 24;
                v74 = _mm_cvtepi32_ps(v72).m128_f32[0];
                if ( *(_DWORD *)(a1 + 68) - 76 > 24 )
                  v73 = *(_DWORD *)(a1 + 68) - 76;
                if ( v67 >= 12.0 && v68 >= 39.0 && (float)(v74 + 12.0) > v67 && (float)((float)v73 + 39.0) > v68 )
                {
                  v75 = hypotf(X: v67 - *a2, Y: v68 - a2[1]);
                  if ( (float)(v60 - 0.0099999998) > v75
                    || COERCE_FLOAT(COERCE_UNSIGNED_INT(v75 - v60) & v62) <= 0.0099999998
                    && v13 == *(_DWORD *)(a1 + 3320) )
                  {
                    v61 = v13;
                    v60 = v75;
                  }
                }
              }
              ++v13;
            }
            while ( v13 < *(_DWORD *)(sub_18034C610(a1: *(_QWORD *)(a1 + 528), a2: v107) + 1024) );
            if ( v61 < 0 )
            {
LABEL_85:
              if ( (unsigned __int8)sub_1803E5350(a1, a2: *(_QWORD *)a2) != 0
                && *(int *)sub_180350C90(a1: *(_QWORD *)(a1 + 528), a2: (__int64)v107, a3: 1) > 0 )
              {
                v81 = *(_DWORD **)(a1 + 528);
                *(_BYTE *)(a1 + 1095) = 1;
                *(_DWORD *)(a1 + 1068) = 1;
                *(_WORD *)(a1 + 2215) = 0;
                v82 = v81[13570];
                v83 = v81[13571];
                *(_DWORD *)(a1 + 1072) = v81[13569];
                *(_DWORD *)(a1 + 1076) = v82;
                *(_DWORD *)(a1 + 1080) = v83;
                v84 = sub_1803E34F0(a1, a2: v106);
                v85 = *(_OWORD *)(a1 + 732);
                v86 = *(_QWORD *)(a1 + 528);
                *(_QWORD *)(a1 + 1024) = *(_QWORD *)v84;
                v87 = *(_OWORD *)(a1 + 716);
                *(_DWORD *)(a1 + 1032) = *(_DWORD *)(v84 + 8);
                LODWORD(v84) = *(_DWORD *)(a1 + 788);
                *(_OWORD *)(a1 + 792) = v87;
                v88 = *(_OWORD *)(a1 + 748);
                *(_OWORD *)(a1 + 808) = v85;
                v89 = *(_OWORD *)(a1 + 764);
                *(_OWORD *)(a1 + 824) = v88;
                *(_QWORD *)&v88 = *(_QWORD *)(a1 + 780);
                *(_OWORD *)(a1 + 840) = v89;
                *(_QWORD *)(a1 + 856) = v88;
                *(_DWORD *)(a1 + 864) = v84;
                sub_1803556B0(a1: v86);
                *(_BYTE *)(a1 + 1093) = 1;
              }
              else
              {
                *(_BYTE *)(a1 + 2216) = 0;
                v90 = sub_1803E5350(a1, a2: *(_QWORD *)a2);
                *(_BYTE *)(a1 + 1095) = v90;
                if ( v90 != 0 )
                {
                  v91 = *(_QWORD *)(a1 + 528);
                  *(_BYTE *)(a1 + 2215) = v90;
                  sub_18034C220(a1: v91, a2: 0);
                  *(_BYTE *)(a1 + 1092) = 1;
                  v92 = sub_1803E34F0(a1, a2: v106);
                  v93 = *(_OWORD *)(a1 + 732);
                  *(_QWORD *)(a1 + 1036) = *(_QWORD *)v92;
                  LODWORD(v92) = *(_DWORD *)(v92 + 8);
                  *(_DWORD *)(a1 + 1044) = v92;
                  *(_QWORD *)(a1 + 1024) = *(_QWORD *)(a1 + 1036);
                  v94 = *(_OWORD *)(a1 + 716);
                  *(_DWORD *)(a1 + 1032) = v92;
                  LODWORD(v92) = *(_DWORD *)(a1 + 788);
                  *(_OWORD *)(a1 + 792) = v94;
                  *(_BYTE *)(a1 + 2215) = 1;
                  v95 = *(_OWORD *)(a1 + 748);
                  *(_OWORD *)(a1 + 808) = v93;
                  v96 = *(_OWORD *)(a1 + 764);
                  *(_OWORD *)(a1 + 824) = v95;
                  *(_QWORD *)&v95 = *(_QWORD *)(a1 + 780);
                  *(_OWORD *)(a1 + 840) = v96;
                  *(_QWORD *)(a1 + 856) = v95;
                  *(_DWORD *)(a1 + 864) = v92;
                  *(double *)(a1 + 2232) = sub_18003E870() + 400.0;
                }
                else
                {
                  *(_BYTE *)(a1 + 2215) = 0;
                  *(_WORD *)(a1 + 1097) = 0;
                }
              }
            }
            else
            {
              sub_1803E3D90(a1);
              v76 = *(_QWORD *)(a1 + 248);
              *(_WORD *)(a1 + 2215) = 256;
              *(_DWORD *)(a1 + 3320) = v61;
              if ( v76 != 0 )
              {
                LODWORD(v101[0]) = v61;
                (*(void (__fastcall **)(__int64, float *))(*(_QWORD *)v76 + 16LL))(a1: v76, a2: v101);
              }
            }
          }
          else
          {
            while ( 1 )
            {
              v57 = (float *)sub_1803F13A0(
                               a1: (unsigned int)v102,
                               a2: v55,
                               a3: v53,
                               a4: v54,
                               a5: *(_DWORD *)(a1 + 880),
                               a6: *(_DWORD *)(a1 + 884));
              v58 = (__m128)*(unsigned __int64 *)v57;
              v98 = *(_QWORD *)v57;
              v99 = _mm_shuffle_ps(v58, v58, 85).m128_u32[0];
              v100 = v57[2];
              *(_QWORD *)v106 = v58.m128_u64[0];
              v59 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v101, a3: &v98);
              if ( hypotf(X: (float)(*v59 + 12.0) - *a2, Y: (float)(v59[1] + 39.0) - a2[1]) < 10.0 )
                break;
              v55 += 16;
              if ( v55 == v56 )
                goto LABEL_57;
            }
            sub_180352330(a1: *(_QWORD *)(a1 + 528));
            v79 = sub_1803F13A0(
                    a1: (unsigned int)v106,
                    a2: v55,
                    a3: v77,
                    a4: v78,
                    a5: *(_DWORD *)(a1 + 880),
                    a6: *(_DWORD *)(a1 + 884));
            v80 = *(_DWORD *)(v79 + 8);
            *(_QWORD *)(a1 + 2184) = *(_QWORD *)v79;
            *(_DWORD *)(a1 + 2192) = v80;
            *(double *)(a1 + 2200) = sub_18003E870();
            sub_1803E3D90(a1);
          }
          sub_18018ABE0(a1);
        }
        else
        {
          sub_1803E3D90(a1);
          *(double *)(a1 + 2232) = sub_18003E870() + 400.0;
        }
      }
    }
    else
    {
      sub_1803E3D90(a1);
    }
  }
}
```
