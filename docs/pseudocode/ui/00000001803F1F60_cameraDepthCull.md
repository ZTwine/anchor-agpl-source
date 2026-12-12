# `cameraDepthCull`

- **地址**：`0x1803f1f60`
- **大小**：140 字节
- **模块**：ui

**地址**：`0x1803f1f60`  
**范围**：`0x1803f1f60` – `0x1803f1fec`（140 字节）  
**伪代码行数**：26  
**模块**：`ui`  
**说明**：相机后方剔除（depth>0.2）


---

## 伪代码（Hex-Rays）

```c
__m128 __fastcall sub_1803F1F60(__int64 a1, float *a2)
{
  __m128 v2; // xmm3

  v2 = _mm_shuffle_ps((__m128)*(unsigned __int64 *)a2, (__m128)*(unsigned __int64 *)a2, 85);
  if ( *(_DWORD *)(a1 + 720) != 0 )
  {
    return (__m128)0x41200000u;
  }
  else
  {
    v2.m128_f32[0] = (float)((float)((float)(v2.m128_f32[0]
                                           - _mm_shuffle_ps(
                                               (__m128)*(unsigned __int64 *)(a1 + 780),
                                               (__m128)*(unsigned __int64 *)(a1 + 780),
                                               85).m128_f32[0])
                                   * (float)-*(float *)(a1 + 740))
                           - (float)((float)((float)((float)(a2[2] - *(float *)(a1 + 788)) * *(float *)(a1 + 728))
                                           + (float)((float)(COERCE_FLOAT(*(_QWORD *)a2)
                                                           - COERCE_FLOAT(*(_QWORD *)(a1 + 780)))
                                                   * *(float *)(a1 + 732)))
                                   * *(float *)(a1 + 736)))
                   + *(float *)(a1 + 760);
    return v2;
  }
}
```
