# `resetToDefaults`

- **地址**：`0x1801a8f00`
- **大小**：1080 字节
- **模块**：engine

**地址**：`0x1801a8f00`  
**范围**：`0x1801a8f00` – `0x1801a9338`（1080 字节）  
**伪代码行数**：73  
**模块**：`engine`  
**说明**：重置默认值（spatialV4/V5/syncMigrated）


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1801A8F00(__int64 a1)
{
  int v2; // edx
  int v3; // ecx
  bool v4; // zf
  __int64 v5; // [rsp+70h] [rbp+8h] BYREF

  v5 = a1;
  EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
  v2 = *(_DWORD *)(a1 + 52440);
  *(_DWORD *)(a1 + 52440) = v2 + 1;
  if ( v2 == 0 )
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
  __wind
  {
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    *(_BYTE *)(a1 + 58208) = 0;
    *(_BYTE *)(a1 + 54363) = 1;
    *(_BYTE *)(a1 + 54364) = 1;
    *(_BYTE *)(a1 + 54365) = 0;
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    sub_1801AD550(a1);
    EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
    v3 = *(_DWORD *)(a1 + 52440);
    *(_DWORD *)(a1 + 52440) = v3 + 1;
    if ( v3 == 0 )
      _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
    _InterlockedExchange64((volatile __int64 *)(a1 + 54320), *(_QWORD *)(a1 + 54328));
    _InterlockedExchange((volatile __int32 *)(a1 + 54308), 0);
    _InterlockedExchange((volatile __int32 *)(a1 + 54312), 0);
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 54316));
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 54348));
    v4 = (*(_DWORD *)(a1 + 52440))-- == 1;
    if ( v4 )
      _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
    LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
  }
  __unwind
  {
    sub_1801A7D30(a1: &v5);
  }
  v4 = (*(_DWORD *)(a1 + 52440))-- == 1;
  if ( v4 )
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
  LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
}
```
