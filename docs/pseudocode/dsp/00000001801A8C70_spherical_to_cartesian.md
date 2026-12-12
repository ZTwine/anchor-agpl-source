# `spherical_to_cartesian`

- **地址**：`0x1801a8c70`
- **大小**：650 字节
- **模块**：dsp

**地址**：`0x1801a8c70`  
**范围**：`0x1801a8c70` – `0x1801a8efa`（650 字节）  
**伪代码行数**：110  
**模块**：`dsp`  
**说明**：⭐ 真正的球坐标→直角坐标


---

## 伪代码（Hex-Rays）

```c
float *__fastcall sub_1801A8C70(float *a1, float *a2, float a3)
{
  float v3; // xmm6_4
  float v7; // xmm8_4
  float v8; // xmm0_4
  float v9; // xmm8_4
  __int16 v10; // ax
  float *v11; // rdx
  float *v12; // rax
  int *v13; // rcx
  float v14; // xmm6_4
  float v15; // xmm7_4
  float v16; // xmm10_4
  float v17; // xmm9_4
  float v18; // xmm0_4
  double v19; // xmm2_8
  float v20; // xmm8_4
  __m128 *v21; // rax
  float *v22; // rbx
  __int16 v23; // ax
  float *v24; // rdx
  float *v25; // rax
  int *v26; // rcx
  bool v27; // cc
  float v28; // xmm0_4
  float v29; // xmm6_4
  __int16 v30; // ax
  float *v31; // rdx
  float *v32; // rax
  float *v33; // rcx
  float v34; // xmm2_4
  int v36; // [rsp+28h] [rbp-79h] BYREF
  int v37; // [rsp+30h] [rbp-71h] BYREF
  int v38; // [rsp+38h] [rbp-69h] BYREF
  int v39; // [rsp+40h] [rbp-61h] BYREF
  float v40; // [rsp+48h] [rbp-59h] BYREF
  float v41; // [rsp+50h] [rbp-51h] BYREF
  int v42; // [rsp+58h] [rbp-49h] BYREF
  float v43; // [rsp+60h] [rbp-41h] BYREF
  __m128 v44; // [rsp+68h] [rbp-39h] BYREF
  __m128 v45[8]; // [rsp+78h] [rbp-29h] BYREF

  v3 = *a2;
  if ( fdclass(X: *a2) > 0 )
    v3 = 0.0;
  v7 = remainderf(X: v3, Y: 360.0);
  v8 = a2[1];
  v9 = v7 * 0.017453292;
  v36 = 1119092736;
  v40 = v8;
  v37 = -1028390912;
  v10 = fdclass(X: v8);
  v11 = &v40;
  if ( v10 > 0 )
    v11 = (float *)&v37;
  v12 = (float *)&v36;
  v13 = &v37;
  if ( *v11 >= -90.0 )
    v13 = (int *)v11;
  if ( *v11 <= 90.0 )
    v12 = (float *)v13;
  v14 = *v12 * 0.017453292;
  v15 = cosf(X: v14);
  v16 = sinf(X: v9) * v15;
  v17 = sinf(X: v14);
  v18 = cosf(X: v9);
  *(_QWORD *)&v19 = _mm_load_si128((const __m128i *)&xmmword_18042DF50).m128i_u64[0];
  v44.m128_i32[0] = 981668463;
  v20 = (float)-v18 * v15;
  v44.m128_i32[1] = LODWORD(v16) & LODWORD(v19);
  v44.m128_i32[2] = LODWORD(v17) & LODWORD(v19);
  v44.m128_i32[3] = LODWORD(v20) & LODWORD(v19);
  v21 = sub_18040CFE0(a1: &v44, a2: v45, a3: v19);
  v41 = a3;
  v22 = (float *)v21;
  v42 = 1112014848;
  v38 = 981668463;
  v23 = fdclass(X: a3);
  v39 = 0;
  v24 = &v41;
  if ( v23 > 0 )
    v24 = (float *)&v38;
  v25 = (float *)&v42;
  v26 = &v38;
  if ( *v24 >= 0.001 )
    v26 = (int *)v24;
  v27 = *v24 <= 50.0;
  v28 = a2[2];
  v43 = v28;
  if ( v27 )
    v25 = (float *)v26;
  v29 = fminf(*v25 / *v22, 86.610001);
  v36 = LODWORD(v29);
  v30 = fdclass(X: v28);
  v31 = &v43;
  v27 = v30 <= 0;
  v32 = (float *)&v36;
  if ( !v27 )
    v31 = (float *)&v39;
  v33 = (float *)&v39;
  if ( *v31 >= 0.0 )
    v33 = v31;
  if ( *v31 <= v29 )
    v32 = v33;
  v34 = *v32;
  *a1 = v34 * v16;
  a1[1] = v34 * v17;
  a1[2] = v34 * v20;
  return a1;
}
```
