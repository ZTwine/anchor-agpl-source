# `getStateInformation`

- **地址**：`0x1801a9800`
- **大小**：2104 字节
- **模块**：meta

**地址**：`0x1801a9800`  
**范围**：`0x1801a9800` – `0x1801aa038`（2104 字节）  
**伪代码行数**：302  
**模块**：`meta`  
**说明**：状态保存


---

## 伪代码（Hex-Rays）

```c
void __fastcall sub_1801A9800(__int64 a1, __int64 a2)
{
  int v4; // ecx
  const char *v5; // rdx
  void *v6; // rdi
  _BYTE v8[8]; // [rsp+20h] [rbp-49h] BYREF
  _BYTE v9[32]; // [rsp+28h] [rbp-41h] BYREF
  __int64 v10; // [rsp+48h] [rbp-21h] BYREF
  _QWORD v11[4]; // [rsp+50h] [rbp-19h] BYREF
  void *Block[2]; // [rsp+70h] [rbp+7h] BYREF
  _BYTE v13[16]; // [rsp+80h] [rbp+17h] BYREF
  _BYTE v14[16]; // [rsp+90h] [rbp+27h] BYREF

  v10 = a1;
  EnterCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
  v4 = *(_DWORD *)(a1 + 52440);
  *(_DWORD *)(a1 + 52440) = v4 + 1;
  if ( v4 == 0 )
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
  __wind
  {
    sub_1801A3E30(a1: a1 + 352, a2: v9);
    sub_1800324D0(a1: Block, a2: 10);
    __wind
    {
      __eh34_enter_wind_state(1, 2);
      sub_18002FF20(a1: v8, a2: "dspVersion");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      if ( __eh34_unwind(3) )
      {
unwind_state_3:
        sub_180032FC0(a1: v8);
        __eh34_continue_unwinding(3, 2);
      }
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "crossaxisMotionScale");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "crossaxisClipOffsetX");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "crossaxisClipOffsetY");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "crossaxisClipOffsetZ");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionEditX");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionEditY");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionEditZ");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionPhase");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionTravel");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionDirectionPhase");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionStartSeconds");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionReferenceX");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionReferenceY");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_1800324F0(a1: Block);
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "motionReferenceZ");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      __eh34_exit_wind_state(3, 2);
      if ( __eh34_unwind(2) )
      {
unwind_state_2:
        sub_180033B40(a1: Block);
        __eh34_continue_unwinding(2, 1);
      }
      __eh34_exit_wind_state(2, 1);
      sub_180032530(a1: Block, a2: "spherical-v1");
      __eh34_enter_wind_state(1, 2);
      sub_18002FF20(a1: v8, a2: "positionModel");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_180032590(a1: Block, a2: *(unsigned __int8 *)(a1 + 54364));
      if ( __eh34_unwind(3) )
        goto unwind_state_3;
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "spatialV5");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      sub_180032590(a1: Block, a2: *(unsigned __int8 *)(a1 + 54365));
      if ( __eh34_unwind(3) )
        goto unwind_state_3;
      __eh34_exit_wind_state(3, 2);
      sub_18002FF20(a1: v8, a2: "syncMigrated");
      __eh34_enter_wind_state(2, 3);
      sub_180145990(a1: v9, a2: v8, a3: Block, a4: 0);
      sub_180032FC0(a1: v8);
      sub_180033B40(a1: Block);
      if ( __eh34_unwind(3) )
        goto unwind_state_3;
      __eh34_exit_wind_state(3, 2);
      if ( __eh34_unwind(2) )
        goto unwind_state_2;
      __eh34_exit_wind_state(2, 1);
      sub_18034F200(a1, a2: v9);
      sub_180357820(a1, a2: v9);
      sub_180032530(a1: v14, a2: "sync");
      __wind
      {
        sub_18002FF20(a1: v8, a2: "id");
        __wind
        {
          sub_180143A60(a1: v9, a2: v11, a3: v8, a4: v14);
        }
        __unwind
        {
          sub_180032FC0(a1: v8);
        }
        __wind
        {
          sub_180032FC0(a1: v8);
          sub_180033B40(a1: v14);
        }
        __unwind
        {
          sub_1801420C0(a1: v11);
        }
      }
      __unwind
      {
        sub_180033B40(a1: v14);
      }
      __wind
      {
        __eh34_enter_wind_state(8, 9);
        if ( v11[0] != 0 )
        {
          sub_1800324F0(a1: v13);
          sub_18002FF20(a1: Block, a2: "value");
          __eh34_enter_wind_state(9, 10);
          sub_180145990(a1: v11, a2: Block, a3: v13, a4: 0);
          sub_180032FC0(a1: Block);
          sub_180033B40(a1: v13);
          if ( __eh34_unwind(10) )
          {
unwind_state_10:
            sub_180032FC0(a1: Block);
            __eh34_continue_unwinding(10, 9);
          }
          __eh34_exit_wind_state(10, 9);
        }
        sub_180032590(a1: v13, a2: *(unsigned __int8 *)(a1 + 54363));
        sub_18002FF20(a1: Block, a2: "spatialV4");
        __eh34_enter_wind_state(9, 10);
        sub_180145990(a1: v9, a2: Block, a3: v13, a4: 0);
        sub_180032FC0(a1: Block);
        sub_180033B40(a1: v13);
        sub_180032590(a1: v13, a2: *(unsigned __int8 *)(a1 + 54361));
        if ( __eh34_unwind(10) )
          goto unwind_state_10;
        __eh34_exit_wind_state(10, 9);
        sub_18002FF20(a1: Block, a2: "legacyIntensity");
        __eh34_enter_wind_state(9, 10);
        sub_180145990(a1: v9, a2: Block, a3: v13, a4: 0);
        sub_180032FC0(a1: Block);
        sub_180033B40(a1: v13);
        v5 = "zh";
        if ( *(_BYTE *)(a1 + 54362) != 0 )
          v5 = "en";
        if ( __eh34_unwind(10) )
          goto unwind_state_10;
        __eh34_exit_wind_state(10, 9);
        if ( __eh34_unwind(9) )
        {
unwind_state_9:
          sub_180033B40(a1: v13);
          __eh34_continue_unwinding(9, 8);
        }
        __eh34_exit_wind_state(9, 8);
        sub_180032530(a1: v13, a2: v5);
        __eh34_enter_wind_state(8, 9);
        sub_18002FF20(a1: Block, a2: "language");
        __eh34_enter_wind_state(9, 10);
        sub_180145990(a1: v9, a2: Block, a3: v13, a4: 0);
        sub_180032FC0(a1: Block);
        sub_180033B40(a1: v13);
        if ( __eh34_unwind(10) )
          goto unwind_state_10;
        __eh34_exit_wind_state(10, 9);
        if ( __eh34_unwind(9) )
          goto unwind_state_9;
        __eh34_exit_wind_state(9, 8);
        sub_180143270(a1: v9, a2: Block);
        v6 = Block[0];
        if ( Block[0] != nullptr )
        {
          __wind
          {
            sub_18005D410(a1: Block[0], a2);
            v6 = Block[0];
          }
          __unwind
          {
            sub_180032CC0(a1: Block);
          }
        }
      }
      __unwind
      {
        sub_1801420C0(a1: v11);
      }
    }
    __unwind
    {
      sub_1801420C0(a1: v9);
    }
  }
  __unwind
  {
    sub_1801A7D30(a1: &v10);
  }
  if ( v6 != nullptr )
  {
    sub_180033A90(a1: v6);
    j_j_free_0(Block: v6);
  }
  sub_1801420C0(a1: v11);
  sub_1801420C0(a1: v9);
  if ( (*(_DWORD *)(a1 + 52440))-- == 1 )
    _InterlockedIncrement((volatile signed __int32 *)(a1 + 52864));
  LeaveCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(a1 + 52392));
}
```
