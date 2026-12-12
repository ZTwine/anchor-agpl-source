# `WondriftProcessor_process`

- **地址**：`0x1801abc20`
- **大小**：5826 字节
- **模块**：meta

**地址**：`0x1801abc20`  
**范围**：`0x1801abc20` – `0x1801ad2e2`（5826 字节）  
**伪代码行数**：780  
**模块**：`meta`  
**说明**：宿主 process 入口，构造 350-float 快照


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1801ABC20(__int64 a1, __int64 a2, char a3)
{
  char v6; // al
  int v7; // ecx
  unsigned __int64 v8; // rdx
  float *v9; // r8
  float **v10; // r9
  unsigned __int64 v11; // rdx
  float *v12; // r8
  float **v13; // r9
  float v14; // xmm0_4
  __int64 v15; // rax
  bool v16; // al
  unsigned int v17; // ecx
  unsigned int v18; // edx
  int v19; // edx
  int v20; // ecx
  unsigned int v21; // edx
  unsigned int v22; // ecx
  __int64 v23; // rdi
  int i; // r13d
  int v25; // esi
  __int64 v26; // r12
  __int64 v27; // rcx
  _QWORD *v28; // rax
  int v29; // r10d
  int *v30; // r9
  _BYTE *v31; // r11
  _BYTE *v32; // rbx
  int v33; // ecx
  int v34; // edx
  int v35; // r8d
  _OWORD *v36; // rcx
  _OWORD *v37; // rax
  __int64 j; // rdx
  const char *v39; // r13
  _OWORD *v40; // rax
  _OWORD *v41; // rcx
  bool v42; // al
  int v43; // eax
  int v44; // ecx
  int v45; // edx
  unsigned int v46; // edx
  unsigned int v47; // ecx
  int v48; // eax
  float v49; // ebx
  float v50; // edi
  float v51; // esi
  float *v52; // rax
  __m128 v53; // xmm3
  float v54; // ecx
  float v55; // xmm6_4
  float v56; // xmm8_4
  float v57; // xmm9_4
  double *v58; // rax
  __m128 v59; // xmm2
  float v60; // eax
  __int64 v61; // rax
  __int64 v62; // rax
  char v63; // r12
  float v64; // ebx
  float v65; // edi
  float v66; // esi
  float *v67; // rax
  float v68; // xmm3_4
  float v69; // xmm3_4
  float v70; // xmm0_4
  __int64 v71; // r8
  _QWORD *v72; // rcx
  _QWORD *v73; // rdx
  __int64 v74; // rcx
  __int64 v75; // xmm8_8
  __int16 v76; // bx
  __int128 v77; // xmm6
  bool v78; // al
  __int128 v79; // xmm1
  bool v80; // al
  __int128 v81; // xmm1
  bool v82; // al
  char v83; // cl
  double v84; // xmm1_8
  int v85; // ecx
  char v86; // cl
  char v87; // dl
  char v88; // al
  bool v89; // bl
  char v90; // al
  char v91; // si
  int v92; // edi
  int v93; // eax
  double v94; // xmm0_8
  signed __int32 v95; // ecx
  bool v96; // r12
  int v97; // edx
  int v98; // eax
  int v99; // esi
  __int64 v100; // rdi
  unsigned int v101; // ebx
  float v102; // xmm1_4
  float v103; // xmm10_4
  float v104; // xmm6_4
  float v105; // xmm2_4
  float v106; // xmm7_4
  float v107; // ebx
  float v108; // xmm9_4
  float v109; // xmm6_4
  float v110; // xmm0_4
  float v111; // xmm8_4
  char v112; // al
  double v113; // xmm0_8
  double v115; // [rsp+38h] [rbp-D0h] BYREF
  int v116; // [rsp+40h] [rbp-C8h]
  char v117; // [rsp+48h] [rbp-C0h]
  _BYTE v118[7]; // [rsp+49h] [rbp-BFh] BYREF
  __int128 v119; // [rsp+58h] [rbp-B0h] BYREF
  int v120; // [rsp+68h] [rbp-A0h]
  int v121; // [rsp+6Ch] [rbp-9Ch]
  __int64 v122; // [rsp+70h] [rbp-98h] BYREF
  __int128 v123; // [rsp+78h] [rbp-90h] BYREF
  __m256i v124; // [rsp+88h] [rbp-80h]
  double v125; // [rsp+A8h] [rbp-60h]
  double X; // [rsp+B8h] [rbp-50h]
  __int64 v127; // [rsp+D8h] [rbp-30h]
  char v128; // [rsp+E0h] [rbp-28h]
  _QWORD Src[176]; // [rsp+E8h] [rbp-20h] BYREF
  _BYTE v130[1024]; // [rsp+668h] [rbp+560h] BYREF
  int v131; // [rsp+A68h] [rbp+960h]
  char v132; // [rsp+A6Ch] [rbp+964h]

  v117 = a3;
  sub_1804016E0(a1: v118);
  sub_180052590(a1: &v122);
  v6 = *(_BYTE *)(a1 + 59302);
  *(_BYTE *)(a1 + 59302) = 0;
  if ( v6 != 0 )
    *(_WORD *)(a1 + 52384) = 257;
  v7 = *(_DWORD *)(a1 + 52864);
  v120 = v7;
  if ( *(int *)a2 >= 2 )
  {
    if ( *(_BYTE *)(a1 + 52184) == 0 )
    {
      if ( *(_DWORD *)(a1 + 264) == 1 && *(int *)(a2 + 4) > 0 && *(_BYTE *)(a2 + 288) == 0 )
      {
        *(_BYTE *)(a2 + 288) = 0;
        sub_180052790(a1: *(_QWORD *)(*(_QWORD *)(a2 + 16) + 8LL), a2: **(_QWORD **)(a2 + 16));
      }
      goto LABEL_203;
    }
    v121 = v7 & 1;
    if ( (v7 & 1) == 0 )
    {
      if ( *(_BYTE *)(a1 + 54363) == 0 )
      {
        v8 = 0;
        v9 = (float *)(a1 + 54640);
        v10 = (float **)(a1 + 54448);
        while ( v8 - 6 <= 1 || **v10 == *v9 )
        {
          ++v8;
          ++v10;
          ++v9;
          if ( v8 >= 0x18 )
            goto LABEL_17;
        }
        *(_BYTE *)(a1 + 54363) = 1;
        *(_BYTE *)(a1 + 54364) = 1;
      }
LABEL_17:
      if ( *(_BYTE *)(a1 + 54364) == 0 )
      {
        v11 = 0;
        v12 = (float *)(a1 + 54824);
        v13 = (float **)(a1 + 54736);
        while ( **v13 == *v12 )
        {
          ++v11;
          ++v13;
          ++v12;
          if ( v11 >= 0xB )
            goto LABEL_23;
        }
        *(_BYTE *)(a1 + 54363) = 1;
        *(_BYTE *)(a1 + 54364) = 1;
      }
LABEL_23:
      if ( **(float **)(a1 + 54904) >= 1.0 )
      {
        *(_BYTE *)(a1 + 54363) = 1;
        *(_BYTE *)(a1 + 54364) = 1;
      }
    }
    sub_1801A6350(a1: Src);
    HIDWORD(Src[0]) = (int)**(float **)(a1 + 4792);
    LODWORD(Src[0]) = **(_DWORD **)(a1 + 4776);
    v115 = **(float **)(a1 + 54376) + 6.755399441055744e15;
    LODWORD(Src[1]) = LODWORD(v115);
    v115 = **(float **)(a1 + 54416) + 6.755399441055744e15;
    HIDWORD(Src[1]) = LODWORD(v115);
    LODWORD(Src[2]) = **(_DWORD **)(a1 + 54384);
    HIDWORD(Src[2]) = **(_DWORD **)(a1 + 54392);
    LODWORD(Src[3]) = **(_DWORD **)(a1 + 54408);
    LODWORD(Src[4]) = **(_DWORD **)(a1 + 54432);
    HIDWORD(Src[3]) = **(_DWORD **)(a1 + 54424);
    BYTE6(Src[4]) = **(float **)(a1 + 54440) > 0.5;
    if ( a3 != 0 || (v14 = **(float **)(a1 + 54400), BYTE4(Src[4]) = 0, v14 > 0.5) )
      BYTE4(Src[4]) = 1;
    BYTE5(Src[4]) = *(_BYTE *)(a1 + 54361);
    LOBYTE(Src[6]) = *(_BYTE *)(a1 + 54363);
    BYTE3(Src[6]) = *(_BYTE *)(a1 + 54364);
    v15 = sub_18034C1B0(a1, a2: &v119);
    *(_QWORD *)((char *)&Src[6] + 4) = *(_QWORD *)v15;
    HIDWORD(Src[7]) = *(_DWORD *)(v15 + 8);
    v16 = **(float **)(a1 + 54600) > 0.5 && *(int *)(a1 + 264) > 1;
    BYTE1(Src[6]) = v16;
    BYTE2(Src[6]) = **(float **)(a1 + 54624) > 0.5;
    LODWORD(Src[158]) = **(_DWORD **)(a1 + 54608);
    HIDWORD(Src[158]) = **(_DWORD **)(a1 + 54616);
    v17 = *(_DWORD *)(a1 + 54280);
    v18 = *(_DWORD *)(a1 + 54284);
    HIDWORD(Src[9]) = *(_DWORD *)(a1 + 54276);
    Src[10] = __PAIR64__(v18, v17);
    LODWORD(Src[11]) = *(_DWORD *)(a1 + 54300);
    v115 = **(float **)(a1 + 54472) + 6.755399441055744e15;
    LODWORD(Src[8]) = LODWORD(v115);
    HIDWORD(Src[11]) = **(_DWORD **)(a1 + 54480);
    LOBYTE(Src[9]) = **(float **)(a1 + 54488) > 0.5;
    BYTE1(Src[9]) = **(float **)(a1 + 4784) > 0.5;
    HIDWORD(Src[8]) = (int)**(float **)(a1 + 4784) + 1;
    LODWORD(Src[12]) = **(_DWORD **)(a1 + 54512);
    HIDWORD(Src[12]) = **(_DWORD **)(a1 + 54520);
    LODWORD(Src[13]) = **(_DWORD **)(a1 + 54528);
    BYTE2(Src[9]) = **(float **)(a1 + 54536) > 0.5;
    HIDWORD(Src[13]) = **(_DWORD **)(a1 + 54544);
    v19 = **(_DWORD **)(a1 + 54560);
    v20 = **(_DWORD **)(a1 + 54568);
    LODWORD(Src[14]) = **(_DWORD **)(a1 + 54552);
    HIDWORD(Src[14]) = v19;
    LODWORD(Src[15]) = v20;
    v21 = **(_DWORD **)(a1 + 54584);
    v22 = **(_DWORD **)(a1 + 54592);
    HIDWORD(Src[15]) = **(_DWORD **)(a1 + 54576);
    Src[16] = __PAIR64__(v22, v21);
    v23 = a1 + 57084;
    for ( i = 0; i < 3; ++i )
    {
      v25 = *(_DWORD *)(a1 + 58116);
      v26 = 8;
      if ( v25 == *(_DWORD *)(a1 + 58120) )
        break;
      if ( (v25 & 1) == 0 )
      {
        memset(a1: v130, Val: 0, Size: sizeof(v130));
        v27 = 64;
        v28 = &v130[8];
        do
        {
          *(v28 - 1) = 0;
          *v28 = 0;
          v28 += 2;
          --v27;
        }
        while ( v27 != 0 );
        v131 = *(_DWORD *)(a1 + 58108);
        v132 = *(_BYTE *)(a1 + 58112);
        if ( (unsigned int)v131 <= 0x40 )
        {
          v29 = 0;
          if ( v131 > 0 )
          {
            v30 = (int *)(a1 + 57092);
            v31 = &v130[-v23];
            v32 = &v130[-v23 + 4];
            do
            {
              v33 = *(v30 - 1);
              v34 = *v30;
              v35 = v30[1];
              *(_DWORD *)&v31[(_QWORD)v30 - 8] = *(v30 - 2);
              *(_DWORD *)&v32[(_QWORD)v30 - 8] = v33;
              *(_DWORD *)&v31[(_QWORD)v30] = v34;
              *(_DWORD *)&v32[(_QWORD)v30] = v35;
              ++v29;
              v30 += 4;
            }
            while ( v29 < v131 );
          }
          if ( v25 == *(_DWORD *)(a1 + 58116) )
          {
            v36 = (_OWORD *)(a1 + 56032);
            v37 = v130;
            for ( j = 8; j != 0; --j )
            {
              *v36 = *v37;
              v36[1] = v37[1];
              v36[2] = v37[2];
              v36[3] = v37[3];
              v36[4] = v37[4];
              v36[5] = v37[5];
              v36[6] = v37[6];
              v36 += 8;
              *(v36 - 1) = v37[7];
              v37 += 8;
            }
            *(_QWORD *)v36 = *(_QWORD *)v37;
            *(_DWORD *)(a1 + 58120) = v25;
            break;
          }
        }
      }
    }
    v39 = "motion parameter / host";
    v40 = (_OWORD *)(a1 + 56032);
    v41 = (_OWORD *)((char *)&Src[28] + 4);
    do
    {
      *v41 = *v40;
      v41[1] = v40[1];
      v41[2] = v40[2];
      v41[3] = v40[3];
      v41[4] = v40[4];
      v41[5] = v40[5];
      v41[6] = v40[6];
      v41 += 8;
      *(v41 - 1) = v40[7];
      v40 += 8;
      --v26;
    }
    while ( v26 != 0 );
    *(_QWORD *)v41 = *(_QWORD *)v40;
    LOBYTE(Src[157]) = **(float **)(a1 + 54792) > 0.5;
    if ( **(float **)(a1 + 54784) > 0.5 && SHIDWORD(Src[156]) >= 2 )
    {
      LODWORD(Src[8]) = 5;
      v39 = "pathMode";
    }
    v42 = *(_BYTE *)(a1 + 54364) != 0 && **(float **)(a1 + 54800) < 0.5;
    LOBYTE(Src[17]) = v42;
    HIDWORD(Src[17]) = **(_DWORD **)(a1 + 54808);
    LODWORD(Src[18]) = **(_DWORD **)(a1 + 54816);
    if ( *(_BYTE *)(a1 + 54364) != 0 )
    {
      v115 = **(float **)(a1 + 54736) + 6.755399441055744e15;
      LODWORD(Src[168]) = LODWORD(v115);
      v115 = **(float **)(a1 + 54744) + 6.755399441055744e15;
      HIDWORD(Src[168]) = LODWORD(v115);
      v115 = **(float **)(a1 + 54752) + 6.755399441055744e15;
      LODWORD(Src[169]) = LODWORD(v115);
      HIDWORD(Src[169]) = **(_DWORD **)(a1 + 54760);
      LODWORD(Src[170]) = **(_DWORD **)(a1 + 54768);
      BYTE4(Src[170]) = **(float **)(a1 + 54776) > 0.5;
    }
    v115 = **(float **)(a1 + 54872) + 6.755399441055744e15;
    if ( LODWORD(v115) == 1 )
    {
      LODWORD(Src[168]) = 4;
    }
    else
    {
      v115 = **(float **)(a1 + 54872) + 6.755399441055744e15;
      v43 = Src[168];
      if ( LODWORD(v115) == 2 )
        v43 = 5;
      LODWORD(Src[168]) = v43;
    }
    LODWORD(Src[161]) = **(_DWORD **)(a1 + 54880);
    HIDWORD(Src[171]) = Src[161];
    LODWORD(Src[172]) = **(_DWORD **)(a1 + 54888);
    HIBYTE(Src[4]) = **(float **)(a1 + 54896) > 0.5;
    v115 = **(float **)(a1 + 54904) + 6.755399441055744e15;
    if ( (unsigned int)(LODWORD(v115) - 1) <= 2 )
      LODWORD(Src[168]) = LODWORD(v115) + 5;
    HIDWORD(Src[1]) = 0;
    BYTE6(Src[4]) = 0;
    *(_QWORD *)&v123 = 0;
    *((_QWORD *)&v123 + 1) = 0x3F00000000000000LL;
    v124.m256i_i32[0] = 1051931443;
    v124.m256i_i8[4] = 1;
    *(__m128i *)&v124.m256i_u64[1] = _mm_load_si128((const __m128i *)&xmmword_180449D00);
    v124.m256i_i64[3] = 0x3D0F5C293E4CCCCDLL;
    LODWORD(v125) = 1082130432;
    BYTE4(v125) = 0;
    *(_OWORD *)&Src[168] = v123;
    *(__m256i *)&Src[170] = v124;
    *(double *)&Src[174] = v125;
    LOBYTE(Src[6]) = 1;
    BYTE3(Src[6]) = 1;
    BYTE2(Src[6]) = **(float **)(a1 + 54624) > 0.5;
    LODWORD(Src[161]) = 1065353216;
    LODWORD(Src[158]) = 0;
    HIDWORD(Src[159]) = 0;
    BYTE4(Src[18]) = **(float **)(a1 + 4600) > 0.5;
    v44 = *(_DWORD *)(a1 + 54340);
    v45 = *(_DWORD *)(a1 + 54344);
    LODWORD(Src[20]) = *(_DWORD *)(a1 + 54336);
    HIDWORD(Src[20]) = v44;
    LODWORD(Src[21]) = v45;
    v46 = **(_DWORD **)(a1 + 4640);
    v47 = **(_DWORD **)(a1 + 4648);
    HIDWORD(Src[21]) = **(_DWORD **)(a1 + 4632);
    Src[22] = __PAIR64__(v47, v46);
    Src[27] = *(_QWORD *)(a1 + 54308);
    LODWORD(Src[28]) = *(_DWORD *)(a1 + 54316);
    Src[26] = *(_QWORD *)(a1 + 54320);
    LODWORD(Src[19]) = (int)**(float **)(a1 + 4616);
    HIDWORD(Src[19]) = (int)**(float **)(a1 + 4624);
    LODWORD(Src[23]) = **(_DWORD **)(a1 + 4656);
    HIDWORD(Src[23]) = **(_DWORD **)(a1 + 4664);
    LODWORD(Src[24]) = **(_DWORD **)(a1 + 4672);
    HIDWORD(Src[24]) = **(_DWORD **)(a1 + 4680);
    LODWORD(Src[25]) = **(_DWORD **)(a1 + 4688);
    if ( **(float **)(a1 + 4608) > 0.5 )
    {
      LODWORD(Src[8]) = (int)**(float **)(a1 + 4608) + 5;
      v39 = "shape";
    }
    if ( **(float **)(a1 + 4592) >= 0.5 )
    {
      v48 = Src[8];
      if ( SLODWORD(Src[8]) > 0 )
      {
        v49 = *(float *)(a1 + 54288);
        v50 = *(float *)(a1 + 54292);
        v51 = *(float *)(a1 + 54296);
        v52 = (float *)sub_18034C1B0(a1, a2: &v119);
        v53 = (__m128)*(unsigned __int64 *)v52;
        v54 = v52[2];
        *((float *)&Src[6] + 1) = COERCE_FLOAT(*(_QWORD *)v52) + v49;
        *(_QWORD *)&v119 = v53.m128_u64[0];
        *(float *)&Src[7] = _mm_shuffle_ps(v53, v53, 85).m128_f32[0] + v50;
        *((float *)&Src[7] + 1) = v54 + v51;
        v48 = Src[8];
      }
      if ( v48 == 5 )
      {
        v55 = *((float *)&Src[6] + 1) - *(float *)(a1 + 54336);
        v56 = *(float *)&Src[7] - *(float *)(a1 + 54340);
        v57 = *((float *)&Src[7] + 1) - *(float *)(a1 + 54344);
        if ( *(_BYTE *)(a1 + 57080) != 0 )
        {
          v115 = *(double *)(a1 + 57064);
          v116 = *(_DWORD *)(a1 + 57072);
          v58 = &v115;
        }
        else
        {
          v58 = (double *)sub_18034C1B0(a1, a2: &v119);
        }
        v59 = (__m128)*(unsigned __int64 *)v58;
        v60 = *((float *)v58 + 2);
        *((float *)&Src[6] + 1) = v59.m128_f32[0] + v55;
        *(_QWORD *)&v119 = v59.m128_u64[0];
        *(float *)&Src[7] = _mm_shuffle_ps(v59, v59, 85).m128_f32[0] + v56;
        *((float *)&Src[7] + 1) = v60 + v57;
      }
    }
    else
    {
      LODWORD(Src[8]) = 0;
      v39 = "motionEnabled<0.5";
    }
    if ( **(float **)(a1 + 54784) > 0.5 && *(float *)(a1 + 57076) > 0.0 )
      LODWORD(Src[160]) = *(_DWORD *)(a1 + 57076);
    if ( *(_BYTE *)(a1 + 58208) != 0 )
    {
      v61 = sub_18034C1B0(a1, a2: &v119);
      *(_QWORD *)((char *)&Src[6] + 4) = *(_QWORD *)v61;
      HIDWORD(Src[7]) = *(_DWORD *)(v61 + 8);
      LODWORD(Src[160]) = *(_DWORD *)(a1 + 58228);
      LODWORD(Src[8]) = 0;
      v39 = "recording";
    }
    if ( LOBYTE(Src[6]) != 0 )
      *((float *)&Src[3] + 1) = *((float *)&Src[3] + 1) + **(float **)(a1 + 54632);
    if ( *(_BYTE *)(a1 + 54305) != 0 && LODWORD(Src[8]) == 0 )
    {
      v62 = sub_18034C1B0(a1, a2: &v119);
      *(_QWORD *)((char *)&Src[6] + 4) = *(_QWORD *)v62;
      HIDWORD(Src[7]) = *(_DWORD *)(v62 + 8);
      v39 = "manualSourceHeld (already static)";
    }
    if ( v121 != 0 || v120 != *(_DWORD *)(a1 + 52864) )
    {
      v63 = 0;
      v72 = Src;
      v73 = (_QWORD *)(a1 + 52872);
    }
    else
    {
      v63 = 1;
      if ( *(_BYTE *)(a1 + 3269) != 0 )
      {
        v64 = *(float *)(a1 + 3272);
        v65 = *(float *)(a1 + 3276);
        v66 = *(float *)(a1 + 3280);
        v67 = (float *)sub_18034C1B0(a1, a2: &v119);
        v68 = _mm_shuffle_ps((__m128)*(unsigned __int64 *)v67, (__m128)*(unsigned __int64 *)v67, 85).m128_f32[0];
        v115 = *(double *)v67;
        v69 = (float)((float)((float)(v68 - v65) * (float)(v68 - v65))
                    + (float)((float)(*(float *)&v115 - v64) * (float)(*(float *)&v115 - v64)))
            + (float)((float)(v67[2] - v66) * (float)(v67[2] - v66));
        v70 = v69 < 0.0 ? sqrtf(X: v69) : fsqrt(v69);
        if ( v70 > 0.000099999997 && v120 == *(_DWORD *)(a1 + 52864) )
          *(_BYTE *)(a1 + 3269) = 0;
      }
      v71 = LODWORD(Src[8]);
      if ( LODWORD(Src[8]) != *(_DWORD *)(a1 + 52852) || v39 != *(const char **)(a1 + 52856) )
      {
        *(_DWORD *)(a1 + 52852) = Src[8];
        *(_QWORD *)(a1 + 52856) = v39;
        sub_1801B09D0(a1, a2: "effective motion", a3: v71, a4: v39);
      }
      v72 = (_QWORD *)(a1 + 52872);
      v73 = Src;
    }
    memcpy(a1: v72, Src: v73, Size: 0x578u);
    v74 = *(_QWORD *)(a1 + 16);
    v75 = 0;
    if ( v74 != 0 )
    {
      __wind
      {
        __wind
        {
          (*(void (__fastcall **)(__int64, __int128 *))(*(_QWORD *)v74 + 8LL))(a1: v74, a2: &v123);
          if ( v128 != 0 )
          {
            v76 = v127;
            if ( (v127 & 0x80u) != 0LL )
            {
              BYTE8(v119) = 1;
              *((_QWORD *)&v77 + 1) = *((_QWORD *)&v119 + 1);
              *(double *)&v77 = X;
              v119 = v77;
              *(double *)&Src[164] = X;
              v78 = dclass(X) <= 0 && *(double *)&v77 > 0.0;
              LOBYTE(Src[162]) = v78;
            }
            if ( (v76 & 0x20) != 0 )
            {
              BYTE8(v119) = 1;
              *((_QWORD *)&v79 + 1) = *((_QWORD *)&v119 + 1);
              *(double *)&v79 = v125;
              v119 = v79;
              *(double *)&Src[163] = v125;
            }
            if ( (v76 & 1) != 0 )
            {
              v115 = *(double *)&v123;
              LOBYTE(v116) = 1;
              *(_QWORD *)&v119 = v123;
              DWORD2(v119) = v116;
              Src[165] = v123;
              v80 = (int)v123 > 0 && SDWORD1(v123) > 0;
              BYTE1(Src[162]) = v80;
            }
            if ( (v76 & 8) != 0 )
            {
              BYTE8(v119) = 1;
              *((_QWORD *)&v81 + 1) = *((_QWORD *)&v119 + 1);
              *(double *)&v81 = *(double *)&v124.m256i_i64[2];
              v119 = v81;
              Src[167] = v124.m256i_i64[2];
              BYTE1(Src[166]) = (((unsigned __int64)v124.m256i_i64[2] >> 52) & 0x7FF) != 2047;
              if ( (((unsigned __int64)v124.m256i_i64[2] >> 52) & 0x7FF) != 0x7FF )
              {
                _InterlockedExchange64((volatile __int64 *)(a1 + 54328), v124.m256i_i64[2]);
                v76 = v127;
              }
            }
            *(_BYTE *)(a1 + 4709) = (v76 & 0x800) != 0;
            *(_BYTE *)(a1 + 4710) = (v127 & 0x1000) != 0;
            BYTE2(Src[162]) = (v127 & 0x800) != 0;
            LOBYTE(Src[166]) = *(_BYTE *)(a1 + 65) == 0;
            if ( LOBYTE(Src[6]) != 0 )
              v82 = SLODWORD(Src[8]) > 0;
            else
              v82 = SHIDWORD(Src[1]) > 0 || LODWORD(Src[1]) == 5;
            v83 = BYTE2(Src[162]);
            if ( BYTE2(Src[162]) != 0
              && *(_BYTE *)(a1 + 54360) == 0
              && v82
              && BYTE4(Src[18]) == 0
              && (LOBYTE(Src[6]) == 0 || BYTE1(Src[9]) == 0) )
            {
              *(_BYTE *)(a1 + 52385) = 1;
            }
            *(_BYTE *)(a1 + 54360) = v83;
          }
        }
        __unwind
        {
          sub_1800525C0(a1: &v122);
        }
      }
      __unwind
      {
        sub_180401710(a1: v118);
      }
    }
    if ( BYTE1(Src[162]) != 0 )
      v84 = (double)SLODWORD(Src[165]) * 4.0 / (double)SHIDWORD(Src[165]);
    else
      v84 = 4.0;
    _InterlockedExchange64((volatile __int64 *)(a1 + 4768), *(__int64 *)&v84);
    if ( LOBYTE(Src[162]) != 0 && (BYTE1(Src[9]) == 0 || SHIDWORD(Src[8]) < 4 || BYTE1(Src[162]) != 0) )
      v75 = Src[164];
    _InterlockedExchange64((volatile __int64 *)(a1 + 4760), v75);
    v85 = *(_DWORD *)(a1 + 54348);
    if ( v63 == 0 || v85 == *(_DWORD *)(a1 + 54356) )
    {
LABEL_151:
      if ( **(float **)(a1 + 4696) > 0.5 )
      {
        LOBYTE(Src[166]) = 1;
        BYTE2(Src[162]) = 0;
      }
      v86 = *(_BYTE *)(a1 + 65);
      *(_BYTE *)(a1 + 4711) = v86;
      v87 = *(_BYTE *)(a1 + 4705);
      if ( v87 == 0 || v86 != 0 || *(_BYTE *)(a1 + 4710) != 0 )
      {
        BYTE2(Src[5]) = 0;
      }
      else
      {
        BYTE2(Src[5]) = 1;
        if ( *(_BYTE *)(a1 + 4706) != 0 )
        {
          LOBYTE(Src[5]) = 1;
LABEL_160:
          if ( BYTE2(Src[5]) == 0 || (v88 = *(_BYTE *)(a1 + 4704), BYTE1(Src[5]) = 1, v88 == 0) )
            BYTE1(Src[5]) = 0;
          v89 = v87 != 0 && v86 == 0 && *(_BYTE *)(a1 + 4709) == 0 && *(_BYTE *)(a1 + 4710) == 0 && v117 == 0;
          v90 = *(_BYTE *)(a1 + 4707);
          *(_BYTE *)(a1 + 4707) = 0;
          if ( v90 != 0 || !v89 )
          {
            v91 = 1;
            *(_DWORD *)(a1 + 4748) = 0;
            if ( *(_BYTE *)(a1 + 4756) != 0 )
            {
              _InterlockedExchange((volatile __int32 *)(a1 + 54308), *(_DWORD *)(a1 + 48908));
              _InterlockedExchange((volatile __int32 *)(a1 + 54312), *(_DWORD *)(a1 + 48904));
              v92 = 1;
              v95 = _InterlockedExchangeAdd((volatile signed __int32 *)(a1 + 54316), 1u);
              Src[27] = *(_QWORD *)(a1 + 54308);
              LODWORD(Src[28]) = v95 + 1;
              *(_WORD *)(a1 + 52384) = 257;
              if ( v63 != 0 )
                memcpy(a1: (void *)(a1 + 52872), Src, Size: 0x578u);
              *(_BYTE *)(a1 + 4756) = 0;
              goto LABEL_174;
            }
          }
          else
          {
            v91 = 0;
          }
          v92 = 1;
LABEL_174:
          v93 = *(_DWORD *)(a1 + 4736);
          if ( v93 != *(_DWORD *)(a1 + 4740) )
          {
            *(_DWORD *)(a1 + 4740) = v93;
            if ( v89 && v91 == 0 )
            {
              if ( *(_BYTE *)(a1 + 4712) != 0 )
                v94 = 2.0;
              else
                v94 = 0.22;
              if ( (int)(v94 * *(double *)(a1 + 58184)) > 1 )
                v92 = (int)(v94 * *(double *)(a1 + 58184));
              *(_DWORD *)(a1 + 4752) = v92;
              *(_DWORD *)(a1 + 4748) = v92;
            }
          }
          v96 = *(int *)(a1 + 4748) > 0 && *(_BYTE *)(a1 + 4712) != 0;
          v97 = *(_DWORD *)(a1 + 4748);
          v98 = v97;
          if ( v97 > 0 )
          {
            *(_BYTE *)(a1 + 4756) = 1;
            v99 = 0;
            if ( *(int *)(a2 + 4) > 0 )
            {
              v100 = 0;
              do
              {
                v98 = v97;
                if ( v97 <= 0 )
                  break;
                v101 = 1664525 * *(_DWORD *)(a1 + 4744) + 1013904223;
                *(_DWORD *)(a1 + 4744) = v101;
                v102 = sin(X: (double)(*(_DWORD *)(a1 + 4752) - v97) / (double)*(int *)(a1 + 4752) * 3.141592653589793);
                v103 = (float)((float)((float)(v101 >> 8) * 0.00000011920929) - 1.0)
                     * (float)((float)(v102 * 0.0125) * v102);
                if ( *(_BYTE *)(a1 + 4712) != 0 )
                {
                  v104 = -expm1(X: -1256.637061435917 / *(double *)(a1 + 58184));
                  v105 = -expm1(X: -25132.74122871834 / *(double *)(a1 + 58184));
                  *(float *)(a1 + 4728) = (float)((float)(v103 - *(float *)(a1 + 4728)) * v104) + *(float *)(a1 + 4728);
                  *(float *)(a1 + 4732) = (float)((float)(v103 - *(float *)(a1 + 4732)) * v105) + *(float *)(a1 + 4732);
                  v106 = *(float *)(a1 + 4716) / 20.0;
                  v107 = *(float *)(a1 + 4724);
                  v108 = *(float *)(a1 + 4732);
                  v109 = *(float *)(a1 + 4728);
                  v110 = powf(X: 10.0, Y: *(float *)(a1 + 4720) / 20.0);
                  v111 = (float)(v110 * (float)(v108 - v109)) + (float)(powf(X: 10.0, Y: v106) * v109);
                  v103 = v111 + (float)(powf(X: 10.0, Y: v107 / 20.0) * (float)(v103 - v108));
                }
                *(float *)(**(_QWORD **)(a2 + 16) + v100) = v103 + *(float *)(**(_QWORD **)(a2 + 16) + v100);
                *(_BYTE *)(a2 + 288) = 0;
                if ( *(int *)(a1 + 264) > 1 )
                {
                  *(float *)(*(_QWORD *)(*(_QWORD *)(a2 + 16) + 8LL) + v100) = v103
                                                                             + *(float *)(*(_QWORD *)(*(_QWORD *)(a2 + 16) + 8LL)
                                                                                        + v100);
                  *(_BYTE *)(a2 + 288) = 0;
                }
                v98 = --*(_DWORD *)(a1 + 4748);
                ++v99;
                v100 += 4;
                v97 = v98;
              }
              while ( v99 < *(_DWORD *)(a2 + 4) );
            }
          }
          if ( v96 )
          {
            *(_QWORD *)((char *)&Src[6] + 4) = 0;
            HIDWORD(Src[7]) = -1082130432;
            LODWORD(Src[8]) = 0;
            BYTE1(Src[6]) = 0;
            HIDWORD(Src[2]) = 1065353216;
            LODWORD(Src[0]) = 0;
            HIDWORD(Src[3]) = 0;
            BYTE4(Src[4]) = 0;
            LOWORD(Src[5]) = 0;
            HIBYTE(Src[4]) = 0;
          }
          *(_BYTE *)(a1 + 4708) = v98 > 0;
          v112 = *(_DWORD *)(a1 + 264) == 1;
          *(_BYTE *)(a2 + 288) = 0;
          sub_180403C10(
            a1: a1 + 4824,
            a2: **(_QWORD **)(a2 + 16),
            a3: *(float **)(*(_QWORD *)(a2 + 16) + 8LL),
            a4: *(_DWORD *)(a2 + 4),
            a5: v112,
            (float *)Src);
          v113 = (double)*(int *)(a2 + 4) / *(double *)(a1 + 58184) + *(double *)(a1 + 58176);
          *(double *)(a1 + 58176) = v113;
          *(double *)(a1 + 58192) = v113;
          goto LABEL_203;
        }
      }
      LOBYTE(Src[5]) = 0;
      goto LABEL_160;
    }
    if ( LOBYTE(Src[6]) != 0 )
    {
      if ( SLODWORD(Src[8]) <= 0 )
      {
LABEL_150:
        *(_DWORD *)(a1 + 54356) = v85;
        goto LABEL_151;
      }
    }
    else if ( SHIDWORD(Src[1]) <= 0 && LODWORD(Src[1]) != 5 )
    {
      goto LABEL_150;
    }
    *(_BYTE *)(a1 + 52385) = 1;
    goto LABEL_150;
  }
LABEL_203:
  sub_1800525C0(a1: &v122);
  return sub_180401710(a1: v118);
}
```
