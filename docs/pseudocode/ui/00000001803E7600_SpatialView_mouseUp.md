# `SpatialView_mouseUp`

- **地址**：`0x1803e7600`
- **大小**：74 字节
- **模块**：ui

**地址**：`0x1803e7600`  
**范围**：`0x1803e7600` – `0x1803e764a`（74 字节）  
**伪代码行数**：7  
**模块**：`ui`  
**说明**：SpatialView::mouseUp


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1803E7600(__int64 a1)
{
  *(_WORD *)(a1 + 520) = 0;
  *(double *)(a1 + 512) = sub_18003E870() + 400.0;
  sub_1803E3D90(a1);
  *(double *)(a1 + 2232) = sub_18003E870() + 400.0;
}
```
