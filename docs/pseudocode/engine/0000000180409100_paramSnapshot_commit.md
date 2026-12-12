# `paramSnapshot_commit`

- **地址**：`0x180409100`
- **大小**：522 字节
- **模块**：engine

**地址**：`0x180409100`  
**范围**：`0x180409100` – `0x18040930a`（522 字节）  
**伪代码行数**：111  
**模块**：`engine`  
**说明**：参数快照提交（memcpy 0x578）


---

## 伪代码（Hex-Rays）

```c
void *__fastcall sub_180409100(__int64 a1, _BYTE *a2)
{
  unsigned __int32 v4; // xmm4_4
  int *v5; // rcx
  __m128i v6; // xmm3
  __int64 i; // rdx
  int v8; // xmm0_4
  float *v9; // rax
  int v10; // xmm1_4
  int v11; // xmm0_4
  bool v12; // cc
  int v13; // xmm1_4
  int v14; // xmm1_4
  int v15; // xmm0_4
  float v16; // xmm2_4
  float *v17; // rax
  float v18; // xmm2_4
  int v19; // xmm1_4
  int v20; // xmm1_4
  int v21; // xmm0_4
  float v22; // xmm3_4
  float *v23; // rax
  float v24; // xmm3_4
  int v25; // xmm1_4
  int v26; // xmm0_4
  float v27; // xmm2_4
  int *v28; // rax
  float v29; // xmm2_4
  void *result; // rax
  int v31; // [rsp+30h] [rbp+8h] BYREF
  int v32; // [rsp+38h] [rbp+10h] BYREF

  _InterlockedIncrement((volatile signed __int32 *)(a1 + 6272));
  if ( *(_BYTE *)(a1 + 6169) == 0 )
  {
    *(_BYTE *)(a1 + 41380) = 1;
    *(_DWORD *)(a1 + 43880) = 0;
    if ( *(_BYTE *)(a1 + 47561) != 0 )
    {
      _InterlockedIncrement((volatile signed __int32 *)(a1 + 47376));
      *(_BYTE *)(a1 + 47561) = 0;
    }
    *(_DWORD *)(a1 + 47544) = 1065353216;
  }
  _InterlockedExchange((volatile __int32 *)(a1 + 6264), 0);
  _InterlockedExchange((volatile __int32 *)(a1 + 6276), 1);
  _InterlockedExchange((volatile __int32 *)(a1 + 6184), 1065353216);
  _InterlockedExchange((volatile __int32 *)(a1 + 6328), 0);
  _InterlockedExchange((volatile __int32 *)(a1 + 6304), 1065353216);
  _InterlockedExchange((volatile __int32 *)(a1 + 6308), *(_DWORD *)(a1 + 47524));
  _InterlockedExchange((volatile __int32 *)(a1 + 6324), 0);
  _InterlockedExchange((volatile __int32 *)(a1 + 6332), 0);
  *(_BYTE *)(a1 + 6336) = a2[36];
  sub_180409310(a1);
  v4 = _mm_load_si128((const __m128i *)&xmmword_18042DF50).m128i_u32[0];
  v5 = (int *)(a1 + 45228);
  v6.m128i_i32[0] = 0;
  for ( i = 32; i != 0; --i )
  {
    v8 = *v5;
    v9 = (float *)&v31;
    v10 = v5[128] & v4;
    v5 += 4;
    v31 = v10;
    v11 = v8 & v4;
    v12 = *(float *)&v10 <= *(float *)&v11;
    v13 = v5[125];
    v32 = v11;
    v14 = v13 & v4;
    if ( v12 )
      v9 = (float *)&v32;
    v15 = *(v5 - 3) & v4;
    v12 = *(float *)&v14 <= *(float *)&v15;
    v16 = *v9;
    v17 = (float *)&v31;
    v31 = v14;
    v18 = fmaxf(v16, *(float *)v6.m128i_i32);
    v19 = v5[126];
    if ( v12 )
      v17 = (float *)&v32;
    v32 = v15;
    v20 = v19 & v4;
    v21 = *(v5 - 2) & v4;
    v22 = *v17;
    v23 = (float *)&v31;
    v12 = *(float *)&v20 <= *(float *)&v21;
    v31 = v20;
    v24 = fmaxf(v22, v18);
    v25 = v5[127];
    if ( v12 )
      v23 = (float *)&v32;
    v32 = v21;
    v26 = *(v5 - 1) & v4;
    v27 = *v23;
    v28 = &v31;
    v29 = fmaxf(v27, v24);
    v31 = v25 & v4;
    if ( COERCE_FLOAT(v25 & v4) <= *(float *)&v26 )
      v28 = &v32;
    v32 = v26;
    v6 = (__m128i)(unsigned int)*v28;
    *(float *)v6.m128i_i32 = fmaxf(*(float *)v6.m128i_i32, v29);
  }
  _InterlockedExchange((volatile __int32 *)(a1 + 6172), _mm_cvtsi128_si32(v6));
  _InterlockedExchange((volatile __int32 *)(a1 + 6176), _mm_cvtsi128_si32(v6));
  _InterlockedExchange((volatile __int32 *)(a1 + 6180), 0);
  result = memcpy(a1: (void *)(a1 + 42480), Src: a2, Size: 0x578u);
  *(_BYTE *)(a1 + 6169) = 1;
  _InterlockedIncrement((volatile signed __int32 *)(a1 + 6272));
  return result;
}
```
