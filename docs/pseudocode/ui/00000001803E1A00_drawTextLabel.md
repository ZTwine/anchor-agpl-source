# `drawTextLabel`

- **地址**：`0x1803e1a00`
- **大小**：1726 字节
- **模块**：ui

**地址**：`0x1803e1a00`  
**范围**：`0x1803e1a00` – `0x1803e20be`（1726 字节）  
**伪代码行数**：315  
**模块**：`ui`  
**说明**：画文字标注（72x20 框）


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1803E1A00(__int64 a1, int a2, float *a3, char a4)
{
  float *v4; // rbp
  float *v5; // rdi
  float v8; // xmm2_4
  float v10; // xmm10_4
  float v11; // xmm7_4
  float v12; // xmm15_4
  float v13; // xmm14_4
  float v14; // xmm1_4
  float v15; // xmm13_4
  float v16; // xmm8_4
  float v17; // xmm6_4
  float v18; // xmm4_4
  float v19; // xmm2_4
  float v20; // xmm11_4
  __m128 v21; // xmm1
  float v22; // xmm2_4
  float v23; // xmm3_4
  float v24; // xmm1_4
  __int64 v25; // rdx
  float v26; // xmm2_4
  float v27; // xmm1_4
  float v28; // xmm3_4
  float v29; // xmm4_4
  __m128 v30; // xmm1
  float v31; // xmm2_4
  float v32; // xmm3_4
  float v33; // xmm1_4
  __m128 *v34; // rcx
  char v35; // r8
  __int64 i; // rdx
  __m128 v37; // xmm1
  float v38; // xmm2_4
  float v39; // xmm3_4
  float v40; // xmm1_4
  bool v41; // al
  __int64 v42; // rcx
  __int64 v43; // r11
  __int64 v44; // rbx
  __int64 v45; // r9
  _BYTE *v46; // rdx
  __int64 v47; // rax
  float v48; // xmm2_4
  float v49; // xmm1_4
  bool v50; // al
  __int64 v51; // rax
  float v52; // xmm2_4
  float v53; // xmm1_4
  bool v54; // al
  __int64 v55; // rax
  float v56; // xmm2_4
  float v57; // xmm1_4
  bool v58; // al
  __int64 v59; // rax
  float v60; // xmm2_4
  float v61; // xmm1_4
  bool v62; // al
  __int64 v63; // rax
  float v64; // xmm2_4
  float v65; // xmm1_4
  bool v66; // al
  __int64 v67; // rdi
  int v68; // ebx
  int v69; // eax
  __int64 v70; // rcx
  _OWORD *v71; // rdx
  float v72; // [rsp+50h] [rbp-128h] BYREF
  __int128 v73; // [rsp+58h] [rbp-120h] BYREF
  _DWORD v74[4]; // [rsp+70h] [rbp-108h] BYREF
  _QWORD v75[4]; // [rsp+80h] [rbp-F8h] BYREF
  int v76; // [rsp+A0h] [rbp-D8h]
  char v77; // [rsp+A4h] [rbp-D4h] BYREF

  v4 = (float *)v75;
  v5 = *(float **)a1;
  v8 = a3[1];
  v10 = a3[2];
  v11 = a3[3];
  v12 = *a3;
  *(__m128i *)&v75[2] = _mm_load_si128(&xmmword_18049B5C0);
  v76 = 1121976320;
  *(__m128i *)v75 = _mm_load_si128((const __m128i *)&xmmword_18049B5B0);
  v13 = *v5;
  v14 = 0.0;
  v15 = *v5;
  v72 = v8;
  *((_QWORD *)&v73 + 1) = __PAIR64__(LODWORD(v11), LODWORD(v10));
  while ( 1 )
  {
    if ( a4 != 0 )
    {
      v16 = v15;
      v17 = v8 + 0.0;
      *(float *)&v73 = v12 + v14;
      *((float *)&v73 + 1) = v8 + 0.0;
      if ( v15 <= (float)(v12 + v14) )
        v16 = fminf((float)(v15 + v5[2]) - v10, v12 + v14);
      *(float *)&v73 = v16;
      v18 = v16;
      v13 = v15;
    }
    else
    {
      v17 = v5[1];
      v16 = v12 + 0.0;
      *(float *)&v73 = v12 + 0.0;
      v18 = v12 + 0.0;
      *((float *)&v73 + 1) = v8 + v14;
      if ( v17 <= (float)(v8 + v14) )
        v17 = fminf((float)(v17 + v5[3]) - v11, v8 + v14);
      *((float *)&v73 + 1) = v17;
    }
    if ( v18 >= v13 )
      break;
LABEL_109:
    if ( ++v4 == (float *)&v77 )
      return;
    v14 = *v4;
  }
  v19 = v5[1];
  if ( v17 < v19 )
    goto LABEL_108;
  if ( (float)(v13 + v5[2]) < (float)(v10 + v18) )
    goto LABEL_108;
  if ( (float)(v19 + v5[3]) < (float)(v11 + v17) )
    goto LABEL_108;
  v20 = v16 + v10;
  v21 = *(__m128 *)*(_QWORD *)(a1 + 8);
  if ( (float)(v16 + v10) > v21.m128_f32[0] )
  {
    v22 = _mm_shuffle_ps(v21, v21, 85).m128_f32[0];
    if ( (float)(v17 + v11) > v22 )
    {
      v23 = _mm_shuffle_ps(v21, v21, 170).m128_f32[0];
      if ( (float)(v21.m128_f32[0] + v23) > v16 )
      {
        v24 = _mm_shuffle_ps(v21, v21, 255).m128_f32[0];
        if ( (float)(v22 + v24) > v17 && v10 > 0.0 && v11 > 0.0 && v23 > 0.0 && v24 > 0.0 )
          goto LABEL_108;
      }
    }
  }
  v25 = *(_QWORD *)(a1 + 16);
  v26 = *(float *)(v25 + 904) - 3.0;
  v27 = *(float *)(v25 + 908) - 3.0;
  v28 = fmaxf(*(float *)(v25 + 912) + 6.0, 0.0);
  v29 = fmaxf(*(float *)(v25 + 916) + 6.0, 0.0);
  if ( v20 > v26
    && (float)(v17 + v11) > v27
    && (float)(v26 + v28) > v16
    && (float)(v27 + v29) > v17
    && v10 > 0.0
    && v11 > 0.0
    && v28 > 0.0
    && v29 > 0.0 )
  {
    goto LABEL_108;
  }
  v30 = *(__m128 *)*(_QWORD *)(a1 + 24);
  if ( v20 > v30.m128_f32[0] )
  {
    v31 = _mm_shuffle_ps(v30, v30, 85).m128_f32[0];
    if ( (float)(v17 + v11) > v31 )
    {
      v32 = _mm_shuffle_ps(v30, v30, 170).m128_f32[0];
      if ( (float)(v30.m128_f32[0] + v32) > v16 )
      {
        v33 = _mm_shuffle_ps(v30, v30, 255).m128_f32[0];
        if ( (float)(v31 + v33) > v17 && v10 > 0.0 && v11 > 0.0 && v32 > 0.0 && v33 > 0.0 )
          goto LABEL_108;
      }
    }
  }
  v34 = *(__m128 **)(v25 + 976);
  v35 = 0;
  for ( i = (__int64)(*(_QWORD *)(v25 + 984) - (_QWORD)v34) >> 4; i != 0; --i )
  {
    v37 = *v34;
    v41 = false;
    if ( v20 > COERCE_FLOAT(*v34) )
    {
      v38 = _mm_shuffle_ps(v37, v37, 85).m128_f32[0];
      if ( (float)(v17 + v11) > v38 )
      {
        v39 = _mm_shuffle_ps(v37, v37, 170).m128_f32[0];
        if ( (float)(v37.m128_f32[0] + v39) > v16 )
        {
          v40 = _mm_shuffle_ps(v37, v37, 255).m128_f32[0];
          if ( (float)(v38 + v40) > v17 && v10 > 0.0 && v11 > 0.0 && v39 > 0.0 && v40 > 0.0 )
            v41 = true;
        }
      }
    }
    v35 |= v41;
    ++v34;
  }
  v42 = 0;
  v43 = **(int **)(a1 + 32);
  if ( v43 >= 4 )
  {
    v44 = *(_QWORD *)(a1 + 40);
    v45 = 0;
    v46 = (_BYTE *)(v44 + 2);
    do
    {
      if ( *(v46 - 2) != 0 )
      {
        v47 = *(_QWORD *)(a1 + 48);
        v48 = *(float *)(v47 + v45) - 8.0;
        v49 = *(float *)(v47 + 8 * v42 + 4) - 8.0;
        v50 = v20 > v48
           && (float)(v17 + v11) > v49
           && (float)(v48 + 16.0) > v16
           && (float)(v49 + 16.0) > v17
           && v10 > 0.0
           && v11 > 0.0;
        v35 |= v50;
      }
      if ( *(v46 - 1) != 0 )
      {
        v51 = *(_QWORD *)(a1 + 48);
        v52 = *(float *)(v51 + 8 * v42 + 8) - 8.0;
        v53 = *(float *)(v51 + 8 * v42 + 12) - 8.0;
        v54 = v20 > v52
           && (float)(v17 + v11) > v53
           && (float)(v52 + 16.0) > v16
           && (float)(v53 + 16.0) > v17
           && v10 > 0.0
           && v11 > 0.0;
        v35 |= v54;
      }
      if ( *v46 != 0 )
      {
        v55 = *(_QWORD *)(a1 + 48);
        v56 = *(float *)(v55 + 8 * v42 + 16) - 8.0;
        v57 = *(float *)(v55 + 8 * v42 + 20) - 8.0;
        v58 = v20 > v56
           && (float)(v17 + v11) > v57
           && (float)(v56 + 16.0) > v16
           && (float)(v57 + 16.0) > v17
           && v10 > 0.0
           && v11 > 0.0;
        v35 |= v58;
      }
      if ( v46[1] != 0 )
      {
        v59 = *(_QWORD *)(a1 + 48);
        v60 = *(float *)(v59 + 8 * v42 + 24) - 8.0;
        v61 = *(float *)(v59 + 8 * v42 + 28) - 8.0;
        v62 = v20 > v60
           && (float)(v17 + v11) > v61
           && (float)(v60 + 16.0) > v16
           && (float)(v61 + 16.0) > v17
           && v10 > 0.0
           && v11 > 0.0;
        v35 |= v62;
      }
      v42 += 4;
      v46 += 4;
      v45 += 32;
    }
    while ( v42 < v43 - 3 );
    goto LABEL_106;
  }
  if ( v43 > 0 )
  {
    v44 = *(_QWORD *)(a1 + 40);
    do
    {
      if ( *(_BYTE *)(v42 + v44) != 0 )
      {
        v63 = *(_QWORD *)(a1 + 48);
        v64 = *(float *)(v63 + 8 * v42) - 8.0;
        v65 = *(float *)(v63 + 8 * v42 + 4) - 8.0;
        v66 = v20 > v64
           && (float)(v17 + v11) > v65
           && (float)(v64 + 16.0) > v16
           && (float)(v65 + 16.0) > v17
           && v10 > 0.0
           && v11 > 0.0;
        v35 |= v66;
      }
      ++v42;
LABEL_106:
      ;
    }
    while ( v42 < v43 );
  }
  if ( v35 != 0 )
  {
LABEL_108:
    v8 = v72;
    goto LABEL_109;
  }
  v67 = *(_QWORD *)(a1 + 56);
  v68 = dword_1836D6648;
  v69 = sub_1800EB1D0(a1: v67, a2: &v72);
  *(float *)v74 = v16;
  *(float *)&v74[1] = v17;
  *(float *)&v74[2] = v10;
  *(float *)&v74[3] = v11;
  sub_18036CD10(a1: v67, a2, a3: v69, a4: v68, a5: (__int64)v74, a6: 36, a7: 0, a8: 1, a9: 1);
  v70 = *(_QWORD *)(a1 + 16) + 976LL;
  v71 = *(_OWORD **)(*(_QWORD *)(a1 + 16) + 984LL);
  if ( v71 == *(_OWORD **)(*(_QWORD *)(a1 + 16) + 992LL) )
  {
    sub_1803E02E0(a1: v70, a2: v71, a3: &v73);
  }
  else
  {
    *v71 = v73;
    *(_QWORD *)(v70 + 8) += 16LL;
  }
}
```
