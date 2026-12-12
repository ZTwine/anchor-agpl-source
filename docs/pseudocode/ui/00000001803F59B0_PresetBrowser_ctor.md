# `PresetBrowser_ctor`

- **地址**：`0x1803f59b0`
- **大小**：1719 字节
- **模块**：ui

**地址**：`0x1803f59b0`  
**范围**：`0x1803f59b0` – `0x1803f6067`（1719 字节）  
**伪代码行数**：425  
**模块**：`ui`  
**说明**：预设浏览器构造


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1803F59B0(__int64 a1, __int64 a2)
{
  __int64 v4; // rax
  __int64 v5; // rcx
  _QWORD *v6; // rbx
  _QWORD *v7; // rax
  _QWORD *v8; // rbx
  _QWORD *v9; // rax
  _QWORD *v10; // rbx
  _QWORD *v11; // rax
  _QWORD *v12; // r8
  __int64 v13; // rbx
  __int64 v14; // rdx
  __int64 *v15; // rbx
  __int64 v16; // rdx
  __int64 v17; // rdx
  __int64 v18; // rdx
  __int64 v19; // rdx
  __int64 v20; // rdx
  __int64 v21; // rax
  __int64 v22; // rax
  __int64 v23; // rax
  __int64 v24; // rax
  __int64 result; // rax
  __int64 v26; // [rsp+0h] [rbp-100h] BYREF
  __int64 v27; // [rsp+20h] [rbp-E0h] BYREF
  __int64 v28; // [rsp+28h] [rbp-D8h] BYREF
  __int64 v29; // [rsp+30h] [rbp-D0h]
  int v30; // [rsp+38h] [rbp-C8h] BYREF
  __int64 v31; // [rsp+40h] [rbp-C0h] BYREF
  __int64 v32; // [rsp+48h] [rbp-B8h] BYREF
  char v33; // [rsp+52h] [rbp-AEh]
  _QWORD *v34; // [rsp+58h] [rbp-A8h]
  _BYTE v35[128]; // [rsp+60h] [rbp-A0h] BYREF
  _QWORD v36[7]; // [rsp+E0h] [rbp-20h] BYREF
  _QWORD *v37; // [rsp+118h] [rbp+18h]
  _QWORD v38[7]; // [rsp+120h] [rbp+20h] BYREF
  _QWORD *v39; // [rsp+158h] [rbp+58h]
  _QWORD v40[7]; // [rsp+160h] [rbp+60h] BYREF
  _QWORD *v41; // [rsp+198h] [rbp+98h]
  _QWORD v42[7]; // [rsp+1A0h] [rbp+A0h] BYREF
  _QWORD *v43; // [rsp+1D8h] [rbp+D8h]
  _QWORD v44[5]; // [rsp+1E0h] [rbp+E0h] BYREF
  __int64 v45; // [rsp+208h] [rbp+108h] BYREF

  v29 = a2;
  v34 = (_QWORD *)a1;
  sub_180150B30(a1);
  __wind
  {
    *(_QWORD *)(a1 + 176) = &juce::ListBoxModel::`vftable';
    v4 = sub_18040AE70(Size: 0x18u);
    v5 = v4;
    v28 = v4;
    if ( v4 != 0 )
    {
      *(_OWORD *)v4 = 0;
      *(_DWORD *)(v4 + 8) = 1;
      *(_DWORD *)(v4 + 12) = 1;
      *(_QWORD *)v4 = &std::_Ref_count_obj2<juce::ListBoxModel::Empty>::`vftable';
    }
    else
    {
      v5 = 0;
    }
    __wind
    {
      __wind
      {
        *(_QWORD *)(a1 + 184) = v5 + 16;
        *(_QWORD *)(a1 + 192) = v5;
        *(_QWORD *)a1 = &PresetBrowser::`vftable';
        *(_QWORD *)(a1 + 176) = &PresetBrowser::`vftable';
        *(_QWORD *)(a1 + 256) = 0;
        *(_QWORD *)(a1 + 264) = a2;
        sub_1803F30D0(a1: a1 + 272, a2);
        __wind
        {
          sub_180197890(a1: a1 + 280);
          *(_BYTE *)(a1 + 752) = 0;
          sub_18002FFB0(a1: &v27);
          __wind
          {
            __wind
            {
              sub_180310B10(a1: a1 + 760, a2: &v27);
              sub_180032FC0(a1: &v27);
            }
            __unwind
            {
              sub_180032FC0(a1: &v27);
            }
            __wind
            {
              sub_180197890(a1: a1 + 1168);
              __wind
              {
                sub_1800308A0(a1: &v27, a2: "presetList");
                __wind
                {
                  sub_180312920(a1: a1 + 1640, a2: &v27, a3: a1 + 176);
                  *(_QWORD *)(a1 + 1640) = &PresetBrowser::PresetList::`vftable';
                  *(_QWORD *)(a1 + 1816) = &PresetBrowser::PresetList::`vftable';
                  *(_QWORD *)(a1 + 1976) = 0;
                  sub_180032FC0(a1: &v27);
                  v6 = sub_18002FFB0(a1: &v28);
                  v7 = sub_18002FFB0(a1: &v27);
                }
                __unwind
                {
                  sub_180032FC0(a1: &v27);
                }
                __wind
                {
                  __wind
                  {
                    __wind
                    {
                      sub_180312570(a1: a1 + 1984, a2: v7, a3: v6);
                      sub_180032FC0(a1: &v27);
                      sub_180032FC0(a1: &v28);
                      v8 = sub_18002FFB0(a1: &v27);
                      v9 = sub_18002FFB0(a1: &v28);
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: &v27);
                    }
                  }
                  __unwind
                  {
                    sub_180032FC0(a1: &v28);
                  }
                  __wind
                  {
                    __wind
                    {
                      __wind
                      {
                        sub_180312570(a1: a1 + 2520, a2: v9, a3: v8);
                        sub_180032FC0(a1: &v28);
                        sub_180032FC0(a1: &v27);
                        v10 = sub_18002FFB0(a1: &v27);
                        v11 = sub_18002FFB0(a1: &v28);
                      }
                      __unwind
                      {
                        sub_180032FC0(a1: &v28);
                      }
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: &v27);
                    }
                    __wind
                    {
                      __wind
                      {
                        __wind
                        {
                          v12 = v10;
                          v13 = a1 + 3056;
                          sub_180312570(a1: a1 + 3056, a2: v11, a3: v12);
                          sub_180032FC0(a1: &v28);
                          sub_180032FC0(a1: &v27);
                          unknown_libname_11(a1: a1 + 3592);
                          *(_QWORD *)(a1 + 3600) = 0;
                          *(_DWORD *)(a1 + 3608) = -1;
                          *(_DWORD *)(a1 + 3612) = 0;
                          sub_18002FFB0(a1: (_QWORD *)(a1 + 3616));
                          sub_18002FFB0(a1: (_QWORD *)(a1 + 3624));
                          *(_WORD *)(a1 + 3632) = 0;
                          *(_BYTE *)(a1 + 3634) = 0;
                          *(_QWORD *)(a1 + 3640) = 0;
                          *(_QWORD *)(a1 + 3648) = 0;
                          *(_QWORD *)(a1 + 3656) = 0;
                          *(_QWORD *)(a1 + 3664) = 0;
                          *(_QWORD *)(a1 + 3672) = 0;
                          *(_QWORD *)(a1 + 3680) = 0;
                          *(_QWORD *)(a1 + 3688) = 0;
                          *(_BYTE *)(a1 + 3696) = 0;
                          *(_QWORD *)(a1 + 3700) = -999;
                          sub_18002FFB0(a1: (_QWORD *)(a1 + 3712));
                        }
                        __unwind
                        {
                          sub_180032FC0(a1: &v28);
                        }
                      }
                      __unwind
                      {
                        sub_180032FC0(a1: &v27);
                      }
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
                                __wind
                                {
                                  *(_WORD *)(a1 + 3720) = 0;
                                  sub_1800308A0(a1: &v27, a2: "presetBrowser");
                                  __eh34_enter_wind_state(31, 32);
                                  sub_18018E650(a1, a2: &v27);
                                  sub_180032FC0(a1: &v27);
                                  v36[0] = &std::_Func_impl_no_alloc<_lambda_e1a44ebfeb9bdf666e1de83a987f50e6_,void,>::`vftable';
                                  v36[1] = a1;
                                  v37 = v36;
                                  sub_180035890(a1: (__int64)v36, a2: a1 + 1920);
                                  if ( v37 != nullptr )
                                  {
                                    LOBYTE(v14) = v37 != v36;
                                    (*(void (__fastcall **)(_QWORD *, __int64))(*v37 + 32LL))(a1: v37, a2: v14);
                                  }
                                  v44[0] = a1 + 1984;
                                  v44[1] = a1 + 2520;
                                  v44[2] = v13;
                                  v44[3] = a1 + 1640;
                                  v44[4] = a1 + 280;
                                  v15 = v44;
                                  if ( __eh34_unwind(32) )
                                  {
unwind_state_32:
                                    sub_180032FC0(a1: &v27);
                                    __eh34_continue_unwinding(32, 31);
                                  }
                                  __eh34_exit_wind_state(32, 31);
                                  do
                                    sub_180164480(a1, a2: *v15++, a3: 0xFFFFFFFFLL);
                                  while ( v15 != &v45 );
                                  sub_180164440(a1, a2: a1 + 760, a3: 0xFFFFFFFFLL);
                                  sub_1800308A0(a1: &v27, a2: "directionGroup");
                                  __eh34_enter_wind_state(31, 32);
                                  sub_18018E650(a1: a1 + 760, a2: &v27);
                                  if ( __eh34_unwind(32) )
                                    goto unwind_state_32;
                                  __eh34_exit_wind_state(32, 31);
                                  sub_180032FC0(a1: &v27);
                                  v38[0] = &std::_Func_impl_no_alloc<_lambda_2c2aa16d4d054a5c83899659bb8f422e_,void,>::`vftable';
                                  v38[1] = a1;
                                  v39 = v38;
                                  sub_180035890(a1: (__int64)v38, a2: a1 + 976);
                                  if ( v39 != nullptr )
                                  {
                                    LOBYTE(v16) = v39 != v38;
                                    (*(void (__fastcall **)(_QWORD *, __int64))(*v39 + 32LL))(a1: v39, a2: v16);
                                  }
                                  sub_1800308A0(a1: &v27, a2: "myPresets");
                                  __eh34_enter_wind_state(31, 32);
                                  sub_18018E650(a1: a1 + 280, a2: &v27);
                                  if ( __eh34_unwind(32) )
                                    goto unwind_state_32;
                                  __eh34_exit_wind_state(32, 31);
                                  sub_180032FC0(a1: &v27);
                                  LOBYTE(v17) = 1;
                                  sub_18019F080(a1: a1 + 280, a2: v17);
                                  v40[0] = &std::_Func_impl_no_alloc<_lambda_630abc8925c91e70e7da5031e74f4038_,void,>::`vftable';
                                  v40[1] = a1;
                                  v41 = v40;
                                  sub_180035890(a1: (__int64)v40, a2: a1 + 472);
                                  if ( v41 != nullptr )
                                  {
                                    LOBYTE(v18) = v41 != v40;
                                    (*(void (__fastcall **)(_QWORD *, __int64))(*v41 + 32LL))(a1: v41, a2: v18);
                                  }
                                  sub_1800308A0(a1: &v27, a2: "presetList");
                                  __eh34_enter_wind_state(31, 32);
                                  sub_18018E650(a1: a1 + 1640, a2: &v27);
                                  if ( __eh34_unwind(32) )
                                    goto unwind_state_32;
                                  __eh34_exit_wind_state(32, 31);
                                  sub_180032FC0(a1: &v27);
                                  sub_18032E070(a1: a1 + 1640, a2: 58);
                                  sub_18018E460(a1: a1 + 1640, a2: 16787456, a3: (unsigned int)dword_1836D6CD4);
                                  sub_18032DBD0(a1: a1 + 1640, a2: 0);
                                  sub_180164440(a1, a2: a1 + 1168, a3: 0xFFFFFFFFLL);
                                  sub_1800308A0(a1: &v27, a2: "quickPositions");
                                  __eh34_enter_wind_state(31, 32);
                                  sub_18018E650(a1: a1 + 1168, a2: &v27);
                                  if ( __eh34_unwind(32) )
                                    goto unwind_state_32;
                                  __eh34_exit_wind_state(32, 31);
                                  sub_180032FC0(a1: &v27);
                                  LOBYTE(v19) = 1;
                                  sub_18019F080(a1: a1 + 1168, a2: v19);
                                  v42[0] = &std::_Func_impl_no_alloc<_lambda_a407157aa9dd0abd7696d2aa20dce393_,void,>::`vftable';
                                  v42[1] = a1;
                                  v43 = v42;
                                  sub_180035890(a1: (__int64)v42, a2: a1 + 1360);
                                  if ( v43 != nullptr )
                                  {
                                    LOBYTE(v20) = v43 != v42;
                                    (*(void (__fastcall **)(_QWORD *, __int64))(*v43 + 32LL))(a1: v43, a2: v20);
                                  }
                                  v21 = sub_18036F610(a1: v35);
                                  v22 = sub_1800A0930(a1: &v28, a2: v21);
                                  __eh34_enter_wind_state(31, 33);
                                  sub_18032D200(a1: a1 + 2520, a2: v22);
                                  if ( __eh34_unwind(33) )
                                  {
unwind_state_33:
                                    sub_18001A9C0(a1: &v28);
                                    __eh34_continue_unwinding(33, 31);
                                  }
                                  __eh34_exit_wind_state(33, 31);
                                  sub_18001A9C0(a1: &v28);
                                  v23 = sub_18036F610(a1: v35);
                                  v24 = sub_1800A0930(a1: &v28, a2: v23);
                                  __eh34_enter_wind_state(31, 33);
                                  sub_18032D200(a1: a1 + 3056, a2: v24);
                                  if ( __eh34_unwind(33) )
                                    goto unwind_state_33;
                                  __eh34_exit_wind_state(33, 31);
                                  sub_18001A9C0(a1: &v28);
                                  sub_1803F70A0(a1);
                                  sub_1803F8050(a1);
                                  sub_18034AE50(a1: v29, a2: &v30);
                                  __wind
                                  {
                                    if ( v33 != 0 && v30 < 0 )
                                    {
                                      *(_BYTE *)(a1 + 752) = 1;
                                    }
                                    else
                                    {
                                      sub_18001D7C0();
                                      *(_BYTE *)(a1 + 752) = 0;
                                      *(_DWORD *)(a1 + 3688) = 0;
                                    }
                                    sub_1803F69D0(a1);
                                  }
                                  __unwind
                                  {
                                    sub_18034A930(a1: &v30);
                                  }
                                  sub_180032FC0(a1: &v32);
                                  sub_180032FC0(a1: &v31);
                                  result = a1;
                                }
                                __unwind
                                {
                                  sub_180032FC0(a1: v34 + 464);
                                }
                              }
                              __unwind
                              {
                                sub_180361330(a1: v34 + 458);
                              }
                            }
                            __unwind
                            {
                              sub_180361330(a1: v34 + 455);
                            }
                          }
                          __unwind
                          {
                            sub_18034A930(a1: v34 + 451);
                          }
                        }
                        __unwind
                        {
                          sub_18001A9C0(a1: v34 + 449);
                        }
                      }
                      __unwind
                      {
                        sub_180313F90(a1: v34 + 382);
                      }
                    }
                    __unwind
                    {
                      sub_180313F90(a1: v34 + 315);
                    }
                  }
                  __unwind
                  {
                    sub_180313F90(a1: v34 + 248);
                  }
                }
                __unwind
                {
                  sub_180361810(a1: v34 + 205);
                }
              }
              __unwind
              {
                sub_1801981F0(a1: v34 + 146);
              }
            }
            __unwind
            {
              sub_180313D50(a1: v34 + 95);
            }
          }
          __unwind
          {
            sub_1801981F0(a1: v34 + 35);
          }
        }
        __unwind
        {
          sub_180032FC0(a1: v34 + 34);
        }
      }
      __unwind
      {
        sub_18001ACE0(a1: (__int64)(v34 + 25), a2: (__int64)&v26);
      }
    }
    __unwind
    {
      sub_180154A10(a1: v34 + 22);
    }
  }
  __unwind
  {
    sub_1801558F0(a1: v34);
  }
  return result;
}
```
