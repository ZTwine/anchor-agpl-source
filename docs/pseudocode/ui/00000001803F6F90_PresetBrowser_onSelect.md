# `PresetBrowser_onSelect`

- **地址**：`0x1803f6f90`
- **大小**：77 字节
- **模块**：ui

**地址**：`0x1803f6f90`  
**范围**：`0x1803f6f90` – `0x1803f6fdd`（77 字节）  
**伪代码行数**：15  
**模块**：`ui`  
**说明**：选中回调


---

## 伪代码（Hex-Rays）

```c
unsigned __int64 __fastcall sub_1803F6F90(unsigned __int64 a1, int a2)
{
  unsigned __int64 result; // rax
  __int64 v3; // r8

  result = a1;
  if ( *(_BYTE *)(a1 - 176 + 3696) == 0 && a2 >= 0 )
  {
    v3 = *(_QWORD *)(a1 + 3496) - *(_QWORD *)(a1 + 3488);
    result = (unsigned __int64)((unsigned __int128)(v3 * (__int128)0x2AAAAAAAAAAAAAABLL) >> 64) >> 63;
    if ( a2 < (int)(v3 / 48) )
      return sub_1803F6570();
  }
  return result;
}
```
