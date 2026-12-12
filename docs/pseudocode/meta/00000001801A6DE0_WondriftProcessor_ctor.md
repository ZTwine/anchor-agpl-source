# `WondriftProcessor_ctor`

- **地址**：`0x1801a6de0`
- **大小**：3698 字节
- **模块**：meta

**地址**：`0x1801a6de0`  
**范围**：`0x1801a6de0` – `0x1801a7c52`（3698 字节）  
**伪代码行数**：812  
**模块**：`meta`  
**说明**：WondriftProcessor 构造函数


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1801A6DE0(__int64 a1)
{
  int v2; // eax
  int v3; // ebx
  int v4; // eax
  int v5; // edi
  int v6; // eax
  int v7; // ebx
  int i; // edi
  char *v9; // rbx
  int j; // edi
  char *v11; // rbx
  __int64 v12; // rax
  __int64 v13; // rbx
  __int64 v14; // r12
  __int64 v15; // rdx
  int v16; // ecx
  __int64 v17; // rcx
  __int64 v18; // rbx
  __int64 k; // rax
  __int64 v20; // r15
  volatile __int32 *v21; // r14
  __int64 v22; // rdi
  __int64 v23; // rcx
  _QWORD *v24; // rax
  __int64 v25; // rcx
  _QWORD *v26; // rax
  _QWORD *v27; // rax
  __int64 m; // rcx
  _QWORD *v29; // rax
  __int64 v30; // rdi
  _QWORD *v31; // rax
  __int64 v32; // rax
  __int64 v33; // rcx
  _QWORD *v34; // rax
  __int64 v35; // rax
  __int64 v36; // rcx
  _QWORD *v37; // rax
  __int64 v38; // rax
  __int64 v39; // rcx
  unsigned __int64 n; // rdi
  _QWORD *v41; // rax
  __int64 v42; // rax
  __int64 v43; // rcx
  _QWORD *v44; // rax
  __int64 v45; // rax
  __int64 v46; // rcx
  _QWORD *v47; // rax
  __int64 v48; // rax
  __int64 v49; // rcx
  _QWORD *v50; // rax
  __int64 v51; // rax
  __int64 v52; // rcx
  _QWORD *v53; // rax
  __int64 v54; // rax
  __int64 v55; // rcx
  _QWORD *v56; // rax
  __int64 v57; // rax
  __int64 v58; // rcx
  _QWORD *v59; // rax
  __int64 v60; // rax
  __int64 v61; // rcx
  _QWORD *v62; // rax
  __int64 v63; // rax
  __int64 v64; // rcx
  unsigned __int64 ii; // rdi
  _QWORD *v66; // rax
  __int64 v67; // rax
  __int32 *v68; // rcx
  unsigned __int64 v69; // rdi
  volatile __int32 *v70; // r13
  _QWORD *v71; // rax
  __int64 v72; // rax
  __int32 *v73; // rcx
  _QWORD *v74; // rax
  __int64 v75; // rax
  __int64 v76; // rcx
  _QWORD *v77; // rax
  __int64 v78; // rax
  __int64 v79; // rcx
  _QWORD *v80; // rax
  __int64 v81; // rax
  __int64 v82; // rcx
  _QWORD *v83; // rax
  __int64 v84; // rax
  __int64 v85; // rcx
  _QWORD *v86; // rax
  __int64 v87; // rax
  __int64 v88; // rcx
  _QWORD *v89; // rax
  __int64 v90; // rax
  __int64 v91; // rcx
  _QWORD *v92; // rax
  __int64 v93; // rax
  __int64 v94; // rcx
  _QWORD *v95; // rax
  __int64 v96; // rax
  __int64 v97; // rcx
  _QWORD *v98; // rax
  __int64 v99; // rax
  __int64 v100; // rdx
  _QWORD *v101; // rax
  __int64 v102; // rax
  _OWORD *v103; // rax
  _OWORD *v104; // rcx
  __int64 v105; // r9
  __int64 v106; // rdx
  __int64 v107; // rbx
  __m128 *v108; // r8
  _OWORD *v109; // rcx
  _OWORD *v110; // rax
  _DWORD *v111; // r9
  int jj; // edx
  __int64 v113; // rcx
  __m128 v114; // xmm2
  __int64 v115; // rdx
  __int64 result; // rax
  __int64 v117; // [rsp+20h] [rbp-E0h]
  __int64 v118; // [rsp+30h] [rbp-D0h] BYREF
  char *v119; // [rsp+38h] [rbp-C8h] BYREF
  volatile __int32 *v120; // [rsp+40h] [rbp-C0h] BYREF
  _DWORD *v121; // [rsp+48h] [rbp-B8h] BYREF
  void *v122[2]; // [rsp+50h] [rbp-B0h] BYREF
  void *Block[2]; // [rsp+60h] [rbp-A0h]
  __int64 v124; // [rsp+70h] [rbp-90h]
  _BYTE v125[16]; // [rsp+78h] [rbp-88h] BYREF
  _BYTE v126[16]; // [rsp+88h] [rbp-78h] BYREF
  _BYTE v127[16]; // [rsp+98h] [rbp-68h] BYREF
  _BYTE v128[16]; // [rsp+A8h] [rbp-58h] BYREF
  char v129; // [rsp+B8h] [rbp-48h] BYREF
  _BYTE v130[1040]; // [rsp+D0h] [rbp-30h] BYREF
  _BYTE v131[1032]; // [rsp+4E0h] [rbp+3E0h] BYREF
  _BYTE v132[40]; // [rsp+8E8h] [rbp+7E8h] BYREF
  _BYTE v133[40]; // [rsp+910h] [rbp+810h] BYREF

  v124 = a1;
  v122[0] = nullptr;
  v122[1] = nullptr;
  Block[0] = nullptr;
  Block[1] = nullptr;
  __wind
  {
    v2 = sub_180055090();
    v3 = v2;
    __wind
    {
      sub_1800308A0(a1: &v121, a2: "Input");
      __wind
      {
        v4 = sub_180060F20(a1: (unsigned int)v122, a2: (unsigned int)v127, a3: (unsigned int)&v121, a4: v3, a5: 1);
        v5 = v4;
        __wind
        {
          v6 = sub_180055090();
          v7 = v6;
          __wind
          {
            sub_1800308A0(a1: &v118, a2: "Output");
            __wind
            {
              sub_180060FB0(a1: v5, a2: (unsigned int)v125, a3: (unsigned int)&v118, a4: v7, a5: 1);
              __wind
              {
                sub_18005ACF0();
                sub_18005AFB0(a1: v126);
                sub_18005AFB0(a1: v125);
                sub_180032FC0(a1: &v118);
                sub_18001A840(a1: v132);
                sub_18005AFB0(a1: v128);
                sub_18005AFB0(a1: v127);
                sub_180032FC0(a1: &v121);
                sub_18001A840(a1: v133);
                for ( i = 0; i < SHIDWORD(Block[1]); ++i )
                {
                  v9 = (char *)Block[0] + 56 * i;
                  sub_18001A840(a1: v9 + 8);
                  sub_180032FC0(a1: v9);
                }
                HIDWORD(Block[1]) = 0;
                free(Block: Block[0]);
                for ( j = 0; j < SHIDWORD(v122[1]); ++j )
                {
                  v11 = (char *)v122[0] + 56 * j;
                  sub_18001A840(a1: v11 + 8);
                  sub_180032FC0(a1: v11);
                }
                HIDWORD(v122[1]) = 0;
                free(Block: v122[0]);
                *(_QWORD *)a1 = &WondriftProcessor::`vftable';
                v119 = &v129;
              }
              __unwind
              {
                sub_18005B450(a1: v125);
              }
            }
            __unwind
            {
              sub_180032FC0(a1: &v118);
            }
          }
          __unwind
          {
            sub_18001B170(a1: v132);
          }
        }
        __unwind
        {
          sub_18005B450(a1: v127);
        }
      }
      __unwind
      {
        sub_180032FC0(a1: &v121);
      }
    }
    __unwind
    {
      sub_18001B170(a1: v133);
    }
  }
  __unwind
  {
    sub_18005B450(a1: v122);
  }
  __wind
  {
    v12 = sub_1801AA310();
    v13 = v12;
    __wind
    {
      sub_18002FF20(a1: &v120, a2: "WONDRIFT");
      v14 = a1 + 352;
      v117 = v13;
      v15 = a1;
      v16 = a1 + 352;
    }
    __unwind
    {
      sub_1800AC940(a1: v119, a2: v15, a3: 0, a4: &v120, a5: v117);
    }
    __wind
    {
      sub_1801A2310(a1: v16, a2: v15, a3: 0, a4: (unsigned int)&v120, a5: v117);
      sub_180032FC0(a1: &v120);
      unknown_libname_3(a1: a1 + 544);
      v17 = a1 + 592;
    }
    __unwind
    {
      sub_180032FC0(a1: &v120);
    }
    __wind
    {
      __wind
      {
        sub_1800308A0(a1: v17, a2: "Not prepared");
        *(_QWORD *)(a1 + 600) = 0;
        *(_QWORD *)(a1 + 608) = 0;
        *(_QWORD *)(a1 + 616) = 0;
        *(_QWORD *)(a1 + 624) = 0;
        sub_1801A6610(a1: a1 + 632);
        *(_BYTE *)(a1 + 1896) = 0;
        *(_QWORD *)(a1 + 1904) = 0;
        *(_QWORD *)(a1 + 1912) = 0;
        *(_QWORD *)(a1 + 1920) = 0;
        *(_QWORD *)(a1 + 1928) = 0;
        *(_QWORD *)(a1 + 1936) = 0;
        *(_QWORD *)(a1 + 1944) = 0;
        *(_QWORD *)(a1 + 1952) = 0;
        *(_QWORD *)(a1 + 1960) = 0;
        *(_QWORD *)(a1 + 1968) = 0;
        *(_QWORD *)(a1 + 1976) = 0;
        *(_QWORD *)(a1 + 1984) = 0;
        *(_QWORD *)(a1 + 1992) = 0;
        sub_1801A6610(a1: a1 + 2000);
        *(_DWORD *)(a1 + 3264) = 0;
        *(_WORD *)(a1 + 3268) = 0;
        *(_QWORD *)(a1 + 3272) = 0;
        *(_DWORD *)(a1 + 3280) = 0;
        sub_1801A6610(a1: a1 + 3288);
        *(_BYTE *)(a1 + 4552) = 0;
        *(_QWORD *)(a1 + 4556) = 0;
        *(_QWORD *)(a1 + 4564) = 0;
        *(_QWORD *)(a1 + 4572) = 0;
        *(_QWORD *)(a1 + 4580) = 0;
        *(_WORD *)(a1 + 4588) = 0;
        *(_OWORD *)(a1 + 4592) = 0;
        *(_OWORD *)(a1 + 4608) = 0;
        *(_OWORD *)(a1 + 4624) = 0;
        *(_OWORD *)(a1 + 4640) = 0;
        *(_OWORD *)(a1 + 4656) = 0;
        *(_OWORD *)(a1 + 4672) = 0;
        *(_OWORD *)(a1 + 4688) = 0;
        *(_QWORD *)(a1 + 4704) = 0;
        *(_BYTE *)(a1 + 4712) = 0;
        *(_QWORD *)(a1 + 4716) = 0;
        *(_QWORD *)(a1 + 4724) = 0;
        *(_QWORD *)(a1 + 4732) = 0;
        *(_DWORD *)(a1 + 4740) = 0;
        *(_QWORD *)(a1 + 4744) = 1464747090;
        *(_DWORD *)(a1 + 4752) = 0;
        *(_BYTE *)(a1 + 4756) = 0;
        *(_QWORD *)(a1 + 4760) = 0;
        *(_QWORD *)(a1 + 4768) = 0x4010000000000000LL;
        *(_QWORD *)(a1 + 4776) = 0;
        *(_QWORD *)(a1 + 4784) = 0;
        *(_QWORD *)(a1 + 4792) = 0;
        *(_QWORD *)(a1 + 4800) = 0;
        *(_QWORD *)(a1 + 4808) = 0;
        *(_QWORD *)(a1 + 4816) = 0;
        sub_1801A6700(a1: a1 + 4824);
        unknown_libname_3(a1: a1 + 52392);
        *(_DWORD *)(a1 + 52440) = 0;
        v18 = a1 + 52448;
        *(_DWORD *)(a1 + 52448) = 0;
        *(_DWORD *)(a1 + 52460) = 0;
        memset(a1: (void *)(a1 + 52484), Val: 0, Size: 0x16Cu);
        for ( k = 10; k != 0; --k )
        {
          *(_QWORD *)v18 = 0;
          *(_DWORD *)(v18 + 8) = 0;
          *(_QWORD *)(v18 + 16) = 0;
          *(_QWORD *)(v18 + 24) = 0;
          *(_DWORD *)(v18 + 32) = 0;
          v18 += 40;
        }
        *(_DWORD *)(a1 + 52848) = 0;
        *(_DWORD *)(a1 + 52852) = -1;
        *(_QWORD *)(a1 + 52856) = 0;
        *(_DWORD *)(a1 + 52864) = 0;
        sub_1801A6350(a1: a1 + 52872);
        *(_BYTE *)(a1 + 54272) = 0;
        *(_QWORD *)(a1 + 54276) = 0;
        *(_QWORD *)(a1 + 54284) = 0;
        *(_QWORD *)(a1 + 54292) = 0;
        *(_DWORD *)(a1 + 54300) = 1065353216;
        *(_WORD *)(a1 + 54304) = 0;
        *(_QWORD *)(a1 + 54308) = 0;
        *(_DWORD *)(a1 + 54316) = 0;
        *(_QWORD *)(a1 + 54320) = 0;
        *(_QWORD *)(a1 + 54328) = 0;
        *(_QWORD *)(a1 + 54336) = 0;
        *(_DWORD *)(a1 + 54344) = -1082130432;
        *(_QWORD *)(a1 + 54348) = 0;
        *(_DWORD *)(a1 + 54356) = 0;
        *(_DWORD *)(a1 + 54360) = 0x1000000;
        *(_WORD *)(a1 + 54364) = 1;
        v20 = a1 + 54368;
        *(_DWORD *)(a1 + 54368) = 0;
        *(_DWORD *)(a1 + 54372) = 1065353216;
        *(_QWORD *)(a1 + 54376) = 0;
        *(_QWORD *)(a1 + 54384) = 0;
        *(_QWORD *)(a1 + 54392) = 0;
        *(_QWORD *)(a1 + 54400) = 0;
        *(_QWORD *)(a1 + 54408) = 0;
        *(_QWORD *)(a1 + 54416) = 0;
        *(_QWORD *)(a1 + 54424) = 0;
        *(_QWORD *)(a1 + 54432) = 0;
        *(_QWORD *)(a1 + 54440) = 0;
        memset(a1: (void *)(a1 + 54448), Val: 0, Size: 0xC0u);
        v21 = (volatile __int32 *)(a1 + 54640);
        *(_OWORD *)(a1 + 54640) = 0;
        *(_OWORD *)(a1 + 54656) = 0;
        *(_OWORD *)(a1 + 54672) = 0;
        *(_OWORD *)(a1 + 54688) = 0;
        *(_OWORD *)(a1 + 54704) = 0;
        *(_OWORD *)(a1 + 54720) = 0;
        *(_OWORD *)(a1 + 54736) = 0;
        *(_OWORD *)(a1 + 54752) = 0;
        *(_OWORD *)(a1 + 54768) = 0;
        *(_OWORD *)(a1 + 54784) = 0;
        *(_OWORD *)(a1 + 54800) = 0;
        *(_QWORD *)(a1 + 54816) = 0;
        v120 = (volatile __int32 *)(a1 + 54824);
        *(_OWORD *)(a1 + 54824) = 0;
        *(_OWORD *)(a1 + 54840) = 0;
        *(_QWORD *)(a1 + 54856) = 0;
        *(_DWORD *)(a1 + 54864) = 0;
        *(_OWORD *)(a1 + 54872) = 0;
        *(_OWORD *)(a1 + 54888) = 0;
        *(_OWORD *)(a1 + 54904) = 0;
        *(_OWORD *)(a1 + 54920) = 0;
        *(_OWORD *)(a1 + 54936) = 0;
        unknown_libname_3(a1: a1 + 54952);
        memset(a1: (void *)(a1 + 55000), Val: 0, Size: 0x400u);
        v22 = 64;
        v23 = 64;
        v24 = (_QWORD *)(a1 + 55008);
        do
        {
          *(v24 - 1) = 0;
          *v24 = 0;
          v24 += 2;
          --v23;
        }
        while ( v23 != 0 );
        v121 = (_DWORD *)(a1 + 56024);
        *(_DWORD *)(a1 + 56024) = 0;
        *(_BYTE *)(a1 + 56028) = 0;
        memset(a1: (void *)(a1 + 56032), Val: 0, Size: 0x400u);
        v25 = 64;
        v26 = (_QWORD *)(a1 + 56040);
        do
        {
          *(v26 - 1) = 0;
          *v26 = 0;
          v26 += 2;
          --v25;
        }
        while ( v25 != 0 );
        *(_DWORD *)(a1 + 57056) = 0;
        *(_BYTE *)(a1 + 57060) = 0;
        *(_QWORD *)(a1 + 57064) = 0;
        *(_DWORD *)(a1 + 57072) = -1082130432;
        *(_DWORD *)(a1 + 57076) = 0;
        *(_BYTE *)(a1 + 57080) = 0;
        v27 = (_QWORD *)(a1 + 57084);
        for ( m = 64; m != 0; --m )
        {
          *v27 = 0;
          v27[1] = 0;
          v27 += 2;
        }
        *(_DWORD *)(a1 + 58108) = 0;
        *(_BYTE *)(a1 + 58112) = 0;
        *(_QWORD *)(a1 + 58116) = 0;
        *(_QWORD *)(a1 + 58128) = 0;
        *(_QWORD *)(a1 + 58136) = 0;
        *(_QWORD *)(a1 + 58144) = 0;
        *(_QWORD *)(a1 + 58152) = 0;
        *(_DWORD *)(a1 + 58160) = -1082130432;
        *(_QWORD *)(a1 + 58168) = 0;
        *(_QWORD *)(a1 + 58176) = 0;
        *(_QWORD *)(a1 + 58184) = 0x40E7700000000000LL;
        *(_QWORD *)(a1 + 58192) = 0;
        *(_QWORD *)(a1 + 58200) = 0;
        *(_WORD *)(a1 + 58208) = 0;
        *(_QWORD *)(a1 + 58212) = 0;
        *(_DWORD *)(a1 + 58220) = -1082130432;
        *(_DWORD *)(a1 + 58224) = 0;
        *(_DWORD *)(a1 + 58228) = 1065353216;
        *(_QWORD *)(a1 + 58232) = 0;
        *(_QWORD *)(a1 + 58240) = 0;
        *(_QWORD *)(a1 + 58248) = 0;
        memset(a1: (void *)(a1 + 58256), Val: 0, Size: 0x400u);
        v29 = (_QWORD *)(a1 + 58264);
        do
        {
          *(v29 - 1) = 0;
          *v29 = 0;
          v29 += 2;
          --v22;
        }
        while ( v22 != 0 );
        *(_DWORD *)(a1 + 59280) = 0;
        *(_BYTE *)(a1 + 59284) = 0;
        *(_BYTE *)(a1 + 59288) = 0;
        *(_QWORD *)(a1 + 59292) = 0;
        *(_WORD *)(a1 + 59300) = 0;
        *(_BYTE *)(a1 + 59302) = 0;
        *(_QWORD *)(a1 + 54376) = v20;
        v30 = a1 + 54372;
        *(_QWORD *)(a1 + 54384) = a1 + 54372;
        v31 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "wet");
        v32 = sub_1801A4D10(a1: v14, a2: *v31);
        v33 = a1 + 54368;
        if ( v32 != 0 )
          v33 = v32;
        *(_QWORD *)(a1 + 54392) = v33;
        v34 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "bypass");
        v35 = sub_1801A4D10(a1: v14, a2: *v34);
        v36 = a1 + 54368;
        if ( v35 != 0 )
          v36 = v35;
        *(_QWORD *)(a1 + 54400) = v36;
        *(_QWORD *)(a1 + 54408) = v30;
        *(_QWORD *)(a1 + 54416) = v20;
        v37 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "output");
        v38 = sub_1801A4D10(a1: v14, a2: *v37);
        v39 = a1 + 54368;
        if ( v38 != 0 )
          v39 = v38;
        *(_QWORD *)(a1 + 54424) = v39;
        *(_QWORD *)(a1 + 54432) = v30;
        *(_QWORD *)(a1 + 54440) = v20;
        for ( n = 0; n < 14; ++n )
        {
          v41 = (_QWORD *)sub_180030EA0(a1: &v119, a2: off_180448010[n]);
          v42 = sub_1801A4D10(a1: v14, a2: *v41);
          v43 = a1 + 54368;
          if ( v42 != 0 )
            v43 = v42;
          *(_QWORD *)(a1 + n * 8 + 4592) = v43;
        }
        v44 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "hrtfProfile");
        v45 = sub_1801A4D10(a1: v14, a2: *v44);
        v46 = a1 + 54368;
        if ( v45 != 0 )
          v46 = v45;
        *(_QWORD *)(a1 + 4792) = v46;
        v47 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "motionSync");
        v48 = sub_1801A4D10(a1: v14, a2: *v47);
        v49 = a1 + 54368;
        if ( v48 != 0 )
          v49 = v48;
        *(_QWORD *)(a1 + 4784) = v49;
        v50 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "depth");
        v51 = sub_1801A4D10(a1: v14, a2: *v50);
        v52 = a1 + 54368;
        if ( v51 != 0 )
          v52 = v51;
        *(_QWORD *)(a1 + 4776) = v52;
        v53 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "controlSource");
        v54 = sub_1801A4D10(a1: v14, a2: *v53);
        v55 = a1 + 54368;
        if ( v54 != 0 )
          v55 = v54;
        *(_QWORD *)(a1 + 600) = v55;
        v56 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "azimuth");
        v57 = sub_1801A4D10(a1: v14, a2: *v56);
        v58 = a1 + 54368;
        if ( v57 != 0 )
          v58 = v57;
        *(_QWORD *)(a1 + 4800) = v58;
        v59 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "elevation");
        v60 = sub_1801A4D10(a1: v14, a2: *v59);
        v61 = a1 + 54368;
        if ( v60 != 0 )
          v61 = v60;
        *(_QWORD *)(a1 + 4808) = v61;
        v62 = (_QWORD *)sub_180030EA0(a1: &v119, a2: "sourceDistance");
        v63 = sub_1801A4D10(a1: v14, a2: *v62);
        v64 = a1 + 54368;
        if ( v63 != 0 )
          v64 = v63;
        *(_QWORD *)(a1 + 4816) = v64;
        for ( ii = 0; ii < 24; ++ii )
        {
          v66 = (_QWORD *)sub_180030EA0(a1: &v119, a2: off_180448080[ii]);
          v67 = sub_1801A4D10(a1: v14, a2: *v66);
          v68 = (__int32 *)(a1 + 54368);
          if ( v67 != 0 )
            v68 = (__int32 *)v67;
          *(_QWORD *)(a1 + ii * 8 + 54448) = v68;
          _InterlockedExchange(v21++, *v68);
        }
        v69 = 0;
        v70 = v120;
        do
        {
          v71 = (_QWORD *)sub_180030EA0(a1: &v119, a2: off_1804481C0[v69]);
          v72 = sub_1801A4D10(a1: v14, a2: *v71);
          v73 = (__int32 *)(a1 + 54368);
          if ( v72 != 0 )
            v73 = (__int32 *)v72;
          *(_QWORD *)(a1 + v69 * 8 + 54736) = v73;
          _InterlockedExchange(v70, *v73);
          ++v69;
          ++v70;
        }
        while ( v69 < 11 );
        v74 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "spatialExtension");
        v75 = sub_1801A4D10(a1: v14, a2: *v74);
        v76 = a1 + 54368;
        if ( v75 != 0 )
          v76 = v75;
        *(_QWORD *)(a1 + 54872) = v76;
        v77 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "effectStrength");
        v78 = sub_1801A4D10(a1: v14, a2: *v77);
        v79 = a1 + 54368;
        if ( v78 != 0 )
          v79 = v78;
        *(_QWORD *)(a1 + 54880) = v79;
        v80 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "colossusScale");
        v81 = sub_1801A4D10(a1: v14, a2: *v80);
        v82 = a1 + 54368;
        if ( v81 != 0 )
          v82 = v81;
        *(_QWORD *)(a1 + 54888) = v82;
        v83 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "monoMonitor");
        v84 = sub_1801A4D10(a1: v14, a2: *v83);
        v85 = a1 + 54368;
        if ( v84 != 0 )
          v85 = v84;
        *(_QWORD *)(a1 + 54896) = v85;
        v86 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "innovationFamily");
        v87 = sub_1801A4D10(a1: v14, a2: *v86);
        v88 = a1 + 54368;
        if ( v87 != 0 )
          v88 = v87;
        *(_QWORD *)(a1 + 54904) = v88;
        v89 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "layerLevel");
        v90 = sub_1801A4D10(a1: v14, a2: *v89);
        v91 = a1 + 54368;
        if ( v90 != 0 )
          v91 = v90;
        *(_QWORD *)(a1 + 54912) = v91;
        v92 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "layerMotion");
        v93 = sub_1801A4D10(a1: v14, a2: *v92);
        v94 = a1 + 54368;
        if ( v93 != 0 )
          v94 = v93;
        *(_QWORD *)(a1 + 54920) = v94;
        v95 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "layerDelay");
        v96 = sub_1801A4D10(a1: v14, a2: *v95);
        v97 = a1 + 54368;
        if ( v96 != 0 )
          v97 = v96;
        *(_QWORD *)(a1 + 54928) = v97;
        v98 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "eventDuration");
        v99 = sub_1801A4D10(a1: v14, a2: *v98);
        v100 = a1 + 54368;
        if ( v99 != 0 )
          v100 = v99;
        *(_QWORD *)(a1 + 54936) = v100;
        v101 = (_QWORD *)sub_180030EA0(a1: &v118, a2: "eventTrigger");
        v102 = sub_1801A4D10(a1: v14, a2: *v101);
        if ( v102 != 0 )
          v20 = v102;
        *(_QWORD *)(a1 + 54944) = v20;
        v103 = (_OWORD *)sub_180406A00(a1: v131);
        v104 = v130;
        v105 = 8;
        v106 = 8;
        v107 = a1 + 57084;
        do
        {
          *v104 = *v103;
          v104[1] = v103[1];
          v104[2] = v103[2];
          v104[3] = v103[3];
          v104[4] = v103[4];
          v104[5] = v103[5];
          v104[6] = v103[6];
          v104 += 8;
          *(v104 - 1) = v103[7];
          v103 += 8;
          --v106;
        }
        while ( v106 != 0 );
        *(_QWORD *)v104 = *(_QWORD *)v103;
        v108 = (__m128 *)(a1 + 55000);
        v109 = (_OWORD *)(a1 + 55000);
        v110 = v130;
        do
        {
          *v109 = *v110;
          v109[1] = v110[1];
          v109[2] = v110[2];
          v109[3] = v110[3];
          v109[4] = v110[4];
          v109[5] = v110[5];
          v109[6] = v110[6];
          v109 += 8;
          *(v109 - 1) = v110[7];
          v110 += 8;
          --v105;
        }
        while ( v105 != 0 );
        *(_QWORD *)v109 = *(_QWORD *)v110;
        _InterlockedIncrement((volatile signed __int32 *)(a1 + 58116));
        v111 = v121;
        *(_DWORD *)(a1 + 58108) = *v121;
        *(_BYTE *)(a1 + 58112) = *(_BYTE *)(a1 + 56028);
        for ( jj = 0; jj < *v111; ++v108 )
        {
          v113 = 2LL * jj;
          v114 = *v108;
          *(_DWORD *)(v107 + 8 * v113) = *v108;
          *(_DWORD *)(v107 + 8 * v113 + 4) = _mm_shuffle_ps(v114, v114, 85).m128_u32[0];
          *(_DWORD *)(v107 + 8 * v113 + 8) = _mm_shuffle_ps(v114, v114, 170).m128_u32[0];
          *(_DWORD *)(v107 + 8 * v113 + 12) = _mm_shuffle_ps(v114, v114, 255).m128_u32[0];
          ++jj;
        }
        _InterlockedIncrement((volatile signed __int32 *)(a1 + 58116));
        v118 = 0;
        sub_18002FFB0(a1: &v118);
        sub_18002FFB0(a1: &v120);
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
                                        sub_18034B090();
                                        sub_180032FC0(a1: &v120);
                                        sub_180032FC0(a1: &v118);
                                        result = a1;
                                      }
                                      __unwind
                                      {
                                        sub_180032FC0(a1: &v120);
                                      }
                                    }
                                    __unwind
                                    {
                                      sub_180032FC0(a1: &v118);
                                    }
                                  }
                                  __unwind
                                  {
                                    sub_18001AF60(a1: v124 + 58232);
                                  }
                                }
                                __unwind
                                {
                                  sub_1800BA970(a1: v124 + 58128);
                                }
                              }
                              __unwind
                              {
                                DeleteCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(v124 + 54952));
                              }
                            }
                            __unwind
                            {
                              DeleteCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(v124 + 52392));
                            }
                          }
                          __unwind
                          {
                            sub_180401740(a1: v124 + 4824);
                          }
                        }
                        __unwind
                        {
                          sub_18001B190(a1: v124 + 3288);
                        }
                      }
                      __unwind
                      {
                        sub_18001B190(a1: v124 + 2000);
                      }
                    }
                    __unwind
                    {
                      sub_1801A7C60(a1: v124 + 1976);
                    }
                  }
                  __unwind
                  {
                    sub_1801A7C60(a1: v124 + 1952);
                  }
                }
                __unwind
                {
                  sub_1801A7C60(a1: v124 + 1928);
                }
              }
              __unwind
              {
                sub_1801A7C60(a1: v124 + 1904);
              }
            }
            __unwind
            {
              sub_18001B190(a1: v124 + 632);
            }
          }
          __unwind
          {
            sub_18001AF70(a1: v124 + 608);
          }
        }
        __unwind
        {
          sub_180032FC0(a1: v124 + 592);
        }
      }
      __unwind
      {
        DeleteCriticalSection(lpCriticalSection: (LPCRITICAL_SECTION)(v124 + 544));
      }
    }
    __unwind
    {
      sub_1801A2FE0(a1: v124 + 352);
    }
  }
  __unwind
  {
    sub_18005B260(a1: v124, a2: v115);
  }
  return result;
}
```
