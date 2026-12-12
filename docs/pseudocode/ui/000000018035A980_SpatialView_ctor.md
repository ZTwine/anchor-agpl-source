# `SpatialView_ctor`

- **地址**：`0x18035a980`
- **大小**：1230 字节
- **模块**：ui

**地址**：`0x18035a980`  
**范围**：`0x18035a980` – `0x18035ae4e`（1230 字节）  
**伪代码行数**：243  
**模块**：`ui`  
**说明**：SpatialView 构造


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_18035A980(__int64 a1, __int64 a2)
{
  float v4; // xmm6_4
  float v5; // xmm6_4
  float v6; // xmm6_4
  float v7; // xmm6_4
  __int64 v8; // rbx
  __int64 v9; // rcx
  _QWORD *v10; // rax
  _QWORD *v11; // rax
  __int64 v12; // rdx
  __int64 result; // rax
  char v15; // [rsp+58h] [rbp+10h] BYREF

  sub_180150B30(a1);
  *(_QWORD *)(a1 + 176) = &juce::SettableTooltipClient::`vftable';
  sub_18002FFB0(a1: a1 + 184);
  *(_QWORD *)a1 = &SpatialView::`vftable';
  *(_QWORD *)(a1 + 176) = &SpatialView::`vftable';
  *(_QWORD *)(a1 + 248) = 0;
  *(_QWORD *)(a1 + 312) = 0;
  *(_QWORD *)(a1 + 376) = 0;
  *(_QWORD *)(a1 + 440) = 0;
  *(_QWORD *)(a1 + 504) = 0;
  *(_QWORD *)(a1 + 512) = 0;
  *(_WORD *)(a1 + 520) = 0;
  *(_QWORD *)(a1 + 528) = a2;
  sub_18035B300(a1: a1 + 536);
  *(_BYTE *)(a1 + 716) = 0;
  *(_DWORD *)(a1 + 720) = 0;
  *(_DWORD *)(a1 + 724) = 1082130432;
  *(_DWORD *)(a1 + 744) = 600;
  *(_DWORD *)(a1 + 748) = 400;
  *(_DWORD *)(a1 + 752) = 1057360530;
  *(_DWORD *)(a1 + 756) = 1057360530;
  *(_DWORD *)(a1 + 760) = 1092616192;
  *(_DWORD *)(a1 + 764) = 1065353216;
  *(_QWORD *)(a1 + 768) = 1065353216;
  *(_QWORD *)(a1 + 776) = 0;
  *(_QWORD *)(a1 + 784) = 0;
  v4 = *(float *)(a1 + 752);
  *(float *)(a1 + 728) = cosf(X: v4);
  *(float *)(a1 + 732) = sinf(X: v4);
  v5 = *(float *)(a1 + 756);
  *(float *)(a1 + 736) = cosf(X: v5);
  *(float *)(a1 + 740) = sinf(X: v5);
  *(_BYTE *)(a1 + 792) = 0;
  *(_DWORD *)(a1 + 796) = 0;
  *(_DWORD *)(a1 + 800) = 1082130432;
  *(_DWORD *)(a1 + 820) = 600;
  *(_DWORD *)(a1 + 824) = 400;
  *(_DWORD *)(a1 + 828) = 1057360530;
  *(_DWORD *)(a1 + 832) = 1057360530;
  *(_DWORD *)(a1 + 836) = 1092616192;
  *(_DWORD *)(a1 + 840) = 1065353216;
  *(_QWORD *)(a1 + 844) = 1065353216;
  *(_QWORD *)(a1 + 852) = 0;
  *(_QWORD *)(a1 + 860) = 0;
  v6 = *(float *)(a1 + 828);
  *(float *)(a1 + 804) = cosf(X: v6);
  *(float *)(a1 + 808) = sinf(X: v6);
  v7 = *(float *)(a1 + 832);
  *(float *)(a1 + 812) = cosf(X: v7);
  *(float *)(a1 + 816) = sinf(X: v7);
  *(_DWORD *)(a1 + 868) = 0;
  *(_DWORD *)(a1 + 872) = 1077936128;
  *(_DWORD *)(a1 + 876) = 1077936128;
  *(_DWORD *)(a1 + 880) = 1077936128;
  *(_DWORD *)(a1 + 884) = 1065772646;
  *(_QWORD *)(a1 + 888) = 1065353216;
  unknown_libname_11(a1: a1 + 896);
  *(_QWORD *)(a1 + 904) = 0;
  *(_QWORD *)(a1 + 912) = 0;
  unknown_libname_11(a1: a1 + 920);
  *(_QWORD *)(a1 + 928) = 1065353216;
  *(_QWORD *)(a1 + 936) = 0;
  *(_DWORD *)(a1 + 944) = 0;
  *(_QWORD *)(a1 + 952) = 0;
  *(_QWORD *)(a1 + 960) = 0;
  *(_QWORD *)(a1 + 968) = 0;
  *(_QWORD *)(a1 + 976) = 0;
  *(_QWORD *)(a1 + 984) = 0;
  *(_QWORD *)(a1 + 992) = 0;
  *(_QWORD *)(a1 + 1000) = 0;
  *(_QWORD *)(a1 + 1008) = 0;
  *(_QWORD *)(a1 + 1016) = 0;
  *(_QWORD *)(a1 + 1024) = 0;
  *(_DWORD *)(a1 + 1032) = -1082130432;
  *(_QWORD *)(a1 + 1036) = 0;
  *(_DWORD *)(a1 + 1044) = -1082130432;
  *(_QWORD *)(a1 + 1048) = 0;
  *(_DWORD *)(a1 + 1056) = 0;
  *(_DWORD *)(a1 + 1060) = 256;
  *(_WORD *)(a1 + 1064) = 0;
  *(_QWORD *)(a1 + 1068) = 0;
  *(_QWORD *)(a1 + 1076) = 0;
  *(_QWORD *)(a1 + 1084) = 1065353216;
  *(_QWORD *)(a1 + 1092) = 0;
  *(_DWORD *)(a1 + 1100) = 16842752;
  *(_QWORD *)(a1 + 1104) = 0;
  *(_DWORD *)(a1 + 1112) = 1176256512;
  *(_DWORD *)(a1 + 1116) = 1176256512;
  *(_DWORD *)(a1 + 1120) = 1176256512;
  *(_DWORD *)(a1 + 1124) = -1082130432;
  *(_BYTE *)(a1 + 1128) = 0;
  *(_QWORD *)(a1 + 1132) = 0;
  *(_BYTE *)(a1 + 1140) = 0;
  *(_QWORD *)(a1 + 1144) = 0;
  memset(a1: (void *)(a1 + 1152), Val: 0, Size: 0x400u);
  v8 = 64;
  v9 = 64;
  v10 = (_QWORD *)(a1 + 1160);
  do
  {
    *(v10 - 1) = 0;
    *v10 = 0;
    v10 += 2;
    --v9;
  }
  while ( v9 != 0 );
  *(_DWORD *)(a1 + 2176) = 0;
  *(_BYTE *)(a1 + 2180) = 0;
  *(_QWORD *)(a1 + 2184) = 0;
  *(_DWORD *)(a1 + 2192) = -1082130432;
  *(_QWORD *)(a1 + 2200) = 0;
  *(_QWORD *)(a1 + 2208) = 0;
  *(_BYTE *)(a1 + 2216) = 0;
  *(_QWORD *)(a1 + 2224) = 0;
  *(_QWORD *)(a1 + 2232) = 0;
  *(_QWORD *)(a1 + 2240) = 0;
  *(_QWORD *)(a1 + 2248) = 0;
  *(_BYTE *)(a1 + 2256) = 0;
  *(_DWORD *)(a1 + 2260) = 0;
  *(_QWORD *)(a1 + 2264) = 0;
  *(_QWORD *)(a1 + 2272) = 0;
  *(_DWORD *)(a1 + 2280) = -1;
  memset(a1: (void *)(a1 + 2284), Val: 0, Size: 0x400u);
  v11 = (_QWORD *)(a1 + 2292);
  do
  {
    *(v11 - 1) = 0;
    *v11 = 0;
    v11 += 2;
    --v8;
  }
  while ( v8 != 0 );
  *(_DWORD *)(a1 + 3308) = 0;
  *(_BYTE *)(a1 + 3312) = 0;
  *(_QWORD *)(a1 + 3316) = -1;
  *(_QWORD *)(a1 + 3324) = -1;
  *(_QWORD *)(a1 + 3336) = 0xBFF0000000000000uLL;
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
                        sub_1800308A0(a1: &v15, a2: "spatialView");
                        __wind
                        {
                          sub_18018E650(a1, a2: &v15);
                          sub_180032FC0(a1: &v15);
                          LOBYTE(v12) = 1;
                          sub_180190910(a1, a2: v12);
                          result = a1;
                        }
                        __unwind
                        {
                          sub_180032FC0(a1: &v15);
                        }
                      }
                      __unwind
                      {
                        sub_1800565C0(a1: a1 + 976);
                      }
                    }
                    __unwind
                    {
                      sub_1800AC000(a1: a1 + 952);
                    }
                  }
                  __unwind
                  {
                    sub_18001A9C0(a1: a1 + 920);
                  }
                }
                __unwind
                {
                  sub_180155D70(a1: a1 + 896);
                }
              }
              __unwind
              {
                sub_18001ACE0(a1: a1 + 448);
              }
            }
            __unwind
            {
              sub_18001ACE0(a1: a1 + 384);
            }
          }
          __unwind
          {
            sub_18001ACE0(a1: a1 + 320);
          }
        }
        __unwind
        {
          sub_18001ACE0(a1: a1 + 256);
        }
      }
      __unwind
      {
        sub_18001ACE0(a1: a1 + 192);
      }
    }
    __unwind
    {
      sub_1801981E0(a1: a1 + 176);
    }
  }
  __unwind
  {
    sub_1801558F0(a1);
  }
  return result;
}
```
