; spaceMacro_combFilter
; addr 0x180408b30 - 0x1804090f8  (1480 bytes)
; 由 IDA 9.4 导出

push    rbx
push    rdi
push    r14
sub     rsp, 170h
cmp     qword ptr [rcx], 0
mov     rdi, r8
movss   xmm1, [rsp+188h+arg_20]
mov     r14, rdx
mov     rbx, rcx
jz      loc_1804090EC
mov     [rsp+188h+var_28], rsi
movaps  [rsp+188h+var_A8], xmm12
xorps   xmm12, xmm12
comiss  xmm1, xmm12
movsxd  rsi, r9d
ja      loc_180408CBC
xor     r9d, r9d
cmp     rsi, 4
jl      loc_180408C6D
mov     r10, rdx
lea     r11, [rsi-4]
sub     r10, rdi
shr     r11, 2
add     r8, 4
inc     r11
lea     r9, ds:0[r11*4]
nop     dword ptr [rax+00h]
nop     dword ptr [rax+rax+00000000h]
mov     eax, [r10+r8-4]
lea     r8, [r8+10h]
movsxd  rdx, dword ptr [rbx+2Ch]
mov     rcx, [rbx]
mov     [rcx+rdx*4], eax
movsxd  rdx, dword ptr [rbx+2Ch]
mov     eax, [r8-14h]
mov     rcx, [rbx]
mov     [rcx+rdx*4+10000h], eax
mov     edx, [rbx+2Ch]
mov     rcx, [rbx]
inc     edx
and     edx, 3FFFh
mov     [rbx+2Ch], edx
mov     eax, [r10+r8-10h]
mov     [rcx+rdx*4], eax
movsxd  rdx, dword ptr [rbx+2Ch]
mov     eax, [r8-10h]
mov     rcx, [rbx]
mov     [rcx+rdx*4+10000h], eax
mov     edx, [rbx+2Ch]
mov     rcx, [rbx]
inc     edx
and     edx, 3FFFh
mov     [rbx+2Ch], edx
mov     eax, [r10+r8-0Ch]
mov     [rcx+rdx*4], eax
movsxd  rdx, dword ptr [rbx+2Ch]
mov     eax, [r8-0Ch]
mov     rcx, [rbx]
mov     [rcx+rdx*4+10000h], eax
mov     edx, [rbx+2Ch]
mov     rcx, [rbx]
inc     edx
and     edx, 3FFFh
mov     [rbx+2Ch], edx
mov     eax, [r10+r8-8]
mov     [rcx+rdx*4], eax
mov     eax, [r8-8]
movsxd  rdx, dword ptr [rbx+2Ch]
mov     rcx, [rbx]
mov     [rcx+rdx*4+10000h], eax
mov     eax, [rbx+2Ch]
inc     eax
and     eax, 3FFFh
mov     [rbx+2Ch], eax
sub     r11, 1
jnz     loc_180408BB0
cmp     r9, rsi
jge     loc_1804090DB
sub     r14, rdi
lea     r8, [rdi+r9*4]
sub     rsi, r9
mov     eax, [r14+r8]
lea     r8, [r8+4]
movsxd  rdx, dword ptr [rbx+2Ch]
mov     rcx, [rbx]
mov     [rcx+rdx*4], eax
mov     eax, [r8-4]
movsxd  rdx, dword ptr [rbx+2Ch]
mov     rcx, [rbx]
mov     [rcx+rdx*4+10000h], eax
mov     eax, [rbx+2Ch]
inc     eax
and     eax, 3FFFh
mov     [rbx+2Ch], eax
sub     rsi, 1
jnz     short loc_180408C80
jmp     loc_1804090DB
movaps  [rsp+188h+var_48], xmm6
lea     rcx, [rsp+188h+var_110]
movaps  [rsp+188h+var_58], xmm7
movaps  [rsp+188h+var_68], xmm8
movaps  [rsp+188h+var_78], xmm9
movaps  [rsp+188h+var_88], xmm10
movaps  [rsp+188h+var_98], xmm11
call    sub_1804025E0
movsd   xmm2, qword ptr [rbx+30h]
movsd   xmm9, cs:qword_18042F4B8
movaps  xmm1, xmm2
movsd   xmm8, cs:qword_18049AC58
movups  xmm11, xmmword ptr [rax+20h]
movups  xmm0, xmmword ptr [rax]
movsd   xmm7, cs:qword_18048C518
movups  xmm10, xmmword ptr [rax+10h]
movups  [rsp+188h+var_140], xmm0
shufps  xmm0, xmm0, 0FFh
cvtss2sd xmm0, xmm0
mulsd   xmm1, xmm9
movups  [rsp+188h+var_130], xmm10
movups  [rsp+188h+var_120], xmm11
mulsd   xmm1, xmm0
cvtpd2ps xmm0, xmm1
movaps  xmm1, xmm11
movss   [rsp+188h+var_160], xmm0
movaps  xmm0, xmm2
mulsd   xmm0, xmm8
shufps  xmm1, xmm11, 55h ; 'U'
cvtss2sd xmm1, xmm1
minsd   xmm0, xmm1
mulsd   xmm0, xmm7
divsd   xmm0, xmm2; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
movsd   xmm2, qword ptr [rbx+30h]
movsd   xmm6, qword ptr cs:xmmword_18042F5A0
movaps  xmm1, xmm2
xorps   xmm0, xmm6
mulsd   xmm1, xmm9
cvtsd2ss xmm0, xmm0
movss   [rsp+188h+var_150], xmm0
xorps   xmm0, xmm0
cvtss2sd xmm0, xmm10
mulsd   xmm1, xmm0
cvtpd2ps xmm0, xmm1
movaps  xmm1, xmm11
movss   [rsp+188h+var_15C], xmm0
movaps  xmm0, xmm2
mulsd   xmm0, xmm8
shufps  xmm1, xmm11, 0AAh
cvtss2sd xmm1, xmm1
minsd   xmm0, xmm1
mulsd   xmm0, xmm7
divsd   xmm0, xmm2; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
movsd   xmm2, qword ptr [rbx+30h]
xorps   xmm0, xmm6
cvtsd2ss xmm0, xmm0
movaps  xmm1, xmm2
shufps  xmm10, xmm10, 55h ; 'U'
movss   [rsp+188h+var_14C], xmm0
xorps   xmm0, xmm0
cvtss2sd xmm0, xmm10
mulsd   xmm1, xmm9
shufps  xmm11, xmm11, 0FFh
mulsd   xmm1, xmm0
cvtpd2ps xmm0, xmm1
xorps   xmm1, xmm1
movss   [rsp+188h+var_158], xmm0
movaps  xmm0, xmm2
mulsd   xmm0, xmm8
cvtss2sd xmm1, xmm11
minsd   xmm0, xmm1
mulsd   xmm0, xmm7
divsd   xmm0, xmm2; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
xorps   xmm0, xmm6
cvtsd2ss xmm0, xmm0
movss   [rsp+188h+var_148], xmm0
test    rsi, rsi
jle     loc_1804090A7
movss   xmm11, cs:dword_18042DDB4
lea     r11, [rsp+188h+var_160]
movdqa  xmm9, cs:xmmword_18042DF50
sub     r11, rbx
movss   xmm10, cs:dword_180788B20
sub     r14, rdi
mov     [rsp+188h+var_20], rbp
lea     rbp, [rsp+188h+var_150]
mov     [rsp+188h+var_30], r12
sub     rbp, rbx
mov     [rsp+188h+var_38], r15
lea     r15, [rsp+188h+var_130+8]
movaps  [rsp+188h+var_B8], xmm13
sub     r15, rbx
movaps  [rsp+188h+var_C8], xmm14
xor     r9d, r9d
movaps  [rsp+188h+var_D8], xmm15
movss   xmm15, cs:dword_180788B30
mov     [rsp+188h+var_164], 467FF800h
mov     [rsp+188h+var_168], 3F800000h
nop     dword ptr [rax+00h]
nop     word ptr [rax+rax+00000000h]
movss   xmm13, dword ptr [r14+rdi]
lea     r8, [rbx+20h]
movss   xmm14, dword ptr [rdi]
movaps  xmm7, xmm12
movaps  xmm6, xmm12
mov     rdx, r9
nop     word ptr [rax+rax+00h]
movss   xmm1, dword ptr [r11+r8-20h]
lea     rcx, [rsp+188h+var_168]
subss   xmm1, dword ptr [r8]
movss   xmm8, dword ptr [r8+rbp-20h]
lea     rax, [rsp+188h+var_164]
movss   xmm4, dword ptr [r15+r8-20h]
movaps  xmm2, xmm11
mulss   xmm1, dword ptr [rbx+38h]
addss   xmm1, dword ptr [r8]
movss   dword ptr [r8], xmm1
mov     r10d, [rbx+2Ch]
comiss  xmm11, xmm1
cmovbe  rcx, r8
comiss  xmm1, xmm15
cmovbe  rax, rcx
movss   xmm5, dword ptr [rax]
mov     rax, [rbx]
cvttss2si ecx, xmm5
sub     r10d, ecx
and     r10d, 3FFFh
movd    xmm0, ecx
cvtdq2ps xmm0, xmm0
lea     ecx, [r10-1]
and     ecx, 3FFFh
subss   xmm5, xmm0
movaps  xmm3, xmm5
subss   xmm2, xmm5
mulss   xmm3, dword ptr [rax+rcx*4]
movaps  xmm0, xmm2
mulss   xmm0, dword ptr [rax+r10*4]
addss   xmm3, xmm0
subss   xmm3, dword ptr [rbx+rdx+8]
mulss   xmm3, xmm8
addss   xmm3, dword ptr [rbx+rdx+8]
movaps  xmm0, xmm3
movss   dword ptr [rbx+rdx+8], xmm3
andps   xmm0, xmm9
comiss  xmm10, xmm0
jbe     short loc_180408FBB
mov     [rbx+rdx+8], r9d
movaps  xmm3, xmm12
mov     rax, [rbx]
movaps  xmm0, xmm4
mulss   xmm0, xmm3
mulss   xmm2, dword ptr [rax+r10*4+10000h]
mulss   xmm5, dword ptr [rax+rcx*4+10000h]
addss   xmm7, xmm0
addss   xmm2, xmm5
subss   xmm2, dword ptr [rbx+rdx+0Ch]
mulss   xmm2, xmm8
addss   xmm2, dword ptr [rbx+rdx+0Ch]
movaps  xmm0, xmm2
movss   dword ptr [rbx+rdx+0Ch], xmm2
andps   xmm0, xmm9
comiss  xmm10, xmm0
jbe     short loc_18040900D
mov     [rbx+rdx+0Ch], r9d
movaps  xmm2, xmm12
mulss   xmm4, xmm2
add     r8, 4
add     rdx, 8
addss   xmm6, xmm4
cmp     rdx, 18h
jl      loc_180408F00
movsxd  rcx, dword ptr [rbx+2Ch]
mov     rax, [rbx]
movss   dword ptr [rax+rcx*4], xmm13
movsxd  rcx, dword ptr [rbx+2Ch]
mov     rax, [rbx]
movss   dword ptr [rax+rcx*4+10000h], xmm14
mov     eax, [rbx+2Ch]
inc     eax
and     eax, 3FFFh
mov     [rbx+2Ch], eax
addss   xmm7, dword ptr [rdi+r14]
movss   dword ptr [rdi+r14], xmm7
addss   xmm6, dword ptr [rdi]
movss   dword ptr [rdi], xmm6
add     rdi, 4
sub     rsi, 1
jnz     loc_180408EE0
movaps  xmm15, [rsp+188h+var_D8]
movaps  xmm14, [rsp+188h+var_C8]
movaps  xmm13, [rsp+188h+var_B8]
mov     r15, [rsp+188h+var_38]
mov     r12, [rsp+188h+var_30]
mov     rbp, [rsp+188h+var_20]
movaps  xmm11, [rsp+188h+var_98]
movaps  xmm10, [rsp+188h+var_88]
movaps  xmm9, [rsp+188h+var_78]
movaps  xmm8, [rsp+188h+var_68]
movaps  xmm7, [rsp+188h+var_58]
movaps  xmm6, [rsp+188h+var_48]
mov     rsi, [rsp+188h+var_28]
movaps  xmm12, [rsp+188h+var_A8]
add     rsp, 170h
pop     r14
pop     rdi
pop     rbx
retn
