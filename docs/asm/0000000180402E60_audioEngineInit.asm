; audioEngineInit
; addr 0x180402e60 - 0x180403c0e  (3502 bytes)
; IDA 9.4 导出

mov     [rsp+arg_8], rbx
mov     [rsp+arg_10], rsi
push    rdi
push    r12
push    r13
push    r14
push    r15
mov     eax, 10230h
call    __alloca_probe
sub     rsp, rax
movaps  [rsp+10258h+var_38], xmm6
movaps  [rsp+10258h+var_48], xmm7
movaps  [rsp+10258h+var_58], xmm8
movaps  [rsp+10258h+var_68], xmm9
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rsp+10258h+var_78], rax
mov     [rsp+10258h+var_10228], r9d
movzx   ebx, r8b
movaps  xmm6, xmm1
mov     rdi, rcx
mov     [rsp+10258h+var_10198], rcx
mov     r13d, [rsp+10258h+arg_20]
mov     [rsp+10258h+var_10220], r13d
xor     r12d, r12d
call    sub_180405640
mov     eax, 0FFFFFFFFh
xchg    eax, [rdi+0B938h]
mov     [rdi+0B9CAh], bl
mov     [rdi+0B9CBh], r12b
mov     rcx, rdi
call    sub_180405B00
lea     rbx, [rdi+0B918h]
mov     [rbx+10h], r12
mov     rax, rbx
cmp     qword ptr [rbx+18h], 0Fh
jbe     short loc_180402F18
mov     rax, [rbx]
mov     [rax], r12b
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      loc_180403B88
movsd   xmm0, cs:qword_180788A80
comisd  xmm0, xmm6
ja      loc_180403B88
comisd  xmm6, cs:qword_180788A88
ja      loc_180403B88
movsd   qword ptr [rdi+0B940h], xmm6
lea     rcx, [rdi+0AC68h]
movaps  xmm1, xmm6
call    sub_180402750
test    al, al
jnz     short loc_180402F73
lea     rdx, aSpaceBufferAll; "Space buffer allocation failed"
jmp     loc_180403B8F
lea     rsi, unk_1836B9E20
mov     [rsp+10258h+var_10158], rsi
mov     rcx, rsi; _Mtx_t
call    _Mtx_lock
test    eax, eax
jnz     loc_180403BDA
cmp     cs:dword_1836B9E6C, 7FFFFFFFh
jz      loc_180403BE5
mov     [rsp+10258h+phModule], r12
xor     edx, edx; Val
mov     r8d, 10000h; Size
lea     rcx, [rsp+10258h+Filename]; void *
call    memset
lea     r8, [rsp+10258h+phModule]; phModule
lea     rdx, _guard_check_icall_nop; lpModuleName
mov     ecx, 6; dwFlags
call    cs:GetModuleHandleExW; KERNEL32
test    eax, eax
jz      loc_180403B74
mov     r8d, 8000h; nSize
lea     rdx, [rsp+10258h+Filename]; lpFilename
mov     rcx, [rsp+10258h+phModule]; hModule
call    cs:GetModuleFileNameW; KERNEL32
test    eax, eax
jz      loc_180403B74
xorps   xmm0, xmm0
movups  xmmword ptr [rsp+10258h+var_100C8], xmm0
mov     qword ptr [rsp+10258h+var_100B8], r12
mov     qword ptr [rsp+10258h+var_100B8+8], r12
mov     r8d, 0Ah
lea     rdx, aPhononDll; "phonon.dll"
lea     rcx, [rsp+10258h+var_100C8]
call    sub_1804012D0
nop
lea     rcx, [rsp+10258h+Filename]; String
call    wcslen
xorps   xmm0, xmm0
movups  xmmword ptr [rsp+10258h+var_10108], xmm0
mov     qword ptr [rsp+10258h+var_100F8], r12
mov     qword ptr [rsp+10258h+var_100F8+8], r12
mov     r8, rax
lea     rdx, [rsp+10258h+Filename]
lea     rcx, [rsp+10258h+var_10108]
call    sub_1804012D0
nop
lea     r15, [rsp+10258h+var_10108]
cmp     qword ptr [rsp+10258h+var_100F8+8], 7
cmova   r15, [rsp+10258h+var_10108]
mov     rax, qword ptr [rsp+10258h+var_100F8]
lea     r14, [r15+rax*2]
mov     rdx, r14
mov     rcx, r15
call    sub_180401AC0
cmp     rax, r14
jz      short loc_18040310D
nop     dword ptr [rax+00000000h]
movzx   ecx, word ptr [rax]
cmp     cx, 5Ch ; '\'
jz      short loc_1804030BF
cmp     cx, 2Fh ; '/'
jnz     short loc_1804030C8
add     rax, 2
cmp     rax, r14
jnz     short loc_1804030B0
cmp     rax, r14
jz      short loc_18040310D
nop     dword ptr [rax]
lea     rdx, [r14-2]
movzx   ecx, word ptr [rdx]
cmp     cx, 5Ch ; '\'
jz      short loc_1804030ED
cmp     cx, 2Fh ; '/'
jz      short loc_1804030ED
mov     r14, rdx
cmp     rax, rdx
jnz     short loc_1804030D0
jmp     short loc_18040310D
cmp     rax, r14
jz      short loc_18040310D
lea     rdx, [r14-2]
movzx   ecx, word ptr [rdx]
cmp     cx, 5Ch ; '\'
jz      short loc_180403105
cmp     cx, 2Fh ; '/'
jnz     short loc_18040310D
mov     r14, rdx
cmp     rax, rdx
jnz     short loc_1804030F2
sub     r14, r15
sar     r14, 1
xorps   xmm0, xmm0
movups  xmmword ptr [rsp+10258h+Block], xmm0
mov     qword ptr [rsp+10258h+var_100D8], r12
mov     qword ptr [rsp+10258h+var_100D8+8], r12
mov     r8, r14
mov     rdx, r15
lea     rcx, [rsp+10258h+Block]
call    sub_1804012D0
nop
lea     r8, [rsp+10258h+var_100C8]
lea     rdx, [rsp+10258h+Block]
lea     rcx, [rsp+10258h+lpLibFileName]; void *
call    sub_1804017A0
nop
mov     rdx, qword ptr [rsp+10258h+var_100D8+8]
cmp     rdx, 7
jbe     short loc_1804031BA
lea     rdx, ds:2[rdx*2]
mov     rcx, [rsp+10258h+Block]; Block
mov     rax, rcx
cmp     rdx, 1000h
jb      short loc_1804031B5
add     rdx, 27h ; '''
mov     rcx, [rcx-8]
sub     rax, rcx
sub     rax, 8
cmp     rax, 1Fh
jbe     short loc_1804031B5
mov     [rsp+10258h+Reserved], r12; Reserved
xor     r9d, r9d; LineNo
xor     r8d, r8d; FileName
xor     edx, edx; FunctionName
xor     ecx, ecx; Expression
call    cs:_invoke_watson; api-ms-win-crt-runtime-l1-1-0
db 0CCh
call    j_j_free_0
movdqa  xmm0, cs:xmmword_180788AC0
movdqu  [rsp+10258h+var_100D8], xmm0
mov     word ptr [rsp+10258h+Block], r12w
mov     rdx, qword ptr [rsp+10258h+var_100F8+8]
cmp     rdx, 7
jbe     short loc_180403236
lea     rdx, ds:2[rdx*2]
mov     rcx, [rsp+10258h+var_10108]; Block
mov     rax, rcx
cmp     rdx, 1000h
jb      short loc_180403229
add     rdx, 27h ; '''
mov     rcx, [rcx-8]
sub     rax, rcx
sub     rax, 8
cmp     rax, 1Fh
jbe     short loc_180403229
mov     [rsp+10258h+Reserved], r12; Reserved
xor     r9d, r9d; LineNo
xor     r8d, r8d; FileName
xor     edx, edx; FunctionName
xor     ecx, ecx; Expression
call    cs:_invoke_watson; api-ms-win-crt-runtime-l1-1-0
db 0CCh
call    j_j_free_0
movdqa  xmm0, cs:xmmword_180788AC0
movdqu  [rsp+10258h+var_100F8], xmm0
mov     word ptr [rsp+10258h+var_10108], r12w
mov     rdx, qword ptr [rsp+10258h+var_100B8+8]
cmp     rdx, 7
jbe     short loc_1804032AA
lea     rdx, ds:2[rdx*2]
mov     rcx, [rsp+10258h+var_100C8]; Block
mov     rax, rcx
cmp     rdx, 1000h
jb      short loc_18040329D
add     rdx, 27h ; '''
mov     rcx, [rcx-8]
sub     rax, rcx
sub     rax, 8
cmp     rax, 1Fh
jbe     short loc_18040329D
mov     [rsp+10258h+Reserved], r12; Reserved
xor     r9d, r9d; LineNo
xor     r8d, r8d; FileName
xor     edx, edx; FunctionName
xor     ecx, ecx; Expression
call    cs:_invoke_watson; api-ms-win-crt-runtime-l1-1-0
db 0CCh
call    j_j_free_0
movdqa  xmm0, cs:xmmword_180788AC0
movdqu  [rsp+10258h+var_100B8], xmm0
mov     word ptr [rsp+10258h+var_100C8], r12w
lea     rcx, [rsp+10258h+lpLibFileName]
cmp     [rsp+10258h+var_10110], 7
cmova   rcx, [rsp+10258h+lpLibFileName]; lpLibFileName
xor     edx, edx; hFile
mov     r8d, 900h; dwFlags
call    cs:LoadLibraryExW; KERNEL32
mov     [rdi+0AB80h], rax
test    rax, rax
jnz     short loc_18040331B
lea     rdx, aPhononDllOrDep; "phonon.dll or dependency missing"
mov     rcx, rbx; void *
call    sub_18001BE40
nop
lea     rcx, [rsp+10258h+lpLibFileName]
call    sub_18001DD00
nop
mov     rcx, rsi; _Mtx_t
call    _Mtx_unlock
jmp     loc_180403B97
lea     rdx, aIplcontextcrea; "iplContextCreate"
mov     rcx, rax; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17B0h], rax
test    rax, rax
jnz     short loc_180403350
lea     rdx, aMissingSdkApiI; "Missing SDK API: iplContextCreate"
mov     rcx, rbx; void *
call    sub_18001BE40
mov     rcx, rdi
call    sub_180405640
jmp     short loc_180403300
lea     rdx, aIplcontextrele; "iplContextRelease"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17B8h], rax
test    rax, rax
jnz     short loc_180403379
lea     rdx, aMissingSdkApiI_0; "Missing SDK API: iplContextRelease"
jmp     short loc_18040333E
lea     rdx, aIplhrtfcreate; "iplHRTFCreate"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17C0h], rax
test    rax, rax
jnz     short loc_1804033A2
lea     rdx, aMissingSdkApiI_1; "Missing SDK API: iplHRTFCreate"
jmp     short loc_18040333E
lea     rdx, aIplhrtfrelease; "iplHRTFRelease"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17C8h], rax
test    rax, rax
jnz     short loc_1804033CE
lea     rdx, aMissingSdkApiI_2; "Missing SDK API: iplHRTFRelease"
jmp     loc_18040333E
lea     rdx, aIplbinauraleff; "iplBinauralEffectCreate"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17D0h], rax
test    rax, rax
jnz     short loc_1804033FA
lea     rdx, aMissingSdkApiI_3; "Missing SDK API: iplBinauralEffectCreat"...
jmp     loc_18040333E
lea     rdx, aIplbinauraleff_0; "iplBinauralEffectRelease"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17D8h], rax
test    rax, rax
jnz     short loc_180403426
lea     rdx, aMissingSdkApiI_4; "Missing SDK API: iplBinauralEffectRelea"...
jmp     loc_18040333E
lea     rdx, aIplbinauraleff_1; "iplBinauralEffectReset"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17E0h], rax
test    rax, rax
jnz     short loc_180403452
lea     rdx, aMissingSdkApiI_5; "Missing SDK API: iplBinauralEffectReset"
jmp     loc_18040333E
lea     rdx, aIplbinauraleff_2; "iplBinauralEffectApply"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17E8h], rax
test    rax, rax
jnz     short loc_18040347E
lea     rdx, aMissingSdkApiI_6; "Missing SDK API: iplBinauralEffectApply"
jmp     loc_18040333E
lea     rdx, aIpldirecteffec; "iplDirectEffectCreate"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17F0h], rax
test    rax, rax
jnz     short loc_1804034AA
lea     rdx, aMissingSdkApiI_7; "Missing SDK API: iplDirectEffectCreate"
jmp     loc_18040333E
lea     rdx, aIpldirecteffec_0; "iplDirectEffectRelease"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+17F8h], rax
test    rax, rax
jnz     short loc_1804034D6
lea     rdx, aMissingSdkApiI_8; "Missing SDK API: iplDirectEffectRelease"
jmp     loc_18040333E
lea     rdx, aIpldirecteffec_1; "iplDirectEffectReset"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+1800h], rax
test    rax, rax
jnz     short loc_180403502
lea     rdx, aMissingSdkApiI_9; "Missing SDK API: iplDirectEffectReset"
jmp     loc_18040333E
lea     rdx, aIpldirecteffec_2; "iplDirectEffectApply"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+1808h], rax
test    rax, rax
jnz     short loc_18040352E
lea     rdx, aMissingSdkApiI_10; "Missing SDK API: iplDirectEffectApply"
jmp     loc_18040333E
lea     rdx, aIplairabsorpti; "iplAirAbsorptionCalculate"
mov     rcx, [rdi+0AB80h]; hModule
call    cs:GetProcAddress; KERNEL32
mov     [rdi+1810h], rax
test    rax, rax
jnz     short loc_18040355A
lea     rdx, aMissingSdkApiI_11; "Missing SDK API: iplAirAbsorptionCalcul"...
jmp     loc_18040333E
mov     [rsp+10258h+var_1018C], r12
mov     [rsp+10258h+var_10184], r12d
mov     [rsp+10258h+var_10170], r12
mov     [rsp+10258h+var_10190], 40801h
lea     rax, qword_180406100
mov     [rsp+10258h+var_10180], rax
lea     rax, _aligned_free
mov     [rsp+10258h+var_10178], rax
movdqa  xmm0, cs:xmmword_180788AB0
movdqu  [rsp+10258h+var_10168], xmm0
lea     r12, [rsp+10258h+var_10168]
mov     r14d, 3
mov     eax, [rsp+10258h+var_10228]
xchg    ax, ax
cmp     r14d, eax
jg      short loc_180403602
mov     dword ptr [rsp+10258h+var_10170], r14d
lea     r15, [rdi+0AB88h]
mov     rax, [rdi+17B0h]
mov     rdx, r15
lea     rcx, [rsp+10258h+var_10190]
call    rax
test    eax, eax
jz      short loc_18040361D
cmp     qword ptr [r15], 0
jz      short loc_1804035FE
mov     rax, [rdi+17B8h]
mov     rcx, r15
call    rax
mov     eax, [rsp+10258h+var_10228]
add     r12, 4
lea     rcx, [rsp+10258h+var_10158]
cmp     r12, rcx
jz      loc_180403B68
mov     r14d, [r12]
jmp     short loc_1804035C0
test    r14d, r14d
js      loc_180403B68
xchg    r14d, [rdi+0B938h]
movsd   xmm0, qword ptr [rdi+0B940h]; X
call    cs:lround; api-ms-win-crt-math-l1-1-0
mov     edx, eax
mov     [rsp+10258h+var_10218], eax
mov     [rsp+10258h+var_10214], 80h
xor     eax, eax
mov     [rsp+10258h+var_101D4], rax
mov     [rsp+10258h+var_101CC], eax
mov     [rsp+10258h+var_101B8], 1
mov     r12d, 1
mov     [rsp+10258h+var_101D8], r12d
mov     rcx, cs:off_1836B9E70
mov     [rsp+10258h+var_101C8], rcx
mov     [rsp+10258h+var_101C0], 36F9CAh
mov     [rsp+10258h+var_101F4], 2
mov     [rsp+10258h+var_101F8], eax
lea     rcx, [rsp+10258h+var_101F8]
lea     rax, [rsp+10258h+var_10220]
test    r13d, r13d
cmovns  rcx, rax
lea     rax, [rsp+10258h+var_101F4]
cmp     r13d, 2
cmovle  rax, rcx
mov     eax, [rax]
mov     [rsp+10258h+var_10228], eax
mov     [rsp+10258h+var_10220], eax
cmp     eax, r12d
jnz     short loc_1804036DB
mov     rax, cs:off_1836B9EA8
mov     [rsp+10258h+var_101C0], 22E5871h
jmp     short loc_1804036F2
cmp     eax, 2
jnz     short loc_1804036FA
mov     rax, cs:off_1836B9EB0
mov     [rsp+10258h+var_101C0], 8590A8h
mov     [rsp+10258h+var_101C8], rax
mov     [rdi+0B9CBh], r12b
movd    xmm0, edx
cvtdq2ps xmm0, xmm0
movss   xmm1, cs:dword_180788AA0
divss   xmm1, xmm0
movss   [rsp+10258h+var_101BC], xmm1
mov     rax, [rdi+17C0h]
lea     r9, [rdi+0AC18h]
lea     r8, [rsp+10258h+var_101D8]
lea     rdx, [rsp+10258h+var_10218]
mov     rcx, [r15]
call    rax
test    eax, eax
jz      short loc_18040374D
lea     rdx, aHrtfCreationFa; "HRTF creation failed"
jmp     loc_18040333E
mov     rax, [rdi+0AC18h]
mov     [rsp+10258h+var_101E0], rax
lea     r9, [rdi+0AC20h]
mov     rax, [rdi+17D0h]
lea     r8, [rsp+10258h+var_101E0]
lea     rdx, [rsp+10258h+var_10218]
mov     rcx, [r15]
call    rax
test    eax, eax
jz      short loc_180403786
lea     rdx, aBinauralCreati; "Binaural creation failed"
jmp     loc_18040333E
lea     r14, [rdi+18C8h]
mov     r13, r14
lea     rax, [r14+8898h]
mov     qword ptr [rsp+10258h+var_10208], rax
cmp     r14, rax
jz      short loc_1804037CC
mov     rax, [rdi+17D0h]
mov     r9, r13
lea     r8, [rsp+10258h+var_101E0]
lea     rdx, [rsp+10258h+var_10218]
mov     rcx, [r15]
call    rax
test    eax, eax
jnz     short loc_180403833
add     r13, 8898h
cmp     r13, qword ptr [rsp+10258h+var_10208]
jnz     short loc_1804037A1
movsxd  r13, [rsp+10258h+var_10228]
mov     rax, [rdi+0AC18h]
mov     [rdi+r13*8+0ABC8h], rax
mov     rax, [rdi+0AC20h]
mov     [rdi+r13*8+0ABE0h], rax
mov     rax, [r14]
mov     [rdi+r13*8+0ABF8h], rax
mov     [rdi+0AC10h], r13d
mov     [rsp+10258h+var_101F0], r12d
lea     r9, [rdi+0AC28h]
mov     rax, [rdi+17F0h]
lea     r8, [rsp+10258h+var_101F0]
lea     rdx, [rsp+10258h+var_10218]
mov     rcx, [r15]
call    rax
test    eax, eax
jz      short loc_18040383F
lea     rdx, aDirectEffectCr; "Direct effect creation failed"
jmp     loc_18040333E
lea     rdx, aReflectionHrtf; "Reflection HRTF creation failed"
jmp     loc_18040333E
mov     [rsp+10258h+var_10210], 2
lea     r9, [rdi+0A5E8h]
mov     rax, [rdi+17F0h]
lea     r8, [rsp+10258h+var_10210]
lea     rdx, [rsp+10258h+var_10218]
mov     rcx, [r15]
call    rax
test    eax, eax
jz      short loc_180403874
lea     rdx, aStereoDirectEf; "Stereo direct effect failed"
jmp     loc_18040333E
xor     r15d, r15d
mov     [rsp+10258h+var_100A8], 3
xorps   xmm0, xmm0
movdqu  [rsp+10258h+var_1009C], xmm0
xorps   xmm1, xmm1
movdqu  [rsp+10258h+var_1008C], xmm1
movss   xmm9, cs:dword_18042DDB4
mov     [rsp+10258h+var_100A0], 3F800000h
mov     rax, 3F8000003F800000h
mov     qword ptr [rsp+10258h+var_1009C], rax
mov     dword ptr [rsp+10258h+var_1009C+8], eax
lea     r9, [rdi+0B8C0h]
mov     rax, [rdi+1808h]
lea     r8, [rdi+0B8E0h]
lea     rdx, [rsp+10258h+var_100A8]
mov     rcx, [rdi+0AC28h]
call    rax
movsd   xmm7, qword ptr [rdi+0B940h]
movaps  xmm0, xmm7
mulsd   xmm0, cs:qword_18042F4C8
cvtpd2ps xmm1, xmm0
movss   xmm0, cs:dword_180439BB8
divss   xmm0, xmm1; X
call    expf
movaps  xmm1, xmm9
subss   xmm1, xmm0
movss   dword ptr [rdi+0B9ACh], xmm1
movaps  xmm2, xmm7
mulsd   xmm2, cs:qword_180788A18
movsd   xmm6, cs:qword_180788AA8
movaps  xmm0, xmm6
divsd   xmm0, xmm2
cvtpd2ps xmm0, xmm0; X
call    expf
movaps  xmm1, xmm9
subss   xmm1, xmm0
movss   dword ptr [rdi+0B950h], xmm1
movaps  xmm2, xmm7
mulsd   xmm2, cs:qword_180788A28
divsd   xmm6, xmm2
cvtpd2ps xmm0, xmm6; X
call    expf
movaps  xmm1, xmm9
subss   xmm1, xmm0
movss   dword ptr [rdi+0B954h], xmm1
movaps  xmm2, xmm7
mulsd   xmm2, cs:qword_180788A20
cvtpd2ps xmm0, xmm2
movaps  xmm1, xmm9
divss   xmm1, xmm0
movss   dword ptr [rdi+0B958h], xmm1
mulsd   xmm7, cs:qword_180483830
movsd   xmm0, cs:qword_180439BC0
divsd   xmm0, xmm7; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
xorps   xmm0, cs:xmmword_18042F5A0
cvtsd2ss xmm0, xmm0
movss   dword ptr [rdi+0B95Ch], xmm0
movsd   xmm1, qword ptr [rdi+0B940h]
mulsd   xmm1, cs:qword_18042F4C8
cvtpd2ps xmm0, xmm1
divss   xmm9, xmm0
movss   dword ptr [rdi+0B960h], xmm9
mov     [rsp+10258h+var_10140], 3F800000h
mov     [rsp+10258h+var_10130], r15
mov     [rsp+10258h+var_10150], r15
mov     [rsp+10258h+var_10148], 0BF800000h
mov     [rsp+10258h+var_10144], r12d
mov     rax, [rdi+0AC18h]
mov     [rsp+10258h+var_10138], rax
lea     r9, [rdi+0B8F0h]
mov     rax, [rdi+17E8h]
lea     r8, [rdi+0B8E0h]
lea     rdx, [rsp+10258h+var_10150]
mov     rcx, [rdi+0AC20h]
call    rax
mov     rbx, qword ptr [rsp+10258h+var_10208]
cmp     r14, rbx
jz      short loc_180403A8E
nop     dword ptr [rax]
lea     r9, [r14+8888h]
lea     r8, [r14+8878h]
mov     rax, [rdi+17E8h]
lea     rdx, [rsp+10258h+var_10150]
mov     rcx, [r14]
call    rax
add     r14, 8898h
cmp     r14, rbx
jnz     short loc_180403A60
mov     rcx, rdi
call    sub_180405B00
nop
mov     [rdi+r13+0AB90h], r12b
mov     eax, r12d
xchg    al, [rdi+0B900h]
mov     eax, r15d
xchg    al, [rdi+0ABC0h]
xchg    r12b, [rdi+0ABC1h]
mov     qword ptr [rsp+10258h+var_10208], rdi
mov     dword ptr [rsp+10258h+var_10208+8], r13d
mov     ecx, 10h; Size
call    sub_18040AE70
test    rax, rax
jz      short loc_180403ADB
movups  xmm0, [rsp+10258h+var_10208]
movups  xmmword ptr [rax], xmm0
jmp     short loc_180403ADE
mov     rax, r15
mov     qword ptr [rsp+10258h+var_10208], rax
lea     rcx, [rsp+10258h+var_101A8+8]
mov     [rsp+10258h+ThrdAddr], rcx; ThrdAddr
mov     dword ptr [rsp+10258h+Reserved], r15d; InitFlag
mov     r9, rax; ArgList
lea     r8, sub_1804013C0; StartAddress
xor     edx, edx; StackSize
xor     ecx, ecx; Security
call    cs:_beginthreadex; api-ms-win-crt-runtime-l1-1-0
mov     qword ptr [rsp+10258h+var_101A8], rax
test    rax, rax
jz      loc_180403BFA
cmp     dword ptr [rdi+0ABB8h], 0
jz      short loc_180403B2A
call    cs:__imp_terminate; api-ms-win-crt-runtime-l1-1-0
align 2
xorps   xmm0, xmm0
movaps  xmm1, xmmword ptr [rsp+10258h+var_101A8]
movdqa  xmmword ptr [rsp+10258h+var_101A8], xmm0
movups  xmmword ptr [rdi+0ABB0h], xmm1
jmp     short loc_180403B4E
lea     rsi, unk_1836B9E20
lea     rcx, [rsp+10258h+lpLibFileName]
call    sub_18001DD00
nop
mov     rcx, rsi; _Mtx_t
call    _Mtx_unlock
mov     al, 1
jmp     short loc_180403B99
lea     rdx, aContextCreatio; "Context creation failed: AVX2 / AVX / S"...
jmp     loc_18040333E
lea     rdx, aCannotLocatePl; "Cannot locate plugin"
mov     rcx, rbx; void *
call    sub_18001BE40
jmp     loc_18040330E
lea     rdx, aUnsupportedSam; "Unsupported sample rate"
mov     rcx, rbx; void *
call    sub_18001BE40
xor     al, al
mov     rcx, [rsp+10258h+var_78]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+10258h+var_28]
mov     rbx, [r11+38h]
mov     rsi, [r11+40h]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm8, xmmword ptr [r11-30h]
movaps  xmm9, xmmword ptr [r11-40h]
mov     rsp, r11
pop     r15
pop     r14
pop     r13
pop     r12
pop     rdi
retn
mov     ecx, 5; int
call    ?_Throw_Cpp_error@std@@YAXH@Z; std::_Throw_Cpp_error(int)
int     3; Trap to Debugger
mov     cs:dword_1836B9E6C, 7FFFFFFEh
mov     ecx, 6; int
call    ?_Throw_Cpp_error@std@@YAXH@Z; std::_Throw_Cpp_error(int)
nop
mov     [rsp+10258h+var_101A8+8], r15d
mov     ecx, 6; int
call    ?_Throw_Cpp_error@std@@YAXH@Z; std::_Throw_Cpp_error(int)
db 0CCh
db 0CCh
