# `motionState_advance`

- **地址**：`0x1804072e0`
- **大小**：1845 字节
- **模块**：motion

**地址**：`0x1804072e0`  
**范围**：`0x1804072e0` – `0x180407a15`（1845 字节）  
**伪代码行数**：351  
**模块**：`motion`  
**说明**：⭐ 运动状态推进（相位/同步/反向）


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1804072E0(__int64 a1, __int64 a2, float *a3, __int64 a4, __int64 a5, double a6, char a7)
{
  float *v8; // rbx
  float v11; // xmm6_4
  double v12; // xmm0_8
  __int64 *v13; // rcx
  __int64 *v14; // rax
  __m128d v15; // xmm1
  float v16; // xmm6_4
  char v17; // dl
  char v18; // r8
  __int64 v19; // rcx
  float v20; // xmm9_4
  double v21; // xmm6_8
  double v22; // xmm8_8
  float v23; // xmm0_4
  float v24; // xmm0_4
  __int64 v25; // xmm0_8
  int *v26; // rax
  double v27; // xmm8_8
  double v28; // xmm6_8
  double v29; // xmm1_8
  __int16 v30; // ax
  float *v31; // rdx
  float *v32; // rax
  int *v33; // rcx
  double v34; // xmm9_8
  double v35; // xmm6_8
  bool v36; // al
  double v37; // xmm10_8
  double v38; // xmm6_8
  double v39; // xmm0_8
  __int64 *v40; // rcx
  double *v41; // rax
  double v42; // xmm8_8
  double v43; // xmm8_8
  double v44; // xmm6_8
  double v45; // xmm0_8
  double v46; // xmm6_8
  double v47; // xmm6_8
  double v48; // xmm9_8
  __int16 v49; // ax
  float *v50; // rdx
  double v51; // xmm6_8
  float *v52; // rcx
  float *v53; // rax
  double v54; // xmm6_8
  double v55; // xmm6_8
  __int64 v56; // r8
  unsigned int v57; // eax
  bool v58; // cl
  double v59; // xmm0_8
  double v60; // xmm6_8
  _OWORD *v61; // rax
  __int64 i; // rcx
  __int128 v63; // xmm0
  __int128 v64; // xmm1
  __int128 v65; // xmm0
  __int128 v66; // xmm1
  __int128 v67; // xmm0
  __int128 v68; // xmm1
  __int128 v69; // xmm0
  __int128 v70; // xmm1
  __int128 v71; // xmm1
  __int128 v72; // xmm0
  int v73; // eax
  __int64 v74; // rax
  __int64 v76; // [rsp+28h] [rbp-E0h] BYREF
  int v77; // [rsp+30h] [rbp-D8h]
  int v78; // [rsp+38h] [rbp-D0h] BYREF
  __int64 v79; // [rsp+40h] [rbp-C8h] BYREF
  __int64 v80; // [rsp+48h] [rbp-C0h] BYREF
  float v81; // [rsp+50h] [rbp-B8h] BYREF
  __int64 v82; // [rsp+58h] [rbp-B0h] BYREF
  _QWORD v83[3]; // [rsp+60h] [rbp-A8h] BYREF
  _BYTE v84[156]; // [rsp+78h] [rbp-90h] BYREF
  int v85; // [rsp+114h] [rbp+Ch]

  v8 = a3;
  if ( *(_DWORD *)a3 != *(_DWORD *)(a1 + 40) || *((_DWORD *)a3 + 40) != *(_DWORD *)(a1 + 52) )
  {
    if ( *((_BYTE *)a3 + 84) != 0 )
    {
      v11 = a3[38];
      v76 = 0x4000000000000000LL;
      v80 = 0;
      if ( fdclass(X: v11) > 0 )
        v12 = 0.0;
      else
        v12 = v11;
      v13 = &v80;
      *(double *)v83 = v12;
      if ( v12 >= 0.0 )
        v13 = v83;
      v14 = &v76;
      if ( v12 <= 2.0 )
        v14 = v13;
      v15 = (__m128d)(unsigned __int64)*v14;
    }
    else
    {
      v15 = 0;
    }
    *(__m128d *)(a1 + 16) = _mm_unpacklo_pd(v15, v15);
    v16 = v8[39];
    if ( fdclass(X: v16) > 0 )
      v16 = 0.0;
    *(float *)(a1 + 48) = v16;
    *(_BYTE *)(a1 + 47) = 0;
    *(_BYTE *)(a1 + 45) = 0;
    *(float *)(a1 + 40) = *v8;
    *(float *)(a1 + 52) = v8[40];
    *(_BYTE *)(a1 + 46) = *((_BYTE *)v8 + 10);
  }
  if ( *((_BYTE *)v8 + 84) != 0 )
  {
    v17 = *(_BYTE *)(a1 + 46);
    v18 = *((_BYTE *)v8 + 10);
    if ( v18 != v17 )
    {
      v19 = *(unsigned int *)v8;
      if ( (_DWORD)v19 != 2 )
      {
        if ( (unsigned int)(v19 - 6) <= 1 )
        {
          v20 = v8[32];
          goto LABEL_22;
        }
        if ( (_DWORD)v19 != 9 )
          goto LABEL_29;
      }
      v20 = 1.0;
LABEL_22:
      v21 = -1.0;
      if ( v17 != 0 )
        v22 = -1.0;
      else
        v22 = 1.0;
      if ( v18 == 0 )
        v21 = 1.0;
      v23 = sub_180407DA0(a1: v19, a2: *((unsigned int *)v8 + 23)) * (v22 - v21) * v20;
      v24 = v23 + *(float *)(a1 + 48);
      *(float *)(a1 + 48) = v24;
      *(float *)(a1 + 48) = remainderf(X: v24, Y: 1.0);
    }
  }
LABEL_29:
  *(_BYTE *)(a1 + 46) = *((_BYTE *)v8 + 10);
  if ( *(_DWORD *)v8 == 0 )
  {
    v25 = *(_QWORD *)a5;
    v77 = *(_DWORD *)(a5 + 8);
    v76 = v25;
    v26 = sub_1801A8B30(a1: (int *)v83, a2: (float *)&v76);
    *(_QWORD *)a2 = *(_QWORD *)v26;
    *(_DWORD *)(a2 + 8) = v26[2];
    return a2;
  }
  v27 = a6;
  if ( *((_BYTE *)v8 + 84) != 0 && *(_BYTE *)(a4 + 33) != 0 )
  {
    v28 = *(double *)(a4 + 40);
    if ( dclass(X: v28) <= 0 && dclass(X: *((double *)v8 + 18)) <= 0 && *(_BYTE *)(a1 + 45) != 0 )
    {
      v29 = *(double *)(a1 + 32);
      if ( v29 - 0.001 > v28 || v28 - v29 > fmax(v27 * 4.0, 0.1) )
        *(_BYTE *)(a1 + 47) = 1;
    }
  }
  if ( a7 != 0 && (*(_BYTE *)(a4 + 32) == 0 || *(_BYTE *)(a4 + 2) != 0) )
  {
    v81 = v8[7];
    LODWORD(v80) = 1123024896;
    v78 = 1040187392;
    v30 = fdclass(X: v81);
    v31 = &v81;
    if ( v30 > 0 )
      v31 = (float *)&v78;
    v32 = (float *)&v80;
    v33 = &v78;
    if ( *v31 >= 0.125 )
      v33 = (int *)v31;
    if ( *v31 <= 120.0 )
      v32 = (float *)v33;
    v34 = *v32;
    v36 = false;
    if ( *((_BYTE *)v8 + 9) != 0 )
    {
      if ( *(_BYTE *)a4 == 0 || (v35 = *(double *)(a4 + 16), dclass(X: v35) > 0) || v35 <= 0.0 )
        v36 = true;
    }
    *(_BYTE *)(a1 + 8) = v36;
    if ( *((_BYTE *)v8 + 9) != 0 && !v36 )
    {
      if ( *(double *)a1 > 0.0 )
      {
        v37 = *(double *)a1;
        v38 = (*(double *)(a4 + 16) - v37) * -expm1(X: -v27 / 0.15) + *(double *)a1;
      }
      else
      {
        v38 = *(double *)(a4 + 16);
      }
      *(double *)a1 = v38;
      v39 = sub_180408A30(a1: v8, a2: a4);
      if ( v39 <= 0.0 )
        *(_BYTE *)(a1 + 8) = 1;
      else
        v34 = v39 * 60.0 / v38;
    }
    if ( dclass(X: v27) > 0 )
    {
      v42 = 0.0;
    }
    else
    {
      v40 = &v76;
      v83[0] = 0x405E000000000000LL;
      v76 = 0;
      if ( v27 >= 0.0 )
        v40 = (__int64 *)&a6;
      v41 = (double *)v83;
      if ( v27 <= 120.0 )
        v41 = (double *)v40;
      v42 = *v41;
    }
    v43 = v42 / v34;
    if ( *((_BYTE *)v8 + 9) != 0 )
    {
      if ( *(_BYTE *)(a1 + 8) == 0 && *(_BYTE *)a4 != 0 && (*(_BYTE *)(a1 + 45) == 0 || *(_BYTE *)(a1 + 47) != 0) )
      {
        v44 = *(double *)(a4 + 8);
        if ( dclass(X: v44) <= 0 )
        {
          v45 = sub_180408A30(a1: v8, a2: a4);
          if ( v45 <= 0.0 )
            v46 = *(double *)(a1 + 24);
          else
            v46 = fmax(v44 / v45, 0.0);
          *(double *)(a1 + 24) = v46;
          goto LABEL_94;
        }
      }
    }
    else if ( *((_BYTE *)v8 + 84) != 0 && *(_BYTE *)(a4 + 33) != 0 )
    {
      v47 = *(double *)(a4 + 40);
      if ( dclass(X: v47) <= 0 )
      {
        v48 = *((double *)v8 + 18);
        if ( dclass(X: v48) <= 0 && (*(_BYTE *)(a1 + 45) == 0 || *(_BYTE *)(a1 + 47) != 0) && *(_BYTE *)(a1 + 44) == 0 )
        {
          *(float *)&v82 = v8[7];
          LODWORD(v80) = 1123024896;
          LODWORD(v79) = 1040187392;
          v49 = fdclass(X: *(float *)&v82);
          v50 = (float *)&v82;
          if ( v49 > 0 )
            v50 = (float *)&v79;
          v51 = v47 - v48;
          v52 = (float *)&v79;
          v53 = (float *)&v80;
          if ( *v50 >= 0.125 )
            v52 = v50;
          if ( *v50 <= 120.0 )
            v53 = v52;
          *(double *)(a1 + 24) = fmax(v51 / *v53, 0.0);
          goto LABEL_94;
        }
      }
    }
    *(double *)(a1 + 24) = v43 + *(double *)(a1 + 24);
LABEL_94:
    *(_BYTE *)(a1 + 44) = 0;
    *(_BYTE *)(a1 + 47) = 0;
  }
  if ( *(_BYTE *)(a4 + 33) != 0 )
  {
    v54 = *(double *)(a4 + 40);
    if ( dclass(X: v54) <= 0 && dclass(X: *((double *)v8 + 18)) <= 0 )
    {
      *(double *)(a1 + 32) = v54;
      *(_BYTE *)(a1 + 45) = 1;
    }
  }
  v55 = *(double *)(a1 + 24);
  if ( dclass(X: v55) > 0 )
  {
    *(_QWORD *)(a1 + 24) = 0;
    v55 = 0.0;
  }
  v57 = *((_DWORD *)v8 + 22);
  v58 = v57 == 2 || v57 == 0 && *((_BYTE *)v8 + 8) != 0;
  if ( v57 == 3 )
  {
    v59 = fmod(X: v55, Y: 2.0);
    *(double *)(a1 + 24) = v59;
    v60 = v59;
    if ( v59 > 1.0 )
      v60 = 2.0 - v59;
  }
  else
  {
    if ( v58 )
      v60 = v55 - floor(X: v55);
    else
      v60 = fmin(1.0, v55);
    *(double *)(a1 + 24) = v60;
  }
  *(double *)(a1 + 16) = v60;
  v61 = v84;
  for ( i = 9; i != 0; --i )
  {
    v61 += 8;
    v63 = *(_OWORD *)v8;
    v64 = *((_OWORD *)v8 + 1);
    v8 += 32;
    *(v61 - 8) = v63;
    v65 = *((_OWORD *)v8 - 6);
    *(v61 - 7) = v64;
    v66 = *((_OWORD *)v8 - 5);
    *(v61 - 6) = v65;
    v67 = *((_OWORD *)v8 - 4);
    *(v61 - 5) = v66;
    v68 = *((_OWORD *)v8 - 3);
    *(v61 - 4) = v67;
    v69 = *((_OWORD *)v8 - 2);
    *(v61 - 3) = v68;
    v70 = *((_OWORD *)v8 - 1);
    *(v61 - 2) = v69;
    *(v61 - 1) = v70;
  }
  v71 = *((_OWORD *)v8 + 1);
  *v61 = *(_OWORD *)v8;
  v72 = *((_OWORD *)v8 + 2);
  v61[1] = v71;
  LODWORD(v71) = *(_DWORD *)(a1 + 48);
  v61[2] = v72;
  v85 = v71;
  v73 = *(_DWORD *)(a5 + 8);
  v76 = *(_QWORD *)a5;
  v77 = v73;
  v74 = ((__int64 (__fastcall *)(_QWORD *, _BYTE *, __int64, __int64 *))sub_180408590)(
          a1: v83,
          a2: v84,
          a3: v56,
          a4: &v76);
  *(_QWORD *)a2 = *(_QWORD *)v74;
  *(_DWORD *)(a2 + 8) = *(_DWORD *)(v74 + 8);
  return a2;
}
```
