# `audioEngineInit`

- **地址**：`0x180402e60`
- **大小**：3502 字节
- **模块**：engine

**地址**：`0x180402e60`  
**范围**：`0x180402e60` – `0x180403c0e`（3502 字节）  
**伪代码行数**：640  
**模块**：`engine`  
**说明**：音频引擎初始化 + 平滑常量


---

## 伪代码（Hex-Rays）

```c
char __fastcall sub_180402E60(__int64 a1, double a2, char a3, __int32 a4, int a5)
{
  unsigned int v5; // r15d
  _BYTE *v9; // rax
  char *v10; // rdx
  size_t v11; // rax
  void **v12; // r15
  char *v13; // r14
  char *v14; // rax
  char *v15; // rdx
  __int16 v16; // cx
  char *v17; // rdx
  __int16 v18; // cx
  void *v19; // rcx
  __m128i si128; // xmm0
  void *v21; // rcx
  void *v22; // rcx
  const WCHAR *v23; // rcx
  HMODULE Library; // rax
  FARPROC iplContextCreate; // rax
  char *v26; // rdx
  FARPROC iplContextRelease; // rax
  FARPROC iplHRTFCreate; // rax
  FARPROC iplHRTFRelease; // rax
  FARPROC iplBinauralEffectCreate; // rax
  FARPROC iplBinauralEffectRelease; // rax
  FARPROC iplBinauralEffectReset; // rax
  FARPROC iplBinauralEffectApply; // rax
  FARPROC iplDirectEffectCreate; // rax
  FARPROC iplDirectEffectRelease; // rax
  FARPROC iplDirectEffectReset; // rax
  FARPROC iplDirectEffectApply; // rax
  FARPROC iplAirAbsorptionCalculate; // rax
  __m128i *v39; // r12
  __int32 v40; // r14d
  __int32 v41; // eax
  _QWORD *v42; // r15
  int v43; // edx
  int *v44; // rcx
  int *v45; // rax
  int v46; // eax
  void *v47; // rax
  _QWORD *v48; // r14
  __int64 v49; // r13
  double v50; // xmm7_8
  float v51; // xmm1_4
  float v52; // xmm0_4
  float v53; // xmm0_4
  float v54; // xmm0_4
  float v55; // xmm0_4
  float v56; // xmm0_4
  _QWORD *i; // rbx
  _OWORD *v58; // rax
  __int128 v59; // xmm1
  char result; // al
  int v61; // eax
  __int64 v62; // rdx
  _BYTE *v63; // rcx
  int v65; // [rsp+30h] [rbp-10228h]
  int v66; // [rsp+38h] [rbp-10220h] BYREF
  _DWORD v67[2]; // [rsp+40h] [rbp-10218h] BYREF
  int v68; // [rsp+48h] [rbp-10210h] BYREF
  __int128 v69; // [rsp+50h] [rbp-10208h] BYREF
  int v70; // [rsp+60h] [rbp-101F8h] BYREF
  int v71; // [rsp+64h] [rbp-101F4h] BYREF
  int v72; // [rsp+68h] [rbp-101F0h] BYREF
  HMODULE phModule; // [rsp+70h] [rbp-101E8h] BYREF
  __int64 v74; // [rsp+78h] [rbp-101E0h] BYREF
  int v75; // [rsp+80h] [rbp-101D8h] BYREF
  __int64 v76; // [rsp+84h] [rbp-101D4h]
  int v77; // [rsp+8Ch] [rbp-101CCh]
  void *v78; // [rsp+90h] [rbp-101C8h]
  int v79; // [rsp+98h] [rbp-101C0h]
  float v80; // [rsp+9Ch] [rbp-101BCh]
  __int64 v81; // [rsp+A0h] [rbp-101B8h]
  unsigned int ThrdAddr[4]; // [rsp+B0h] [rbp-101A8h] BYREF
  __int64 v83; // [rsp+C0h] [rbp-10198h]
  int v84; // [rsp+C8h] [rbp-10190h] BYREF
  __int64 v85; // [rsp+CCh] [rbp-1018Ch]
  int v86; // [rsp+D4h] [rbp-10184h]
  __int64 *v87; // [rsp+D8h] [rbp-10180h]
  void (__cdecl *v88)(void *); // [rsp+E0h] [rbp-10178h]
  __int64 v89; // [rsp+E8h] [rbp-10170h]
  __m128i v90; // [rsp+F0h] [rbp-10168h] BYREF
  void *v91; // [rsp+100h] [rbp-10158h] BYREF
  __int64 v92; // [rsp+108h] [rbp-10150h] BYREF
  int v93; // [rsp+110h] [rbp-10148h]
  int v94; // [rsp+114h] [rbp-10144h]
  __int64 v95; // [rsp+118h] [rbp-10140h]
  __int64 v96; // [rsp+120h] [rbp-10138h]
  __int64 v97; // [rsp+128h] [rbp-10130h]
  LPCWSTR lpLibFileName[4]; // [rsp+130h] [rbp-10128h] BYREF
  void *v99[2]; // [rsp+150h] [rbp-10108h] BYREF
  __m128i v100; // [rsp+160h] [rbp-100F8h]
  void *Block[2]; // [rsp+170h] [rbp-100E8h] BYREF
  __m128i v102; // [rsp+180h] [rbp-100D8h]
  void *v103[2]; // [rsp+190h] [rbp-100C8h] BYREF
  __m128i v104; // [rsp+1A0h] [rbp-100B8h]
  __int64 v105; // [rsp+1B0h] [rbp-100A8h] BYREF
  int v106; // [rsp+1B8h] [rbp-100A0h]
  __int64 v107; // [rsp+1BCh] [rbp-1009Ch]
  __int64 v108; // [rsp+1C4h] [rbp-10094h]
  __int128 v109; // [rsp+1CCh] [rbp-1008Ch]
  WCHAR Filename[32768]; // [rsp+1E0h] [rbp-10078h] BYREF

  v83 = a1;
  v66 = a5;
  ((void (*)(void))sub_180405640)();
  _InterlockedExchange((volatile __int32 *)(a1 + 47416), -1);
  *(_BYTE *)(a1 + 47562) = a3;
  *(_BYTE *)(a1 + 47563) = 0;
  sub_180405B00(a1);
  *(_QWORD *)(a1 + 47400) = 0;
  v9 = (_BYTE *)(a1 + 47384);
  if ( *(_QWORD *)(a1 + 47408) > 0xFu )
    v9 = *(_BYTE **)(a1 + 47384);
  *v9 = 0;
  if ( dclass(X: a2) > 0 || a2 < 16000.0 || a2 > 192000.0 )
  {
    v10 = "Unsupported sample rate";
    goto LABEL_121;
  }
  *(double *)(a1 + 47424) = a2;
  if ( (unsigned __int8)sub_180402750(a1: a1 + 44136) == 0 )
  {
    v10 = "Space buffer allocation failed";
LABEL_121:
    sub_18001BE40(a1: (void *)(a1 + 47384), Src: v10);
    return 0;
  }
  v91 = &unk_1836B9E20;
  if ( Mtx_lock(a1: (_Mtx_t)&unk_1836B9E20) != 0 )
  {
    std::_Throw_Cpp_error(a1: 5);
    __debugbreak();
  }
  if ( dword_1836B9E6C == 0x7FFFFFFF )
  {
    dword_1836B9E6C = 2147483646;
    std::_Throw_Cpp_error(a1: 6);
    __eh34_enter_wind_state(-1, 0);
    __eh34_enter_wind_state(0, 7);
    __eh34_enter_try_state(7, 8);
    __eh34_enter_wind_state(8, 9);
    goto LABEL_125;
  }
  phModule = nullptr;
  memset(a1: Filename, Val: 0, Size: sizeof(Filename));
  __eh34_enter_wind_state(-1, 0);
  if ( !GetModuleHandleExW(dwFlags: 6u, lpModuleName: (LPCWSTR)guard_check_icall_nop, &phModule)
    || GetModuleFileNameW(hModule: phModule, lpFilename: Filename, nSize: 0x8000u) == 0 )
  {
    sub_18001BE40(a1: (void *)(a1 + 47384), Src: "Cannot locate plugin");
    __eh34_enter_wind_state(0, 7);
    goto LABEL_50;
  }
  *(_OWORD *)v103 = 0;
  v104 = 0u;
  sub_1804012D0(a1: v103, a2: L"phonon.dll", a3: 10);
  v11 = wcslen(String: Filename);
  __wind
  {
    *(_OWORD *)v99 = 0;
    v100 = 0u;
    sub_1804012D0(a1: v99, a2: Filename, a3: v11);
    v12 = v99;
    if ( v100.m128i_i64[1] > 7uLL )
      v12 = (void **)v99[0];
    v13 = (char *)v12 + 2 * v100.m128i_i64[0];
    v14 = (char *)sub_180401AC0(a1: v12, a2: v13);
    if ( v14 != v13 )
    {
      do
      {
        if ( *(_WORD *)v14 != 92 && *(_WORD *)v14 != 47 )
          break;
        v14 += 2;
      }
      while ( v14 != v13 );
      if ( v14 != v13 )
      {
        while ( 1 )
        {
          v15 = v13 - 2;
          v16 = *((_WORD *)v13 - 1);
          if ( v16 == 92 || v16 == 47 )
            break;
          v13 -= 2;
          if ( v14 == v15 )
            goto LABEL_141;
        }
        if ( v14 != v13 )
        {
          do
          {
            v17 = v13 - 2;
            v18 = *((_WORD *)v13 - 1);
            if ( v18 != 92 && v18 != 47 )
              break;
            v13 -= 2;
          }
          while ( v14 != v17 );
        }
      }
    }
LABEL_141:
    __wind
    {
      *(_OWORD *)Block = 0;
      v102 = 0u;
      sub_1804012D0(a1: Block, a2: v12, a3: (v13 - (char *)v12) >> 1);
      __wind
      {
        sub_1804017A0(a1: lpLibFileName);
        if ( v102.m128i_i64[1] > 7uLL )
        {
          v19 = Block[0];
          if ( (unsigned __int64)(2 * v102.m128i_i64[1] + 2) >= 0x1000 )
          {
            v19 = *((void **)Block[0] - 1);
            if ( (unsigned __int64)((char *)Block[0] - (char *)v19 - 8) > 0x1F )
              invoke_watson(Expression: nullptr, FunctionName: nullptr, FileName: nullptr, LineNo: 0, Reserved: 0);
          }
          j_j_free_0(Block: v19);
        }
        si128 = _mm_load_si128((const __m128i *)&xmmword_180788AC0);
        v102 = si128;
        LOWORD(Block[0]) = 0;
        if ( v100.m128i_i64[1] > 7uLL )
        {
          v21 = v99[0];
          if ( (unsigned __int64)(2 * v100.m128i_i64[1] + 2) >= 0x1000 )
          {
            v21 = *((void **)v99[0] - 1);
            if ( (unsigned __int64)((char *)v99[0] - (char *)v21 - 8) > 0x1F )
              invoke_watson(Expression: nullptr, FunctionName: nullptr, FileName: nullptr, LineNo: 0, Reserved: 0);
          }
          j_j_free_0(Block: v21);
          si128 = _mm_load_si128((const __m128i *)&xmmword_180788AC0);
        }
        v100 = si128;
        LOWORD(v99[0]) = 0;
        if ( v104.m128i_i64[1] > 7uLL )
        {
          v22 = v103[0];
          if ( (unsigned __int64)(2 * v104.m128i_i64[1] + 2) >= 0x1000 )
          {
            v22 = *((void **)v103[0] - 1);
            if ( (unsigned __int64)((char *)v103[0] - (char *)v22 - 8) > 0x1F )
              invoke_watson(Expression: nullptr, FunctionName: nullptr, FileName: nullptr, LineNo: 0, Reserved: 0);
          }
          j_j_free_0(Block: v22);
          si128 = _mm_load_si128((const __m128i *)&xmmword_180788AC0);
        }
        v104 = si128;
        LOWORD(v103[0]) = 0;
        v23 = (const WCHAR *)lpLibFileName;
        if ( lpLibFileName[3] > (LPCWSTR)7 )
          v23 = lpLibFileName[0];
        Library = LoadLibraryExW(lpLibFileName: v23, hFile: nullptr, dwFlags: 0x900u);
      }
      __unwind
      {
        sub_180401790(a1: Block);
      }
    }
    __unwind
    {
      sub_180401790(a1: v99);
    }
  }
  __unwind
  {
    sub_180401790(a1: v103);
  }
  __eh34_enter_wind_state(0, 7);
  *(_QWORD *)(a1 + 43904) = Library;
  if ( Library == nullptr )
  {
    sub_18001BE40(a1: (void *)(a1 + 47384), Src: "phonon.dll or dependency missing");
    goto LABEL_49;
  }
  iplContextCreate = GetProcAddress(hModule: Library, lpProcName: "iplContextCreate");
  *(_QWORD *)(a1 + 6064) = iplContextCreate;
  if ( iplContextCreate == nullptr )
  {
    v26 = "Missing SDK API: iplContextCreate";
    goto LABEL_53;
  }
  iplContextRelease = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplContextRelease");
  *(_QWORD *)(a1 + 6072) = iplContextRelease;
  if ( iplContextRelease == nullptr )
  {
    v26 = "Missing SDK API: iplContextRelease";
    goto LABEL_53;
  }
  iplHRTFCreate = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplHRTFCreate");
  *(_QWORD *)(a1 + 6080) = iplHRTFCreate;
  if ( iplHRTFCreate == nullptr )
  {
    v26 = "Missing SDK API: iplHRTFCreate";
    goto LABEL_53;
  }
  iplHRTFRelease = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplHRTFRelease");
  *(_QWORD *)(a1 + 6088) = iplHRTFRelease;
  if ( iplHRTFRelease == nullptr )
  {
    v26 = "Missing SDK API: iplHRTFRelease";
    goto LABEL_53;
  }
  iplBinauralEffectCreate = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplBinauralEffectCreate");
  *(_QWORD *)(a1 + 6096) = iplBinauralEffectCreate;
  if ( iplBinauralEffectCreate == nullptr )
  {
    v26 = "Missing SDK API: iplBinauralEffectCreate";
    goto LABEL_53;
  }
  iplBinauralEffectRelease = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplBinauralEffectRelease");
  *(_QWORD *)(a1 + 6104) = iplBinauralEffectRelease;
  if ( iplBinauralEffectRelease == nullptr )
  {
    v26 = "Missing SDK API: iplBinauralEffectRelease";
    goto LABEL_53;
  }
  iplBinauralEffectReset = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplBinauralEffectReset");
  *(_QWORD *)(a1 + 6112) = iplBinauralEffectReset;
  if ( iplBinauralEffectReset == nullptr )
  {
    v26 = "Missing SDK API: iplBinauralEffectReset";
    goto LABEL_53;
  }
  iplBinauralEffectApply = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplBinauralEffectApply");
  *(_QWORD *)(a1 + 6120) = iplBinauralEffectApply;
  if ( iplBinauralEffectApply == nullptr )
  {
    v26 = "Missing SDK API: iplBinauralEffectApply";
    goto LABEL_53;
  }
  iplDirectEffectCreate = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplDirectEffectCreate");
  *(_QWORD *)(a1 + 6128) = iplDirectEffectCreate;
  if ( iplDirectEffectCreate == nullptr )
  {
    v26 = "Missing SDK API: iplDirectEffectCreate";
    goto LABEL_53;
  }
  iplDirectEffectRelease = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplDirectEffectRelease");
  *(_QWORD *)(a1 + 6136) = iplDirectEffectRelease;
  if ( iplDirectEffectRelease == nullptr )
  {
    v26 = "Missing SDK API: iplDirectEffectRelease";
    goto LABEL_53;
  }
  iplDirectEffectReset = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplDirectEffectReset");
  *(_QWORD *)(a1 + 6144) = iplDirectEffectReset;
  if ( iplDirectEffectReset == nullptr )
  {
    v26 = "Missing SDK API: iplDirectEffectReset";
    goto LABEL_53;
  }
  iplDirectEffectApply = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplDirectEffectApply");
  *(_QWORD *)(a1 + 6152) = iplDirectEffectApply;
  if ( iplDirectEffectApply == nullptr )
  {
    v26 = "Missing SDK API: iplDirectEffectApply";
    goto LABEL_53;
  }
  iplAirAbsorptionCalculate = GetProcAddress(hModule: *(HMODULE *)(a1 + 43904), lpProcName: "iplAirAbsorptionCalculate");
  *(_QWORD *)(a1 + 6160) = iplAirAbsorptionCalculate;
  if ( iplAirAbsorptionCalculate == nullptr )
  {
    v26 = "Missing SDK API: iplAirAbsorptionCalculate";
    goto LABEL_53;
  }
  v85 = 0;
  v86 = 0;
  v89 = 0;
  v84 = 264193;
  v87 = qword_180406100;
  v88 = aligned_free;
  v90 = _mm_load_si128((const __m128i *)&xmmword_180788AB0);
  v39 = &v90;
  v40 = 3;
  v41 = a4;
  while ( 1 )
  {
    if ( v40 <= v41 )
    {
      LODWORD(v89) = v40;
      v42 = (_QWORD *)(a1 + 43912);
      if ( (*(unsigned int (__fastcall **)(int *, __int64))(a1 + 6064))(a1: &v84, a2: a1 + 43912) == 0 )
        break;
      if ( *v42 != 0 )
        (*(void (__fastcall **)(__int64))(a1 + 6072))(a1: a1 + 43912);
      v41 = a4;
    }
    v39 = (__m128i *)((char *)v39 + 4);
    if ( v39 == (__m128i *)&v91 )
      goto LABEL_118;
    v40 = v39->m128i_i32[0];
  }
  if ( v40 < 0 )
  {
LABEL_118:
    v26 = "Context creation failed: AVX2 / AVX / SSE4.2 / SSE2";
    goto LABEL_53;
  }
  _InterlockedExchange((volatile __int32 *)(a1 + 47416), v40);
  v43 = lround(X: *(double *)(a1 + 47424));
  v67[0] = v43;
  v67[1] = 128;
  v76 = 0;
  v77 = 0;
  v81 = 1;
  v75 = 1;
  v78 = off_1836B9E70;
  v79 = 3602890;
  v71 = 2;
  v70 = 0;
  v44 = &v70;
  if ( a5 >= 0 )
    v44 = &v66;
  v45 = &v71;
  if ( a5 <= 2 )
    v45 = v44;
  v46 = *v45;
  v65 = v46;
  v66 = v46;
  if ( v46 == 1 )
  {
    v47 = off_1836B9EA8;
    v79 = 36591729;
    goto LABEL_95;
  }
  if ( v46 == 2 )
  {
    v47 = off_1836B9EB0;
    v79 = 8753320;
LABEL_95:
    v78 = v47;
  }
  *(_BYTE *)(a1 + 47563) = 1;
  v80 = 48000.0 / (float)v43;
  if ( (*(unsigned int (__fastcall **)(_QWORD, _DWORD *, int *, __int64))(a1 + 6080))(
         a1: *v42,
         a2: v67,
         a3: &v75,
         a4: a1 + 44056) != 0 )
  {
    v26 = "HRTF creation failed";
    goto LABEL_53;
  }
  v74 = *(_QWORD *)(a1 + 44056);
  if ( (*(unsigned int (__fastcall **)(_QWORD, _DWORD *, __int64 *, __int64))(a1 + 6096))(
         a1: *v42,
         a2: v67,
         a3: &v74,
         a4: a1 + 44064) != 0 )
  {
    v26 = "Binaural creation failed";
    goto LABEL_53;
  }
  v48 = (_QWORD *)(a1 + 6344);
  v49 = a1 + 6344;
  *(_QWORD *)&v69 = a1 + 41312;
  if ( a1 + 6344 == a1 + 41312 )
  {
LABEL_103:
    *(_QWORD *)(a1 + 8LL * v65 + 43976) = *(_QWORD *)(a1 + 44056);
    *(_QWORD *)(a1 + 8LL * v65 + 44000) = *(_QWORD *)(a1 + 44064);
    *(_QWORD *)(a1 + 8LL * v65 + 44024) = *v48;
    *(_DWORD *)(a1 + 44048) = v65;
    v72 = 1;
    if ( (*(unsigned int (__fastcall **)(_QWORD, _DWORD *, int *, __int64))(a1 + 6128))(
           a1: *v42,
           a2: v67,
           a3: &v72,
           a4: a1 + 44072) != 0 )
    {
      v26 = "Direct effect creation failed";
      goto LABEL_53;
    }
    v68 = 2;
    if ( (*(unsigned int (__fastcall **)(_QWORD, _DWORD *, int *, __int64))(a1 + 6128))(
           a1: *v42,
           a2: v67,
           a3: &v68,
           a4: a1 + 42472) != 0 )
    {
      v26 = "Stereo direct effect failed";
      goto LABEL_53;
    }
    v5 = 0;
    v105 = 3;
    v109 = 0;
    v106 = 1065353216;
    v107 = 0x3F8000003F800000LL;
    v108 = 1065353216;
    (*(void (__fastcall **)(_QWORD, __int64 *, __int64, __int64))(a1 + 6152))(
      a1: *(_QWORD *)(a1 + 44072),
      a2: &v105,
      a3: a1 + 47328,
      a4: a1 + 47296);
    v50 = *(double *)(a1 + 47424);
    v51 = v50 * 0.02;
    *(float *)(a1 + 47532) = 1.0 - expf(X: -1.0 / v51);
    v52 = -128.0 / (v50 * 0.025);
    *(float *)(a1 + 47440) = 1.0 - expf(X: v52);
    v53 = -128.0 / (v50 * 0.04);
    *(float *)(a1 + 47444) = 1.0 - expf(X: v53);
    v54 = v50 * 0.035;
    *(float *)(a1 + 47448) = 1.0 / v54;
    v55 = -expm1(X: -1.0 / (v50 * 0.75));
    *(float *)(a1 + 47452) = v55;
    v56 = *(double *)(a1 + 47424) * 0.02;
    *(float *)(a1 + 47456) = 1.0 / v56;
    v95 = 1065353216;
    v97 = 0;
    v92 = 0;
    v93 = -1082130432;
    v94 = 1;
    v96 = *(_QWORD *)(a1 + 44056);
    (*(void (__fastcall **)(_QWORD, __int64 *, __int64, __int64))(a1 + 6120))(
      a1: *(_QWORD *)(a1 + 44064),
      a2: &v92,
      a3: a1 + 47328,
      a4: a1 + 47344);
    for ( i = (_QWORD *)v69; v48 != i; v48 += 4371 )
      (*(void (__fastcall **)(_QWORD, __int64 *, _QWORD *, _QWORD *))(a1 + 6120))(
        a1: *v48,
        a2: &v92,
        a3: v48 + 4367,
        a4: v48 + 4369);
    sub_180405B00(a1);
    *(_BYTE *)(a1 + v65 + 43920) = 1;
    *(_BYTE *)(a1 + 47360) = 1;
    *(_BYTE *)(a1 + 43968) = 0;
    *(_BYTE *)(a1 + 43969) = 1;
    __eh34_enter_try_state(7, 8);
    *(_QWORD *)&v69 = a1;
    DWORD2(v69) = v65;
    v58 = (_OWORD *)sub_18040AE70(Size: 0x10u);
    if ( v58 != nullptr )
      *v58 = v69;
    else
      v58 = nullptr;
    *(_QWORD *)&v69 = v58;
    __eh34_enter_wind_state(8, 9);
    *(_QWORD *)ThrdAddr = beginthreadex(
                            Security: nullptr,
                            StackSize: 0,
                            StartAddress: sub_1804013C0,
                            ArgList: v58,
                            InitFlag: 0,
                            ThrdAddr: &ThrdAddr[2]);
    if ( *(_QWORD *)ThrdAddr != 0 )
    {
      if ( *(_DWORD *)(a1 + 43960) != 0 )
        terminate();
      v59 = *(_OWORD *)ThrdAddr;
      *(_OWORD *)ThrdAddr = 0;
      *(_OWORD *)(a1 + 43952) = v59;
      if ( __eh34_unwind(9) )
      {
        sub_180197E00(a1: &v69);
        __eh34_continue_unwinding(9, 8);
      }
      __eh34_exit_wind_state(9, 8);
      if ( __eh34_catch(8) )
      {
        if ( __eh34_catch_ellipsis(8) )
        {
          v61 = 0;
          v62 = v83;
          v63 = (_BYTE *)(v83 + 43970);
          while ( 1 )
          {
            if ( v61 != v66 )
              *v63 = 1;
            ++v61;
            ++v63;
            if ( v61 >= 3 )
            {
              *(_BYTE *)(v62 + 43969) = 0;
              goto LABEL_117;
            }
          }
        }
      }
      __eh34_exit_try_state(8, 7);
LABEL_117:
      sub_18001DD00(a1: lpLibFileName);
      Mtx_unlock(a1: (_Mtx_t)&unk_1836B9E20);
      result = 1;
      if ( __eh34_unwind(7) )
      {
unwind_state_7:
        sub_180401790(a1: lpLibFileName);
        __eh34_continue_unwinding(7, 0);
      }
      __eh34_exit_wind_state(7, 0);
      if ( __eh34_unwind(0) )
      {
unwind_state_0:
        sub_180032BF0(a1: &v91);
        __eh34_propagate_exception_into_caller(0, -1);
      }
      __eh34_exit_wind_state(0, -1);
      return result;
    }
LABEL_125:
    ThrdAddr[2] = v5;
    std::_Throw_Cpp_error(a1: 6);
    JUMPOUT(0x180403C0CLL);
  }
  while ( (*(unsigned int (__fastcall **)(_QWORD, _DWORD *, __int64 *, __int64))(a1 + 6096))(
            a1: *v42,
            a2: v67,
            a3: &v74,
            a4: v49) == 0 )
  {
    v49 += 34968;
    if ( v49 == (_QWORD)v69 )
      goto LABEL_103;
  }
  v26 = "Reflection HRTF creation failed";
LABEL_53:
  sub_18001BE40(a1: (void *)(a1 + 47384), Src: v26);
  sub_180405640(a1);
LABEL_49:
  sub_18001DD00(a1: lpLibFileName);
LABEL_50:
  Mtx_unlock(a1: (_Mtx_t)&unk_1836B9E20);
  if ( __eh34_unwind(7) )
    goto unwind_state_7;
  __eh34_exit_wind_state(7, 0);
  if ( __eh34_unwind(0) )
    goto unwind_state_0;
  __eh34_exit_wind_state(0, -1);
  return 0;
}
```
