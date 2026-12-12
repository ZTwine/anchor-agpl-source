# `rebuildSpatialContext`

- **地址**：`0x1804058e0`
- **大小**：146 字节
- **模块**：engine

**地址**：`0x1804058e0`  
**范围**：`0x1804058e0` – `0x180405972`（146 字节）  
**伪代码行数**：24  
**模块**：`engine`  
**说明**：重建空间化上下文（HRTF 切换）


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1804058E0(__int64 a1)
{
  __int64 result; // rax

  _InterlockedIncrement((volatile signed __int32 *)(a1 + 5976));
  *(_DWORD *)(a1 + 5988) = 0;
  *(_QWORD *)(a1 + 5992) = 0;
  _InterlockedExchange((volatile __int32 *)(a1 + 5980), 0);
  result = (unsigned int)_InterlockedExchange((volatile __int32 *)(a1 + 5984), 0);
  *(_DWORD *)(a1 + 5988) = 0;
  *(_DWORD *)(a1 + 6016) = 2139095039;
  *(_DWORD *)(a1 + 6008) = 2139095039;
  *(_DWORD *)(a1 + 6000) = 2139095039;
  *(_DWORD *)(a1 + 6020) = -8388609;
  *(_DWORD *)(a1 + 6012) = -8388609;
  *(_DWORD *)(a1 + 6004) = -8388609;
  *(_QWORD *)(a1 + 6048) = 0;
  *(_QWORD *)(a1 + 6040) = 0;
  *(_QWORD *)(a1 + 6032) = 0;
  *(_DWORD *)(a1 + 6024) = 0;
  *(_QWORD *)(a1 + 6056) = 0;
  _InterlockedIncrement((volatile signed __int32 *)(a1 + 5976));
  return result;
}
```
