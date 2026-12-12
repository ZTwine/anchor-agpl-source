; compose3D
; addr 0x180408590 - 0x180408a2a  (1178 bytes)
; 由 IDA 9.4 导出

push    rbp
push    rsi
push    rdi
push    r14
lea     rbp, [rsp-38h]
sub     rsp, 138h
mov     eax, [rdx]
mov     rsi, r9
mov     rdi, rdx
mov     r14, rcx
test    eax, eax
jnz     short loc_1804085DE
movsd   xmm0, qword ptr [r9]
lea     rdx, [rsp+150h+var_110]
mov     eax, [r9+8]
movsd   [rsp+150h+var_110], xmm0
mov     [rsp+150h+var_108], eax
call    sub_1801A8B30
mov     rax, r14
add     rsp, 138h
pop     r14
pop     rdi
pop     rsi
pop     rbp
retn
cmp     byte ptr [rdx+54h], 0
mov     [rsp+150h+arg_10], rbx
jz      loc_18040895A
cmp     eax, 2
jz      short loc_1804085FE
cmp     eax, 6
jl      loc_18040895A
cmp     byte ptr [rdx+48h], 0
mov     [rsp+150h+arg_18], r12
mov     [rsp+150h+var_20], r15
movaps  [rsp+150h+var_30], xmm6
movaps  [rsp+150h+var_40], xmm7
movaps  [rsp+150h+var_50], xmm8
xorps   xmm8, xmm8
movaps  [rsp+150h+var_60], xmm9
movaps  [rsp+150h+var_70], xmm10
movaps  [rsp+150h+var_80], xmm11
movaps  [rsp+150h+var_90], xmm12
movaps  [rsp+150h+var_A0], xmm13
movaps  [rsp+150h+var_B0], xmm14
movaps  [rsp+150h+var_C0], xmm15
jz      short loc_180408688
mov     [rsp+150h+var_120], 0
lea     r15, [rsp+150h+var_120]
mov     [rsp+150h+var_118], 0
jmp     short loc_18040869F
movsd   xmm0, qword ptr [rdx+6Ch]
lea     r15, [rsp+150h+var_110]
mov     eax, [rdx+74h]
movsd   [rsp+150h+var_110], xmm0
mov     [rsp+150h+var_108], eax
movsd   xmm0, qword ptr [rdx+0Ch]
lea     rcx, [rbp+50h+var_D0]
mov     r12d, [rdx+14h]
movsd   xmm7, qword ptr [rdx+60h]
mov     ebx, [rdx+68h]
movsd   [rsp+150h+var_100], xmm0
call    sub_180407E30
movsd   xmm1, qword ptr [r15]
movsd   xmm14, qword ptr [rsi]
movd    xmm10, ebx
movsd   xmm0, qword ptr [rax]
movaps  xmm2, xmm0
movsd   qword ptr [rsp+150h+var_E0], xmm0
movaps  xmm12, xmm0
movsd   qword ptr [rsp+150h+var_E0], xmm1
movaps  xmm0, xmm1
shufps  xmm12, xmm12, 55h ; 'U'
addss   xmm2, xmm1
shufps  xmm0, xmm0, 55h ; 'U'
movss   xmm1, dword ptr [rax+8]
addss   xmm12, xmm0
addss   xmm1, dword ptr [r15+8]
movaps  xmm0, xmm7; X
movsd   qword ptr [rsp+150h+var_E0], xmm7
movss   [rbp+50h+arg_0], xmm2
movss   [rbp+50h+arg_8], xmm1
movaps  xmm1, xmm10; Y
call    _hypotf
movss   xmm15, dword ptr [rsi+8]
movaps  xmm13, xmm0
movaps  xmm1, xmm15; Y
movss   [rsp+150h+var_12C], xmm13
movaps  xmm0, xmm14; X
movsd   qword ptr [rsp+150h+Y], xmm14
call    _hypotf
movss   xmm9, cs:dword_180449C6C
movaps  xmm11, xmm0
comiss  xmm13, xmm9
mov     r15, [rsp+150h+var_20]
movss   xmm6, dword ptr cs:xmmword_180439CB0
movss   [rsp+150h+X], xmm11
jbe     short loc_180408783
movaps  xmm1, xmm10
movaps  xmm0, xmm7; Y
xorps   xmm1, xmm6; X
call    atan2f
movaps  xmm8, xmm0
comiss  xmm11, xmm9
jbe     short loc_18040879F
movaps  xmm1, xmm15
movaps  xmm0, xmm14; Y
xorps   xmm1, xmm6; X
call    atan2f
movaps  xmm13, xmm0
jmp     short loc_1804087A3
movaps  xmm13, xmm8
movss   xmm0, [rbp+50h+arg_0]
xorps   xmm8, xmm6
movss   xmm9, [rbp+50h+arg_8]
subss   xmm0, xmm7
movss   xmm7, [rsp+150h+var_E0+4]
subss   xmm9, xmm10
subss   xmm12, xmm7
movss   [rbp+50h+arg_0], xmm0
movaps  xmm0, xmm8; X
call    cosf
movaps  xmm6, xmm0
movaps  xmm0, xmm8; X
call    sinf
movss   xmm1, [rbp+50h+arg_0]
movaps  xmm2, xmm9
movss   xmm10, [rsp+150h+Y+4]
movaps  xmm11, xmm1
mulss   xmm1, xmm0
mulss   xmm2, xmm0
movaps  xmm0, xmm10; Y
mulss   xmm9, xmm6
mulss   xmm11, xmm6
addss   xmm9, xmm1
movss   xmm1, [rsp+150h+X]; X
subss   xmm11, xmm2
movss   [rbp+50h+arg_8], xmm9
call    atan2f
movss   xmm1, [rsp+150h+var_12C]; X
movaps  xmm6, xmm0
movaps  xmm0, xmm7; Y
call    atan2f
subss   xmm6, xmm0
movaps  xmm0, xmm6; X
call    cosf
movaps  xmm8, xmm0
movaps  xmm0, xmm6; X
call    sinf
movaps  xmm7, xmm0
mulss   xmm9, xmm8
movaps  xmm1, xmm12
movaps  xmm0, xmm13; X
mulss   xmm1, xmm7
addss   xmm9, xmm1
call    cosf
movaps  xmm6, xmm0
movaps  xmm0, xmm13; X
call    sinf
movaps  xmm1, xmm9
mulss   xmm12, xmm8
lea     rdx, [rsp+150h+var_120]
mov     rcx, r14
mulss   xmm1, xmm0
movaps  xmm2, xmm11
mulss   xmm2, xmm6
mulss   xmm9, xmm6
subss   xmm2, xmm1
mulss   xmm11, xmm0
movss   xmm1, [rbp+50h+arg_8]
mulss   xmm1, xmm7
addss   xmm9, xmm11
movd    xmm0, r12d
addss   xmm2, xmm14
subss   xmm12, xmm1
addss   xmm9, xmm15
addss   xmm2, dword ptr [rsp+150h+var_100]
addss   xmm12, xmm10
addss   xmm9, xmm0
movss   dword ptr [rsp+150h+var_120], xmm2
addss   xmm12, dword ptr [rsp+150h+var_100+4]
movss   [rsp+150h+var_118], xmm9
movss   dword ptr [rsp+150h+var_120+4], xmm12
call    sub_1801A8B30
movaps  xmm15, [rsp+150h+var_C0]
movaps  xmm14, [rsp+150h+var_B0]
movaps  xmm13, [rsp+150h+var_A0]
movaps  xmm12, [rsp+150h+var_90]
movaps  xmm11, [rsp+150h+var_80]
movaps  xmm10, [rsp+150h+var_70]
movaps  xmm9, [rsp+150h+var_60]
movaps  xmm8, [rsp+150h+var_50]
movaps  xmm7, [rsp+150h+var_40]
movaps  xmm6, [rsp+150h+var_30]
mov     r12, [rsp+150h+arg_18]
jmp     loc_180408A12
movsd   xmm0, qword ptr [rdx+0Ch]
lea     rcx, [rbp+50h+var_D0]
mov     ebx, [rdx+14h]
movsd   qword ptr [rsp+150h+var_E0], xmm0
call    sub_180407E30
cmp     dword ptr [rdi], 2
movsd   xmm0, qword ptr [rax]
mov     ecx, [rax+8]
movsd   qword ptr [rsp+150h+Y], xmm0
jnz     short loc_1804089A1
cmp     byte ptr [rdi+48h], 0
jz      short loc_1804089A1
mov     [rsp+150h+var_120], 0
lea     rax, [rsp+150h+var_120]
mov     [rsp+150h+var_118], 0
jmp     short loc_1804089B7
mov     eax, [rsi+8]
movsd   xmm0, qword ptr [rsi]
mov     [rsp+150h+var_F8], eax
lea     rax, [rsp+150h+var_100]
movsd   [rsp+150h+var_100], xmm0
movsd   xmm2, qword ptr [rax]
lea     rdx, [rsp+150h+var_110]
movss   xmm0, [rsp+150h+Y]
movss   xmm1, [rsp+150h+Y+4]
addss   xmm0, xmm2
addss   xmm0, [rsp+150h+var_E0]
movss   dword ptr [rsp+150h+var_110], xmm0
movaps  xmm0, xmm2
movd    xmm2, ecx
mov     rcx, r14
addss   xmm2, dword ptr [rax+8]
shufps  xmm0, xmm0, 55h ; 'U'
addss   xmm1, xmm0
addss   xmm1, [rsp+150h+var_E0+4]
movss   dword ptr [rsp+150h+var_110+4], xmm1
movd    xmm1, ebx
addss   xmm2, xmm1
movss   [rsp+150h+var_108], xmm2
call    sub_1801A8B30
mov     rbx, [rsp+150h+arg_10]
mov     rax, r14
add     rsp, 138h
pop     r14
pop     rdi
pop     rsi
pop     rbp
retn
