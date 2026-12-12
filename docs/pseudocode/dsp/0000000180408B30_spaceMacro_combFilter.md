# `spaceMacro_combFilter`

- **地址**：`0x180408b30`
- **大小**：1480 字节
- **模块**：dsp

**地址**：`0x180408b30`  
**范围**：`0x180408b30` – `0x1804090f8`（1480 字节）  
**伪代码行数**：203  
**模块**：`dsp`  
**说明**：⭐ 空间宏梳状滤波器


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_180408B30(__int64 *a1, __int64 a2, float *a3, int a4, float a5)
{
  float *v5; // rdi
  __int64 v8; // rsi
  __int64 v9; // r9
  __int64 v10; // r10
  _DWORD *v11; // r8
  unsigned __int64 v12; // r11
  int v13; // eax
  double v14; // rcx
  __int64 v15; // rdx
  double v16; // rcx
  __int64 v17; // rdx
  double v18; // rcx
  __int64 v19; // rdx
  __int64 v20; // r14
  float *v21; // r8
  __int64 v22; // rsi
  int v23; // eax
  __int64 v24; // rax
  double v25; // xmm2_8
  __m128 v26; // xmm11
  __m128 v27; // xmm10
  float v28; // xmm0_4
  double v29; // xmm0_8
  double v30; // xmm2_8
  double v31; // xmm0_8
  double v32; // xmm2_8
  float v33; // xmm0_4
  unsigned __int32 v34; // xmm9_4
  __int64 v35; // r14
  int v36; // xmm13_4
  float *v37; // r8
  float v38; // xmm14_4
  float v39; // xmm7_4
  float v40; // xmm6_4
  __int64 i; // rdx
  int *v42; // rcx
  float v43; // xmm8_4
  float *v44; // rax
  float v45; // xmm4_4
  float v46; // xmm1_4
  __int64 v47; // r10
  __int64 v48; // rcx
  float v49; // xmm5_4
  float v50; // xmm3_4
  float v51; // xmm2_4
  int v52; // [rsp+20h] [rbp-168h] BYREF
  int v53; // [rsp+24h] [rbp-164h] BYREF
  _DWORD v54[4]; // [rsp+28h] [rbp-160h] BYREF
  _DWORD v55[4]; // [rsp+38h] [rbp-150h] BYREF
  __m128 v56; // [rsp+48h] [rbp-140h]
  _QWORD v57[4]; // [rsp+58h] [rbp-130h] BYREF
  char v58[56]; // [rsp+78h] [rbp-110h] BYREF

  v5 = a3;
  if ( *a1 != 0 )
  {
    v8 = a4;
    if ( a5 > 0.0 )
    {
      v24 = sub_1804025E0(a1: v58);
      v25 = *((double *)a1 + 6);
      v26 = *(__m128 *)(v24 + 32);
      v27 = *(__m128 *)(v24 + 16);
      v56 = *(__m128 *)v24;
      *(__m128 *)v57 = v27;
      *(__m128 *)&v57[2] = v26;
      v28 = v25 * 0.001 * _mm_shuffle_ps(v56, v56, 255).m128_f32[0];
      *(float *)v54 = v28;
      v29 = expm1(X: fmin(v25 * 0.45, _mm_shuffle_ps(v26, v26, 85).m128_f32[0]) * -6.283185307179586 / v25);
      v30 = *((double *)a1 + 6);
      *(float *)&v29 = -v29;
      v55[0] = LODWORD(v29);
      *(float *)&v29 = v30 * 0.001 * v27.m128_f32[0];
      v54[1] = LODWORD(v29);
      v31 = expm1(X: fmin(v30 * 0.45, _mm_shuffle_ps(v26, v26, 170).m128_f32[0]) * -6.283185307179586 / v30);
      v32 = *((double *)a1 + 6);
      *(float *)&v31 = -v31;
      v55[1] = LODWORD(v31);
      *(float *)&v31 = v32 * 0.001 * _mm_shuffle_ps(v27, v27, 85).m128_f32[0];
      v54[2] = LODWORD(v31);
      v33 = -expm1(X: fmin(v32 * 0.45, _mm_shuffle_ps(v26, v26, 255).m128_f32[0]) * -6.283185307179586 / v32);
      *(float *)&v55[2] = v33;
      if ( v8 > 0 )
      {
        v34 = _mm_load_si128((const __m128i *)&xmmword_18042DF50).m128i_u32[0];
        v35 = a2 - (_QWORD)v5;
        v53 = 1182791680;
        v52 = 1065353216;
        do
        {
          v36 = *(_DWORD *)((char *)v5 + v35);
          v37 = (float *)(a1 + 4);
          v38 = *v5;
          v39 = 0.0;
          v40 = 0.0;
          for ( i = 0; i < 3; ++i )
          {
            v42 = &v52;
            v43 = *(float *)((char *)v37 + (char *)v55 - (char *)a1 - 32);
            v44 = (float *)&v53;
            v45 = *(float *)((char *)v37 + (char *)&v57[1] - (char *)a1 - 32);
            v46 = (float)((float)(*(float *)((char *)v37 + (char *)v54 - (char *)a1 - 32) - *v37) * *((float *)a1 + 14))
                + *v37;
            *v37 = v46;
            if ( v46 >= 1.0 )
              v42 = (int *)v37;
            if ( v46 <= 16382.0 )
              v44 = (float *)v42;
            v47 = ((unsigned __int16)*((_DWORD *)a1 + 11) - (unsigned __int16)(int)*v44) & 0x3FFF;
            v48 = ((_WORD)v47 - 1) & 0x3FFF;
            v49 = *v44 - (float)(int)*v44;
            v50 = (float)((float)((float)((float)(v49 * *(float *)(*a1 + 4 * v48))
                                        + (float)((float)(1.0 - v49) * *(float *)(*a1 + 4 * v47)))
                                - *(float *)&a1[i + 1])
                        * v43)
                + *(float *)&a1[i + 1];
            *(float *)&a1[i + 1] = v50;
            if ( COERCE_FLOAT(LODWORD(v50) & v34) < 9.9999997e-21 )
            {
              LODWORD(a1[i + 1]) = 0;
              v50 = 0.0;
            }
            v39 = v39 + (float)(v45 * v50);
            v51 = (float)((float)((float)((float)((float)(1.0 - v49) * *(float *)(*a1 + 4 * v47 + 0x10000))
                                        + (float)(v49 * *(float *)(*a1 + 4 * v48 + 0x10000)))
                                - *((float *)&a1[i + 1] + 1))
                        * v43)
                + *((float *)&a1[i + 1] + 1);
            *((float *)&a1[i + 1] + 1) = v51;
            if ( COERCE_FLOAT(LODWORD(v51) & v34) < 9.9999997e-21 )
            {
              HIDWORD(a1[i + 1]) = 0;
              v51 = 0.0;
            }
            ++v37;
            v40 = v40 + (float)(v45 * v51);
          }
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11)) = v36;
          *(float *)(*a1 + 4LL * *((int *)a1 + 11) + 0x10000) = v38;
          *((_DWORD *)a1 + 11) = ((unsigned __int16)*((_DWORD *)a1 + 11) + 1) & 0x3FFF;
          *(float *)((char *)v5 + v35) = v39 + *(float *)((char *)v5 + v35);
          *v5 = v40 + *v5;
          ++v5;
          --v8;
        }
        while ( v8 != 0 );
      }
    }
    else
    {
      v9 = 0;
      if ( v8 >= 4 )
      {
        v10 = a2 - (_QWORD)a3;
        v11 = a3 + 1;
        v12 = ((unsigned __int64)(v8 - 4) >> 2) + 1;
        v9 = 4 * v12;
        do
        {
          v13 = *(_DWORD *)((char *)v11 + v10 - 4);
          v11 += 4;
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11)) = v13;
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11) + 0x10000) = *(v11 - 5);
          v14 = *(double *)a1;
          v15 = ((unsigned __int16)*((_DWORD *)a1 + 11) + 1) & 0x3FFF;
          *((_DWORD *)a1 + 11) = v15;
          *(_DWORD *)(*(_QWORD *)&v14 + 4 * v15) = *(_DWORD *)((char *)v11 + v10 - 16);
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11) + 0x10000) = *(v11 - 4);
          v16 = *(double *)a1;
          v17 = ((unsigned __int16)*((_DWORD *)a1 + 11) + 1) & 0x3FFF;
          *((_DWORD *)a1 + 11) = v17;
          *(_DWORD *)(*(_QWORD *)&v16 + 4 * v17) = *(_DWORD *)((char *)v11 + v10 - 12);
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11) + 0x10000) = *(v11 - 3);
          v18 = *(double *)a1;
          v19 = ((unsigned __int16)*((_DWORD *)a1 + 11) + 1) & 0x3FFF;
          *((_DWORD *)a1 + 11) = v19;
          *(_DWORD *)(*(_QWORD *)&v18 + 4 * v19) = *(_DWORD *)((char *)v11 + v10 - 8);
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11) + 0x10000) = *(v11 - 2);
          *((_DWORD *)a1 + 11) = ((unsigned __int16)*((_DWORD *)a1 + 11) + 1) & 0x3FFF;
          --v12;
        }
        while ( v12 != 0 );
      }
      if ( v9 < v8 )
      {
        v20 = a2 - (_QWORD)v5;
        v21 = &v5[v9];
        v22 = v8 - v9;
        do
        {
          v23 = *(_DWORD *)((char *)v21++ + v20);
          *(_DWORD *)(*a1 + 4LL * *((int *)a1 + 11)) = v23;
          *(float *)(*a1 + 4LL * *((int *)a1 + 11) + 0x10000) = *(v21 - 1);
          *((_DWORD *)a1 + 11) = ((unsigned __int16)*((_DWORD *)a1 + 11) + 1) & 0x3FFF;
          --v22;
        }
        while ( v22 != 0 );
      }
    }
  }
}
```
