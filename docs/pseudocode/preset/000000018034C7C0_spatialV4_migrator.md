# `spatialV4_migrator`

- **地址**：`0x18034c7c0`
- **大小**：2214 字节
- **模块**：preset

**地址**：`0x18034c7c0`  
**范围**：`0x18034c7c0` – `0x18034d066`（2214 字节）  
**伪代码行数**：567  
**模块**：`preset`  
**说明**：spatialV4→V5 迁移器（567 行）


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_18034C7C0(__int64 a1, unsigned __int64 a2)
{
  char v4; // di
  unsigned __int64 *v5; // rax
  __int64 v6; // rcx
  __int64 v7; // rax
  int v8; // ebx
  int v9; // r14d
  bool v10; // zf
  float *v11; // rbx
  __int64 v12; // rax
  float v13; // xmm8_4
  __int64 v14; // rax
  float v15; // xmm7_4
  __int64 v16; // rax
  float v17; // xmm6_4
  __int64 v18; // rax
  float v19; // xmm0_4
  int v20; // eax
  _QWORD *v21; // rax
  __int64 v22; // rsi
  __m128 *v23; // rcx
  __m128 *v24; // rax
  __int64 i; // rdx
  float v26; // xmm0_4
  __int64 v27; // rax
  float v28; // xmm0_4
  float v29; // xmm7_4
  float v30; // xmm0_4
  __int64 v31; // rax
  float v32; // xmm0_4
  float v33; // xmm6_4
  float v34; // xmm0_4
  __int64 v35; // rax
  float *v36; // rax
  __m128 v37; // xmm6
  float v38; // ebx
  __int64 v39; // rax
  float v40; // xmm7_4
  __int64 v41; // rax
  float v42; // xmm6_4
  __int64 v43; // rax
  int *v44; // rax
  __m128 v45; // xmm6
  __int32 v46; // ebx
  __int64 v47; // rax
  __int16 v48; // ax
  float *v49; // rdx
  __int32 *v50; // rcx
  __int32 *v51; // rax
  __int64 v52; // rax
  char v53; // al
  char v54; // al
  __int64 result; // rax
  unsigned __int64 v56; // [rsp+28h] [rbp-E0h] BYREF
  float v57; // [rsp+30h] [rbp-D8h]
  __int64 v58; // [rsp+38h] [rbp-D0h] BYREF
  __int64 v59; // [rsp+40h] [rbp-C8h] BYREF
  __int64 v60; // [rsp+48h] [rbp-C0h] BYREF
  int v61; // [rsp+50h] [rbp-B8h] BYREF
  float v62; // [rsp+58h] [rbp-B0h] BYREF
  __int64 v63; // [rsp+60h] [rbp-A8h] BYREF
  _QWORD v64[4]; // [rsp+68h] [rbp-A0h] BYREF
  _BYTE v65[32]; // [rsp+88h] [rbp-80h] BYREF
  _QWORD v66[2]; // [rsp+A8h] [rbp-60h] BYREF
  int v67[4]; // [rsp+B8h] [rbp-50h] BYREF
  _BYTE v68[16]; // [rsp+C8h] [rbp-40h] BYREF
  _QWORD v69[2]; // [rsp+D8h] [rbp-30h] BYREF
  _QWORD v70[2]; // [rsp+E8h] [rbp-20h] BYREF
  _BYTE v71[16]; // [rsp+F8h] [rbp-10h] BYREF
  _BYTE v72[16]; // [rsp+108h] [rbp+0h] BYREF
  _QWORD v73[2]; // [rsp+118h] [rbp+10h] BYREF
  __m128 v74[64]; // [rsp+128h] [rbp+20h] BYREF
  int v75; // [rsp+528h] [rbp+420h]
  char v76; // [rsp+52Ch] [rbp+424h]
  _DWORD v77[257]; // [rsp+538h] [rbp+430h] BYREF
  char v78; // [rsp+93Ch] [rbp+834h]

  v4 = 0;
  LODWORD(v56) = 0;
  *(_BYTE *)(a1 + 58208) = 0;
  sub_18002FF20(a1: (char *)&v63, a2: "MOTION_PATH");
  __wind
  {
    sub_180143790(a1: a2, a2: v64, a3: &v63);
    sub_180032FC0(a1: &v63);
    memset(a1: v74, Val: 0, Size: sizeof(v74));
    v22 = 64;
    v6 = 64;
    v5 = &v74[0].m128_u64[1];
    do
    {
      *(v5 - 1) = 0;
      *v5 = 0;
      v5 += 2;
      --v6;
    }
    while ( v6 != 0 );
    v75 = 0;
    v76 = 0;
    sub_1800324D0(a1: v67, a2: 0);
  }
  __unwind
  {
    sub_180032FC0(a1: &v63);
  }
  __wind
  {
    __eh34_enter_wind_state(2, 4);
    sub_18002FF20(a1: (char *)&v56, a2: "schema");
    __eh34_enter_wind_state(4, 5);
    v7 = sub_180143E70(a1: v64, a2: v66, a3: &v56, a4: v67);
    v8 = sub_180034400(a1: v7);
    sub_180033B40(a1: (__int64)v66);
    sub_180032FC0(a1: &v56);
    sub_180033B40(a1: (__int64)v67);
    if ( v64[0] != 0 && (unsigned int)(v8 - 1) <= 1 && (int)sub_180143E00(a1: v64) <= 64 )
    {
      v75 = sub_180143E00(a1: v64);
      v9 = 0;
      v10 = v75 == 0;
      if ( v75 <= 0 )
        goto LABEL_13;
      v11 = &v74[0].m128_f32[1];
      do
      {
        if ( __eh34_unwind(5) )
        {
unwind_state_5:
          sub_180032FC0(a1: &v56);
          __eh34_continue_unwinding(5, 4);
        }
        __eh34_exit_wind_state(5, 4);
        if ( __eh34_unwind(4) )
        {
unwind_state_4:
          sub_180033B40(a1: (__int64)v67);
          __eh34_continue_unwinding(4, 2);
        }
        __eh34_exit_wind_state(4, 2);
        sub_180143730(a1: v64, a2: v65, a3: (unsigned int)v9);
        sub_1800324D0(a1: v70, a2: 0);
        __wind
        {
          __wind
          {
            sub_18002FF20(a1: (char *)&v58, a2: "x");
            __wind
            {
              v12 = sub_180143E70(a1: v65, a2: v68, a3: &v58, a4: v70);
              v13 = sub_180034420(a1: v12);
              sub_1800324D0(a1: v69, a2: 0);
              __wind
              {
                __wind
                {
                  sub_18002FF20(a1: (char *)&v60, a2: "y");
                  __wind
                  {
                    v14 = sub_180143E70(a1: v65, a2: v72, a3: &v60, a4: v69);
                    v15 = sub_180034420(a1: v14);
                    sub_1800324D0(a1: v73, a2: 0);
                    __wind
                    {
                      __wind
                      {
                        sub_18002FF20(a1: (char *)&v59, a2: "z");
                        __wind
                        {
                          v16 = sub_180143E70(a1: v65, a2: v71, a3: &v59, a4: v73);
                          v17 = sub_180034420(a1: v16);
                          sub_1800324D0(a1: v67, a2: 0);
                          __wind
                          {
                            __wind
                            {
                              sub_18002FF20(a1: (char *)&v56, a2: "time");
                              __wind
                              {
                                v18 = sub_180143E70(a1: v65, a2: v66, a3: &v56, a4: v67);
                                v19 = sub_180034420(a1: v18);
                                *(v11 - 1) = v13;
                                *v11 = v15;
                                v11[1] = v17;
                                v11[2] = v19;
                                sub_180033B40(a1: (__int64)v66);
                                sub_180032FC0(a1: &v56);
                                sub_180033B40(a1: (__int64)v67);
                                sub_180033B40(a1: (__int64)v71);
                                sub_180032FC0(a1: &v59);
                                sub_180033B40(a1: (__int64)v73);
                                sub_180033B40(a1: (__int64)v72);
                                sub_180032FC0(a1: &v60);
                                sub_180033B40(a1: (__int64)v69);
                                sub_180033B40(a1: (__int64)v68);
                                sub_180032FC0(a1: &v58);
                                sub_180033B40(a1: (__int64)v70);
                                sub_1801420C0(a1: v65);
                              }
                              __unwind
                              {
                                sub_180032FC0(a1: &v56);
                              }
                            }
                            __unwind
                            {
                              sub_180033B40(a1: (__int64)v67);
                            }
                          }
                          __unwind
                          {
                            sub_180033B40(a1: (__int64)v71);
                          }
                        }
                        __unwind
                        {
                          sub_180032FC0(a1: &v59);
                        }
                      }
                      __unwind
                      {
                        sub_180033B40(a1: (__int64)v73);
                      }
                    }
                    __unwind
                    {
                      sub_180033B40(a1: (__int64)v72);
                    }
                  }
                  __unwind
                  {
                    sub_180032FC0(a1: &v60);
                  }
                }
                __unwind
                {
                  sub_180033B40(a1: (__int64)v69);
                }
              }
              __unwind
              {
                sub_180033B40(a1: (__int64)v68);
              }
            }
            __unwind
            {
              sub_180032FC0(a1: &v58);
            }
          }
          __unwind
          {
            sub_180033B40(a1: (__int64)v70);
          }
        }
        __unwind
        {
          sub_1801420C0(a1: v65);
        }
        __eh34_enter_wind_state(2, 4);
        __eh34_enter_wind_state(4, 5);
        ++v9;
        v11 += 4;
        v20 = v75;
      }
      while ( v9 < v75 );
    }
    else
    {
      v20 = v75;
    }
    v10 = v20 == 0;
LABEL_13:
    if ( !v10 && !sub_180407140(a1: v74) )
    {
      memset(a1: v77, Val: 0, Size: 0x400u);
      v21 = &v77[2];
      do
      {
        *(v21 - 1) = 0;
        *v21 = 0;
        v21 += 2;
        --v22;
      }
      while ( v22 != 0 );
      v77[256] = 0;
      v78 = 0;
      v23 = v74;
      v24 = (__m128 *)v77;
      for ( i = 8; i != 0; --i )
      {
        *v23 = *v24;
        v23[1] = v24[1];
        v23[2] = v24[2];
        v23[3] = v24[3];
        v23[4] = v24[4];
        v23[5] = v24[5];
        v23[6] = v24[6];
        v23 += 8;
        v23[-1] = v24[7];
        v24 += 8;
      }
      v23->m128_u64[0] = v24->m128_u64[0];
    }
    if ( __eh34_unwind(5) )
      goto unwind_state_5;
    __eh34_exit_wind_state(5, 4);
    if ( __eh34_unwind(4) )
      goto unwind_state_4;
    __eh34_exit_wind_state(4, 2);
    v56 = a2;
    v26 = sub_18034C020(a1: &v56, a2: "azimuth");
    sub_1800324F0(a1: (__int64)v67, a2: v26);
    __eh34_enter_wind_state(2, 4);
    sub_18002FF20(a1: (char *)&v59, a2: "manualAzimuth");
    __wind
    {
      v27 = sub_180143E70(a1: a2, a2: v71, a3: &v59, a4: v67);
      v28 = sub_180034420(a1: v27);
      __wind
      {
        v29 = v28;
        v30 = sub_18034C020(a1: &v56, a2: "elevation");
        sub_1800324F0(a1: (__int64)v69, a2: v30);
        __wind
        {
          sub_18002FF20(a1: (char *)&v60, a2: "manualElevation");
          __wind
          {
            v31 = sub_180143E70(a1: a2, a2: v72, a3: &v60, a4: v69);
            v32 = sub_180034420(a1: v31);
            __wind
            {
              v33 = v32;
              v34 = sub_18034C020(a1: &v56, a2: "sourceDistance");
              sub_1800324F0(a1: (__int64)v70, a2: v34);
              __wind
              {
                sub_18002FF20(a1: (char *)&v58, a2: "manualDistance");
                __wind
                {
                  v35 = sub_180143E70(a1: a2, a2: v68, a3: &v58, a4: v70);
                  v56 = __PAIR64__(LODWORD(v33), LODWORD(v29));
                  v57 = sub_180034420(a1: v35);
                  v36 = (float *)sub_1801A8C70(a1: v73, a2: &v56);
                  v37 = (__m128)*(unsigned __int64 *)v36;
                  v38 = v36[2];
                  sub_180033B40(a1: (__int64)v68);
                  sub_180032FC0(a1: &v58);
                  sub_180033B40(a1: (__int64)v70);
                  sub_180033B40(a1: (__int64)v72);
                  sub_180032FC0(a1: &v60);
                  sub_180033B40(a1: (__int64)v69);
                  sub_180033B40(a1: (__int64)v71);
                  sub_180032FC0(a1: &v59);
                  sub_180033B40(a1: (__int64)v67);
                  sub_1800324F0(a1: (__int64)v66, a2: v37.m128_f32[0]);
                }
                __unwind
                {
                  sub_180032FC0(a1: &v58);
                }
              }
              __unwind
              {
                sub_180033B40(a1: (__int64)v70);
              }
            }
            __unwind
            {
              sub_180033B40(a1: (__int64)v72);
            }
          }
          __unwind
          {
            sub_180032FC0(a1: &v60);
          }
        }
        __unwind
        {
          sub_180033B40(a1: (__int64)v69);
        }
      }
      __unwind
      {
        sub_180033B40(a1: (__int64)v71);
      }
    }
    __unwind
    {
      sub_180032FC0(a1: &v59);
    }
    if ( __eh34_unwind(4) )
      goto unwind_state_4;
    __eh34_exit_wind_state(4, 2);
    __wind
    {
      sub_18002FF20(a1: (char *)&v59, a2: "originX");
      __wind
      {
        v39 = sub_180143E70(a1: v64, a2: v71, a3: &v59, a4: v66);
        v40 = sub_180034420(a1: v39);
        v73[0] = v37.m128_u64[0];
        sub_1800324F0(a1: (__int64)v69, a2: _mm_shuffle_ps(v37, v37, 85).m128_f32[0]);
        __wind
        {
          __wind
          {
            sub_18002FF20(a1: (char *)&v60, a2: "originY");
            __wind
            {
              v41 = sub_180143E70(a1: v64, a2: v72, a3: &v60, a4: v69);
              v42 = sub_180034420(a1: v41);
              sub_1800324F0(a1: (__int64)v70, a2: v38);
              __wind
              {
                __wind
                {
                  sub_18002FF20(a1: (char *)&v58, a2: "originZ");
                  __wind
                  {
                    v43 = sub_180143E70(a1: v64, a2: v68, a3: &v58, a4: v70);
                    v56 = __PAIR64__(LODWORD(v42), LODWORD(v40));
                    v57 = sub_180034420(a1: v43);
                    v44 = sub_1801A8B30(a1: v67, a2: (float *)&v56);
                    v45 = (__m128)*(unsigned __int64 *)v44;
                    v46 = v44[2];
                    sub_180033B40(a1: (__int64)v68);
                    sub_180032FC0(a1: &v58);
                    sub_180033B40(a1: (__int64)v70);
                    sub_180033B40(a1: (__int64)v72);
                    sub_180032FC0(a1: &v60);
                    sub_180033B40(a1: (__int64)v69);
                    sub_180033B40(a1: (__int64)v71);
                    sub_180032FC0(a1: &v59);
                    sub_180033B40(a1: (__int64)v66);
                    _InterlockedExchange((volatile __int32 *)(a1 + 57064), _mm_cvtsi128_si32((__m128i)v45));
                    *(_QWORD *)v67 = v45.m128_u64[0];
                    _InterlockedExchange(
                      (volatile __int32 *)(a1 + 57068),
                      _mm_cvtsi128_si32((__m128i)_mm_shuffle_ps(v45, v45, 85)));
                    _InterlockedExchange((volatile __int32 *)(a1 + 57072), v46);
                    *(_BYTE *)(a1 + 57080) = 1;
                    sub_1800324D0(a1: v66, a2: 0);
                  }
                  __unwind
                  {
                    sub_180032FC0(a1: &v58);
                  }
                }
                __unwind
                {
                  sub_180033B40(a1: (__int64)v70);
                }
              }
              __unwind
              {
                sub_180033B40(a1: (__int64)v72);
              }
            }
            __unwind
            {
              sub_180032FC0(a1: &v60);
            }
          }
          __unwind
          {
            sub_180033B40(a1: (__int64)v69);
          }
        }
        __unwind
        {
          sub_180033B40(a1: (__int64)v71);
        }
      }
      __unwind
      {
        sub_180032FC0(a1: &v59);
      }
      sub_18002FF20(a1: (char *)&v58, a2: "gainReference");
      __wind
      {
        v47 = sub_180143E70(a1: v64, a2: v68, a3: &v58, a4: v66);
        LODWORD(v56) = 1118648402;
        v61 = 0;
        v62 = sub_180034420(a1: v47);
        v48 = fdclass(X: v62);
        v49 = &v62;
        if ( v48 > 0 )
          v49 = (float *)&v61;
        v50 = &v61;
        if ( *v49 >= 0.0 )
          v50 = (__int32 *)v49;
        v51 = (__int32 *)&v56;
        if ( *v49 <= 86.610001 )
          v51 = v50;
        _InterlockedExchange((volatile __int32 *)(a1 + 57076), *v51);
        sub_180033B40(a1: (__int64)v68);
        sub_180032FC0(a1: &v58);
        sub_180033B40(a1: (__int64)v66);
      }
      __unwind
      {
        sub_180032FC0(a1: &v58);
      }
    }
    __unwind
    {
      sub_180033B40(a1: (__int64)v66);
    }
    sub_18034D400(a1, a2: v74);
    if ( v75 < 2 )
      goto LABEL_32;
    sub_180032590(a1: v66, a2: 1);
    __wind
    {
      LODWORD(v56) = 1;
      sub_18002FF20(a1: (char *)&v58, a2: "fixedOrigin");
      __wind
      {
        LODWORD(v56) = 3;
        v52 = sub_180143E70(a1: v64, a2: v68, a3: &v58, a4: v66);
        v4 = 7;
        v53 = sub_180034460(a1: v52);
      }
      __unwind
      {
        if ( (v56 & 2) != 0 )
        {
          LODWORD(v56) = v56 & 0xFFFFFFFD;
          sub_180032FC0(a1: &v58);
        }
      }
    }
    __unwind
    {
      if ( (v56 & 1) != 0 )
      {
        LODWORD(v56) = v56 & 0xFFFFFFFE;
        sub_180033B40(a1: (__int64)v66);
      }
    }
    if ( v53 != 0 )
      v54 = 1;
    else
LABEL_32:
      v54 = 0;
    *(_BYTE *)(a1 + 57080) = v54;
    if ( (v4 & 4) != 0 )
    {
      v4 &= ~4u;
      sub_180033B40(a1: (__int64)v68);
    }
    if ( (v4 & 2) != 0 )
    {
      v4 &= ~2u;
      sub_180032FC0(a1: &v58);
    }
    if ( (v4 & 1) != 0 )
      sub_180033B40(a1: (__int64)v66);
    result = sub_1801420C0(a1: v64);
  }
  __unwind
  {
    sub_1801420C0(a1: v64);
  }
  return result;
}
```
