# `SpatialView_mouseWheelMove`

- **地址**：`0x1803e7650`
- **大小**：188 字节
- **模块**：ui

**地址**：`0x1803e7650`  
**范围**：`0x1803e7650` – `0x1803e770c`（188 字节）  
**伪代码行数**：25  
**模块**：`ui`  
**说明**：SpatialView::mouseWheelMove


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1803E7650(__int64 a1, __int64 a2, __int64 a3)
{
  float v5; // xmm0_4
  float v6; // xmm1_4
  char v7; // [rsp+30h] [rbp+8h] BYREF

  if ( *(_BYTE *)(a1 + 1094) != 0 && (*(_DWORD *)sub_180303270(a1: &v7) & 0x1F0) == 0 )
  {
    sub_1803E3D90(a1);
    *(_WORD *)(a1 + 520) = 0;
    *(_QWORD *)(a1 + 512) = 0;
    *(_WORD *)(a1 + 1097) = 0;
  }
  if ( *(_BYTE *)(a1 + 1094) == 0 )
  {
    v5 = expf(X: *(float *)(a3 + 4)) * *(float *)(a1 + 764);
    v6 = *(float *)(a1 + 768) * 0.64999998;
    if ( v6 <= v5 )
      v6 = fminf(*(float *)(a1 + 768) * 1.25, v5);
    *(float *)(a1 + 764) = v6;
    sub_1803F0360(a1);
    *(_BYTE *)(a1 + 1102) = 1;
    sub_18018ABE0(a1);
  }
}
```
