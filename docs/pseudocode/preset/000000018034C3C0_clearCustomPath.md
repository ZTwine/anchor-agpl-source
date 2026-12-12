# `clearCustomPath`

- **地址**：`0x18034c3c0`
- **大小**：578 字节
- **模块**：preset

**地址**：`0x18034c3c0`  
**范围**：`0x18034c3c0` – `0x18034c602`（578 字节）  
**伪代码行数**：95  
**模块**：`preset`  
**说明**：清空自定义路径节点


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_18034C3C0(__int64 a1)
{
  int v2; // edx
  int v3; // ebp
  __int64 v4; // rax
  __int64 v5; // rcx
  _QWORD *v6; // rax
  _OWORD *v7; // r8
  _OWORD *v8; // rax
  __int64 i; // r9
  __int64 v10; // r8
  __int64 v11; // rcx
  __int64 v13; // [rsp+20h] [rbp-4D8h] BYREF
  _DWORD v14[257]; // [rsp+30h] [rbp-4C8h] BYREF
  char v15; // [rsp+434h] [rbp-C4h]
  __int64 v16; // [rsp+4E0h] [rbp-18h] BYREF

  v13 = a1;
  EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
  v2 = *(_DWORD *)(a1 + 52440);
  *(_DWORD *)(a1 + 52440) = v2 + 1;
  if ( v2 == 0 )
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
  if ( *(_BYTE *)(a1 + 58208) == 0 )
  {
    _InterlockedExchange((volatile __int32 *)(a1 + 54276), 0);
    _InterlockedExchange((volatile __int32 *)(a1 + 54280), 0);
    _InterlockedExchange((volatile __int32 *)(a1 + 54284), 0);
    __wind
    {
      v3 = *(_DWORD *)sub_180350C90(a1, a2: (__int64)v14, a3: 1);
      if ( v3 == 5 )
        sub_180354040(a1);
      EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 54952));
      __wind
      {
        v4 = *(_QWORD *)(a1 + 58128);
        if ( v4 != *(_QWORD *)(a1 + 58136) )
          *(_QWORD *)(a1 + 58136) = v4;
        memset(a1: v14, Val: 0, Size: 0x400u);
        v5 = 64;
        v6 = &v14[2];
        do
        {
          *(v6 - 1) = 0;
          *v6 = 0;
          v6 += 2;
          --v5;
        }
        while ( v5 != 0 );
        v14[256] = 0;
        v15 = 0;
        v7 = (_OWORD *)(a1 + 55000);
        v8 = v14;
        for ( i = 8; i != 0; --i )
        {
          *v7 = *v8;
          v7[1] = v8[1];
          v7[2] = v8[2];
          v7[3] = v8[3];
          v7[4] = v8[4];
          v7[5] = v8[5];
          v7[6] = v8[6];
          v7 += 8;
          *(v7 - 1) = v8[7];
          v8 += 8;
        }
        *(_QWORD *)v7 = *(_QWORD *)v8;
        sub_1801AD350(a1: a1 + 57084);
        _InterlockedIncrement((volatile signed __int32 *)(a1 + 54352));
        LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 54952));
        v11 = a1;
      }
      __unwind
      {
        sub_18001A830(a1: &v16, a2: "pathMode", a3: v10, a4: "clearCustomPath", a5: v13);
      }
      sub_1801AD550(a1: v11);
      if ( v3 == 5 )
      {
        sub_1801AD550(a1);
        sub_1801AD550(a1);
      }
      *(_BYTE *)(a1 + 57080) = 0;
      _InterlockedExchange((volatile __int32 *)(a1 + 57076), 0);
    }
    __unwind
    {
      sub_1801A7D30(a1: &v13);
    }
  }
  if ( (*(_DWORD *)(a1 + 52440))-- == 1 )
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
  LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
}
```
