# `unprojectDirection`

- **地址**：`0x1803e46c0`
- **大小**：752 字节
- **模块**：ui

**地址**：`0x1803e46c0`  
**范围**：`0x1803e46c0` – `0x1803e49b0`（752 字节）  
**伪代码行数**：97  
**模块**：`ui`  
**说明**：方向向量反投影


---

## 伪代码（Hex-Rays）

```c
float *__fastcall sub_1803E46C0(__int64 a1, float *a2, __int64 a3, char a4, int a5)
{
  int v6; // r8d
  float v8; // xmm7_4
  int v9; // ecx
  float v10; // xmm0_4
  float v11; // xmm8_4
  float v12; // xmm6_4
  float v13; // xmm0_4
  float v14; // xmm6_4
  float v15; // xmm4_4
  float v16; // xmm5_4
  _BYTE v19[12]; // [rsp+28h] [rbp-80h]

  v6 = *(_DWORD *)(a1 + 868);
  if ( v6 == 1 || v6 == 2 )
  {
    v9 = *(_DWORD *)(a1 + 820);
    if ( *(_DWORD *)(a1 + 824) < v9 )
      v9 = *(_DWORD *)(a1 + 824);
    v8 = 1.0
       / fmaxf(
           fmaxf((float)((float)((float)v9 * 0.5) * *(float *)(a1 + 840)) / *(float *)(a1 + 800), 0.0099999998),
           0.000099999997);
  }
  else
  {
    v8 = 0.0099999998;
  }
  if ( a5 <= 0 )
  {
    if ( v6 == 1 )
    {
      *a2 = *(float *)&a3 * v8;
      a2[2] = *((float *)&a3 + 1) * v8;
    }
    else
    {
      if ( v6 == 2 )
      {
        *a2 = 0.0;
        a2[1] = (float)-*((float *)&a3 + 1) * v8;
        a2[2] = *(float *)&a3 * v8;
        return a2;
      }
      if ( a4 != 0 )
      {
        *a2 = 0.0;
        a2[2] = 0.0;
        a2[1] = (float)-*((float *)&a3 + 1) * v8;
        return a2;
      }
      v15 = *(float *)(a1 + 804) - (float)(*(float *)(a1 + 808) * 0.0);
      v16 = (float)(*(float *)(a1 + 804) * 0.0) - *(float *)(a1 + 808);
      *a2 = (float)((float)(v15 * *(float *)&a3) - (float)(v16 * *((float *)&a3 + 1))) * v8;
      a2[2] = (float)((float)(v15 * *((float *)&a3 + 1)) + (float)(v16 * *(float *)&a3)) * v8;
    }
    a2[1] = 0.0;
    return a2;
  }
  if ( a5 == 1 )
  {
    *(_QWORD *)v19 = 1065353216;
    *(_DWORD *)&v19[8] = 0;
  }
  else if ( a5 == 2 )
  {
    *(_DWORD *)v19 = 0;
    *(_QWORD *)&v19[4] = 1065353216;
  }
  else
  {
    *(_QWORD *)v19 = 0;
    *(_DWORD *)&v19[8] = 1065353216;
  }
  v10 = *(float *)(a1 + 808);
  v11 = (float)(*(float *)(a1 + 804) * *(float *)v19) - (float)(v10 * *(float *)&v19[8]);
  v12 = -(float)((float)(*(float *)&v19[4] * *(float *)(a1 + 812))
               - (float)((float)((float)(*(float *)(a1 + 804) * *(float *)&v19[8]) + (float)(v10 * *(float *)v19))
                       * *(float *)(a1 + 816)));
  v13 = hypotf(X: v11, Y: v12);
  if ( v13 <= 0.001 )
  {
    *(_QWORD *)v19 = 0;
    *(_DWORD *)&v19[8] = -1082130432;
  }
  else
  {
    v14 = (float)((float)((float)(v12 * *((float *)&a3 + 1)) + (float)(v11 * *(float *)&a3)) / v13) * v8;
    *(float *)v19 = v14 * *(float *)v19;
    *(float *)&v19[4] = v14 * *(float *)&v19[4];
    *(float *)&v19[8] = v14 * *(float *)&v19[8];
  }
  *(_QWORD *)a2 = *(_QWORD *)v19;
  a2[2] = *(float *)&v19[8];
  return a2;
}
```
