# `SpatialWorkbench_ctor`

- **地址**：`0x18035ae50`
- **大小**：1191 字节
- **模块**：ui

**地址**：`0x18035ae50`  
**范围**：`0x18035ae50` – `0x18035b2f7`（1191 字节）  
**伪代码行数**：231  
**模块**：`ui`  
**说明**：SpatialWorkbench 构造


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_18035AE50(__int64 a1, __int64 a2)
{
  __int64 v4; // rbx
  __int64 v5; // rdx
  __int64 v6; // rdx
  __int64 v7; // rdx
  __int64 v8; // rdx
  __int64 *v9; // rsi
  __int64 v10; // rdx
  __int64 v11; // rdx
  __int64 v12; // rdx
  _BYTE v14[32]; // [rsp+0h] [rbp-100h] BYREF
  __int64 v15; // [rsp+20h] [rbp-E0h] BYREF
  __int64 v16; // [rsp+28h] [rbp-D8h]
  _QWORD v17[7]; // [rsp+30h] [rbp-D0h] BYREF
  _QWORD *v18; // [rsp+68h] [rbp-98h]
  _QWORD v19[7]; // [rsp+70h] [rbp-90h] BYREF
  _QWORD *v20; // [rsp+A8h] [rbp-58h]
  _QWORD v21[7]; // [rsp+B0h] [rbp-50h] BYREF
  _QWORD *v22; // [rsp+E8h] [rbp-18h]
  _QWORD v23[7]; // [rsp+F0h] [rbp-10h] BYREF
  _QWORD *v24; // [rsp+128h] [rbp+28h]
  _QWORD v25[7]; // [rsp+130h] [rbp+30h] BYREF
  _QWORD *v26; // [rsp+168h] [rbp+68h]
  _QWORD v27[7]; // [rsp+170h] [rbp+70h] BYREF
  _QWORD *v28; // [rsp+1A8h] [rbp+A8h]
  _QWORD v29[7]; // [rsp+1B0h] [rbp+B0h] BYREF
  _QWORD *v30; // [rsp+1E8h] [rbp+E8h]
  _QWORD v31[3]; // [rsp+1F0h] [rbp+F0h] BYREF
  __int64 v32; // [rsp+208h] [rbp+108h] BYREF

  v16 = a1;
  sub_180150B30(a1);
  sub_180055D60(a1: a1 + 176);
  __wind
  {
    __wind
    {
      __wind
      {
        __wind
        {
          __wind
          {
            *(_QWORD *)a1 = &SpatialWorkbench::`vftable';
            *(_QWORD *)(a1 + 176) = &SpatialWorkbench::`vftable';
            *(_QWORD *)(a1 + 272) = 0;
            *(_QWORD *)(a1 + 336) = 0;
            *(_QWORD *)(a1 + 400) = 0;
            sub_18035A980(a1: a1 + 408, a2);
            __wind
            {
              sub_18035A980(a1: a1 + 3752, a2);
              __wind
              {
                sub_18035A980(a1: a1 + 7096, a2);
                __wind
                {
                  __wind
                  {
                    *(_QWORD *)(a1 + 10496) = 0;
                    *(_BYTE *)(a1 + 10504) = 0;
                    *(_QWORD *)(a1 + 10512) = 0;
                    *(_QWORD *)(a1 + 10520) = a2;
                    sub_1800308A0(a1: &v15, a2: "spatialWorkbench");
                    __eh34_enter_wind_state(8, 9);
                    sub_18018E650(a1, a2: &v15);
                    sub_180032FC0(a1: &v15);
                    v31[0] = a1 + 408;
                    v31[1] = a1 + 3752;
                    v31[2] = a1 + 7096;
                    v9 = v31;
                    do
                    {
                      v4 = *v9;
                      v17[0] = &std::_Func_impl_no_alloc<_lambda_619981b806d727c5f5f6f48a6121b152_,bool,bool>::`vftable';
                      v17[1] = a1;
                      v18 = v17;
                      sub_180035890(a1: (__int64)v17, a2: v4 + 448);
                      if ( v18 != nullptr )
                      {
                        LOBYTE(v5) = v18 != v17;
                        (*(void (__fastcall **)(_QWORD *, __int64))(*v18 + 32LL))(a1: v18, a2: v5);
                      }
                      v19[0] = &std::_Func_impl_no_alloc<_lambda_72fd31e4d57e005e3b5cc6aece8b4f17_,void,>::`vftable';
                      v19[1] = a1;
                      v20 = v19;
                      sub_180035890(a1: (__int64)v19, a2: v4 + 384);
                      if ( v20 != nullptr )
                      {
                        LOBYTE(v6) = v20 != v19;
                        (*(void (__fastcall **)(_QWORD *, __int64))(*v20 + 32LL))(a1: v20, a2: v6);
                      }
                      if ( __eh34_unwind(9) )
                      {
unwind_state_9:
                        sub_180032FC0(a1: &v15);
                        __eh34_continue_unwinding(9, 8);
                      }
                      __eh34_exit_wind_state(9, 8);
                      *(_BYTE *)(v4 + 1064) = 1;
                      sub_180164480(a1, a2: v4, a3: 0xFFFFFFFFLL);
                      v21[0] = &std::_Func_impl_no_alloc<_lambda_4d32b5e098abfd13014636768218f9ca_,void,>::`vftable';
                      v21[1] = a1;
                      v22 = v21;
                      sub_180035890(a1: (__int64)v21, a2: v4 + 320);
                      if ( v22 != nullptr )
                      {
                        LOBYTE(v7) = v22 != v21;
                        (*(void (__fastcall **)(_QWORD *, __int64))(*v22 + 32LL))(a1: v22, a2: v7);
                      }
                      v23[0] = &std::_Func_impl_no_alloc<_lambda_318bc74cbecd880d932cddb2126355d2_,void,int>::`vftable';
                      v23[1] = a1;
                      v24 = v23;
                      sub_180035890(a1: (__int64)v23, a2: v4 + 192);
                      if ( v24 != nullptr )
                      {
                        LOBYTE(v8) = v24 != v23;
                        (*(void (__fastcall **)(_QWORD *, __int64))(*v24 + 32LL))(a1: v24, a2: v8);
                      }
                      __eh34_enter_wind_state(8, 9);
                      ++v9;
                    }
                    while ( v9 != &v32 );
                    sub_1800308A0(a1: &v15, a2: "Spatial Field");
                    sub_1801900F0(a1: a1 + 408, a2: &v15);
                    if ( __eh34_unwind(9) )
                      goto unwind_state_9;
                    __eh34_exit_wind_state(9, 8);
                    sub_180032FC0(a1: &v15);
                    sub_1800308A0(a1: &v15, a2: "Top View");
                    __eh34_enter_wind_state(8, 9);
                    sub_1801900F0(a1: a1 + 3752, a2: &v15);
                    __eh34_exit_wind_state(9, 8);
                    sub_180032FC0(a1: &v15);
                    sub_1800308A0(a1: &v15, a2: "Side View");
                    __eh34_enter_wind_state(8, 9);
                    sub_1801900F0(a1: a1 + 7096, a2: &v15);
                    __eh34_exit_wind_state(9, 8);
                    sub_180032FC0(a1: &v15);
                    sub_1800308A0(a1: &v15, a2: "spatialView");
                    __eh34_enter_wind_state(8, 9);
                    sub_18018E650(a1: a1 + 408, a2: &v15);
                    __eh34_exit_wind_state(9, 8);
                    sub_180032FC0(a1: &v15);
                    sub_1800308A0(a1: &v15, a2: "topView");
                    __eh34_enter_wind_state(8, 9);
                    sub_18018E650(a1: a1 + 3752, a2: &v15);
                    __eh34_exit_wind_state(9, 8);
                    sub_180032FC0(a1: &v15);
                    sub_1800308A0(a1: &v15, a2: "sideView");
                    __eh34_enter_wind_state(8, 9);
                    sub_18018E650(a1: a1 + 7096, a2: &v15);
                    if ( __eh34_unwind(9) )
                      goto unwind_state_9;
                    __eh34_exit_wind_state(9, 8);
                    sub_180032FC0(a1: &v15);
                    sub_1803F08F0(a1: a1 + 3752, a2: 1);
                    sub_1803F08F0(a1: a1 + 7096, a2: 2);
                    v25[0] = &std::_Func_impl_no_alloc<_lambda_b6034711242a6178a024dee2e5962b09_,void,>::`vftable';
                    v26 = v25;
                    sub_180035890(a1: (__int64)v25, a2: a1 + 664);
                    if ( v26 != nullptr )
                    {
                      LOBYTE(v10) = v26 != v25;
                      (*(void (__fastcall **)(_QWORD *, __int64))(*v26 + 32LL))(a1: v26, a2: v10);
                    }
                    v27[0] = &std::_Func_impl_no_alloc<_lambda_cfef506770329e0347983f458b4cbf93_,void,>::`vftable';
                    v28 = v27;
                    sub_180035890(a1: (__int64)v27, a2: a1 + 4008);
                    if ( v28 != nullptr )
                    {
                      LOBYTE(v11) = v28 != v27;
                      (*(void (__fastcall **)(_QWORD *, __int64))(*v28 + 32LL))(a1: v28, a2: v11);
                    }
                    v29[0] = &std::_Func_impl_no_alloc<_lambda_396a5b257c0fb3cf526b7477c1dad747_,void,>::`vftable';
                    v30 = v29;
                    sub_180035890(a1: (__int64)v29, a2: a1 + 7352);
                    if ( v30 != nullptr )
                    {
                      LOBYTE(v12) = v30 != v29;
                      (*(void (__fastcall **)(_QWORD *, __int64))(*v30 + 32LL))(a1: v30, a2: v12);
                    }
                    sub_1800597B0(a1: a1 + 176, a2: 60);
                  }
                  __unwind
                  {
                    sub_18001ACE0(a1: v16 + 10440, a2: (__int64)v14);
                  }
                }
                __unwind
                {
                  sub_180361900(a1: v16 + 7096);
                }
              }
              __unwind
              {
                sub_180361900(a1: v16 + 3752);
              }
            }
            __unwind
            {
              sub_180361900(a1: v16 + 408);
            }
          }
          __unwind
          {
            sub_18001ACE0(a1: v16 + 344, a2: (__int64)v14);
          }
        }
        __unwind
        {
          sub_18001ACE0(a1: v16 + 280, a2: (__int64)v14);
        }
      }
      __unwind
      {
        sub_18001ACE0(a1: v16 + 216, a2: (__int64)v14);
      }
    }
    __unwind
    {
      sub_1800568B0(a1: (_QWORD *)(v16 + 176));
    }
  }
  __unwind
  {
    sub_1801558F0(a1: v16);
  }
  return a1;
}
```
