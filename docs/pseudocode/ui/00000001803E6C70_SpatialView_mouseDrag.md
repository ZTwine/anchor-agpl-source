# `SpatialView_mouseDrag`

- **地址**：`0x1803e6c70`
- **大小**：1083 字节
- **模块**：ui

**地址**：`0x1803e6c70`  
**范围**：`0x1803e6c70` – `0x1803e70ab`（1083 字节）  
**伪代码行数**：194  
**模块**：`ui`  
**说明**：SpatialView::mouseDrag


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1803E6C70(__int64 a1, float *a2)
{
  __int64 result; // rax
  char v4; // bl
  float v5; // xmm1_4
  float v6; // xmm7_4
  float v7; // xmm8_4
  float v8; // xmm6_4
  float v9; // xmm0_4
  float v10; // xmm8_4
  float v11; // xmm6_4
  __int64 v12; // rbx
  __int64 v13; // rax
  char v14; // al
  char v15; // si
  __int64 v16; // rbx
  float v17; // xmm0_4
  char v18; // al
  bool v19; // r9
  __int64 v20; // rax
  char v21; // al
  __m128 v22; // xmm1
  float v23; // edx
  __int64 v24; // rcx
  __m128 v25; // xmm3
  float v26; // xmm1_4
  float v27; // xmm7_4
  float v28; // xmm7_4
  float v29; // xmm1_4
  float v30; // xmm6_4
  __int64 v31; // [rsp+38h] [rbp-29h] BYREF
  int v32; // [rsp+40h] [rbp-21h]
  int v33; // [rsp+48h] [rbp-19h]
  float v34[4]; // [rsp+58h] [rbp-9h] BYREF
  _QWORD v35[2]; // [rsp+68h] [rbp+7h] BYREF
  _UNKNOWN *retaddr; // [rsp+C0h] [rbp+5Fh] BYREF

  result = (__int64)&retaddr;
  v4 = 0;
  v33 = 0;
  if ( *(_BYTE *)(a1 + 1094) != 0 )
  {
    v5 = a2[1] - *(float *)(a1 + 1012);
    v6 = *a2 - *(float *)(a1 + 1008);
    *(_QWORD *)(a1 + 1008) = *(_QWORD *)a2;
    v7 = a2[1] - *(float *)(a1 + 1004);
    v8 = *a2 - *(float *)(a1 + 1000);
    *(float *)(a1 + 1016) = v8;
    *(float *)(a1 + 1020) = v7;
    result = *(unsigned int *)(a1 + 1068);
    if ( (int)result <= 0 )
    {
      if ( *(_BYTE *)(a1 + 1095) != 0 || *(int *)(a1 + 3316) >= 0 )
      {
        return sub_1803E3120(a1, a2: *(_QWORD *)(a1 + 1016));
      }
      else
      {
        v26 = v5 * 0.0060000001;
        v27 = v6 * 0.0080000004;
        if ( *(_DWORD *)(a1 + 868) == 0 )
        {
          v28 = v27 + *(float *)(a1 + 752);
          *(float *)(a1 + 752) = v28;
          v29 = v26 + *(float *)(a1 + 756);
          v30 = 0.20943952;
          if ( v29 >= 0.20943952 )
            v30 = fminf(1.25, v29);
          *(float *)(a1 + 756) = v30;
          *(float *)(a1 + 728) = cosf(X: v28);
          *(float *)(a1 + 732) = sinf(X: v28);
          *(float *)(a1 + 736) = cosf(X: v30);
          *(float *)(a1 + 740) = sinf(X: v30);
          sub_1803F0360(a1);
          *(_BYTE *)(a1 + 1102) = 1;
          return sub_18018ABE0(a1);
        }
      }
    }
    else
    {
      if ( *(_BYTE *)(a1 + 1098) != 0 )
        v9 = 0.1;
      else
        v9 = 1.0;
      v10 = v7 * v9;
      v11 = v8 * v9;
      if ( (_DWORD)result != 6 )
        goto LABEL_10;
      v12 = *(_QWORD *)(a1 + 528);
      sub_180032590(a1: v35, a2: 0);
      __wind
      {
        v33 = 1;
        sub_18002FF20(a1: &v31, a2: "uiUnlockShape");
        __wind
        {
          v33 = 3;
          v13 = sub_180143E70(a1: v12 + 408, a2: v34, a3: &v31, a4: v35);
          v4 = 7;
          v14 = sub_180034460(a1: v13);
        }
        __unwind
        {
          if ( (v33 & 2) != 0 )
          {
            v33 &= ~2u;
            sub_180032FC0(a1: &v31);
          }
        }
      }
      __unwind
      {
        if ( (v33 & 1) != 0 )
        {
          v33 &= ~1u;
          sub_180033B40(a1: v35);
        }
      }
      if ( v14 != 0 )
        v15 = 1;
      else
LABEL_10:
        v15 = 0;
      if ( (v4 & 4) != 0 )
      {
        v4 &= ~4u;
        sub_180033B40(a1: v34);
      }
      if ( (v4 & 2) != 0 )
      {
        v4 &= ~2u;
        sub_180032FC0(a1: &v31);
      }
      if ( (v4 & 1) != 0 )
        sub_180033B40(a1: v35);
      if ( v15 != 0 )
      {
        v16 = *(_QWORD *)(a1 + 528);
        remainderf(X: (float)((float)(v11 - v10) * 0.44999999) + *(float *)(a1 + 1088), Y: 360.0);
        sub_1803526E0(a1: v16);
        return sub_18018ABE0(a1);
      }
      if ( *(_DWORD *)(a1 + 1068) == 5 )
      {
        v17 = expf(X: (float)(v11 - v10) * 0.0080000004);
        if ( fdclass(X: v17 * *(float *)(a1 + 1084)) <= 0 )
        {
          sub_180352AB0(a1: *(_QWORD *)(a1 + 528));
          return sub_18018ABE0(a1);
        }
      }
      else
      {
        v18 = *(_BYTE *)(a1 + 1097);
        if ( *(_BYTE *)(a1 + 1095) != 0 )
        {
          v19 = v18 != 0 && *(_DWORD *)(a1 + 868) == 0;
          v20 = sub_1803E46C0(a1, a2: (unsigned int)v34, a3: LODWORD(v11), a4: v19, a5: 0);
        }
        else
        {
          v21 = v18 != 0 && *(_DWORD *)(a1 + 868) == 0;
          v22 = (__m128)*(unsigned __int64 *)(a1 + 1024);
          LODWORD(v31) = *(_QWORD *)(a1 + 1024);
          v35[0] = v22.m128_u64[0];
          HIDWORD(v31) = _mm_shuffle_ps(v22, v22, 85).m128_u32[0];
          v32 = *(_DWORD *)(a1 + 1032);
          v20 = sub_1803E3670(
                  a1: (int)a1 + 792,
                  a2: (unsigned int)v35,
                  a3: (unsigned int)&v31,
                  a4: LODWORD(v11),
                  a5: v21);
        }
        v31 = *(_QWORD *)v20;
        v23 = *(float *)(v20 + 8);
        v24 = *(_QWORD *)(a1 + 528);
        v25 = (__m128)*(unsigned __int64 *)(a1 + 1072);
        v34[0] = *(float *)&v31 + v25.m128_f32[0];
        v34[1] = *((float *)&v31 + 1) + _mm_shuffle_ps(v25, v25, 85).m128_f32[0];
        v34[2] = v23 + *(float *)(a1 + 1080);
        if ( *(_BYTE *)(a1 + 1095) != 0 )
        {
          sub_18034D640(a1: v24, a2: v34, a3: 1);
          return sub_18018ABE0(a1);
        }
        sub_180353140(a1: v24, a2: v34);
      }
      return sub_18018ABE0(a1);
    }
  }
  return result;
}
```
