; customPath_eval
; addr 0x180406690 - 0x1804069f6  (870 bytes)
; IDA 9.4 导出

movsd   [rsp+arg_10], xmm2
mov     r11, rsp
push    rbx
push    rdi
sub     rsp, 0A8h
mov     rbx, rcx
mov     rdi, rdx
movsxd  rcx, dword ptr [rdx+400h]
lea     eax, [rcx-2]
cmp     eax, 3Eh ; '>'
ja      loc_1804069E1
movsd   xmm1, cs:dbl_18042DDC0
lea     rax, [r11+18h]
xorps   xmm0, xmm0
mov     [r11+20h], rbp
comisd  xmm0, xmm2
lea     r8, [rsp+0B8h+var_90]
mov     [r11-18h], rsi
movsd   [rsp+0B8h+var_88], xmm1
movsd   [rsp+0B8h+var_90], xmm0
cmovbe  r8, rax
movaps  xmmword ptr [r11-28h], xmm6
comisd  xmm2, xmm1
lea     rax, [rsp+0B8h+var_88]
cmovbe  rax, r8
cmp     [rsp+0B8h+arg_20], 0
movsd   xmm6, qword ptr [rax]
jz      short loc_180406712
subsd   xmm1, xmm6
movaps  xmm6, xmm1
movsd   xmm0, qword ptr [rdx]
mov     rbp, rcx
add     rbp, rbp
movaps  [rsp+0B8h+var_38], xmm7
movsd   [rsp+0B8h+var_80], xmm0
mov     rsi, rcx
movaps  [rsp+0B8h+var_48], xmm8
movaps  [rsp+0B8h+var_58], xmm9
movsd   xmm0, qword ptr [rdx+rbp*8-10h]
movsd   [rsp+0B8h+var_68], xmm0
test    r9b, r9b
jz      loc_180406884
movss   xmm7, dword ptr [rsp+0B8h+var_80]
xorps   xmm0, xmm0
movss   xmm8, dword ptr [rsp+0B8h+var_80+4]
movaps  xmm2, xmm7
subss   xmm2, dword ptr [rsp+0B8h+var_68]
movss   xmm9, dword ptr [rdx+8]
movaps  xmm3, xmm8
subss   xmm3, dword ptr [rsp+0B8h+var_68+4]
movaps  xmm1, xmm9
subss   xmm1, dword ptr [rdx+rbp*8-8]
mulss   xmm2, xmm2
mulss   xmm3, xmm3
mulss   xmm1, xmm1
addss   xmm3, xmm2
addss   xmm3, xmm1
ucomiss xmm0, xmm3
ja      short loc_1804067A3
xorps   xmm0, xmm0
sqrtss  xmm0, xmm3
jmp     short loc_1804067AB
movaps  xmm0, xmm3; X
call    sqrtf
comiss  xmm0, cs:dword_18042DD98
jbe     loc_180406884
movsd   xmm0, cs:qword_180483838
comisd  xmm6, xmm0
jbe     loc_180406880
movss   xmm2, cs:flt_180439BA0
subsd   xmm6, xmm0
mov     eax, [rdi+rbp*8-8]
divsd   xmm6, cs:qword_180449C88
cvtpd2ps xmm1, xmm6
movaps  xmm0, xmm1
addss   xmm0, xmm1
mulss   xmm1, xmm1
subss   xmm2, xmm0
movsd   xmm0, qword ptr [rdi+rbp*8-10h]
movsd   [rsp+0B8h+var_68], xmm0
subss   xmm7, xmm0
mulss   xmm2, xmm1
mulss   xmm7, xmm2
addss   xmm7, xmm0
movd    xmm0, eax
subss   xmm9, xmm0
movss   dword ptr [rbx], xmm7
subss   xmm8, dword ptr [rsp+0B8h+var_68+4]
mulss   xmm9, xmm2
mulss   xmm8, xmm2
addss   xmm9, xmm0
addss   xmm8, dword ptr [rsp+0B8h+var_68+4]
movss   dword ptr [rbx+4], xmm8
movss   dword ptr [rbx+8], xmm9
movaps  xmm8, [rsp+0B8h+var_48]
mov     rax, rbx
movaps  xmm7, [rsp+0B8h+var_38]
movaps  xmm9, [rsp+0B8h+var_58]
mov     rsi, [rsp+0B8h+var_18]
mov     rbp, [rsp+0B8h+arg_18]
movaps  xmm6, [rsp+0B8h+var_28]
add     rsp, 0A8h
pop     rdi
pop     rbx
retn
divsd   xmm6, xmm0
mov     edx, 1
cmp     rsi, rdx
jle     short loc_1804068BB
mov     ecx, edx
lea     rax, [rdi+1Ch]
nop     dword ptr [rax+00h]
nop     dword ptr [rax+rax+00000000h]
movss   xmm0, dword ptr [rax]
cvtps2pd xmm0, xmm0
comisd  xmm0, xmm6
jnb     short loc_1804068D1
inc     edx
inc     rcx
add     rax, 10h
cmp     rcx, rsi
jl      short loc_1804068A0
movsd   xmm0, qword ptr [rdi+rbp*8-10h]
mov     eax, [rdi+rbp*8-8]
movsd   qword ptr [rbx], xmm0
mov     [rbx+8], eax
jmp     loc_180406847
xorps   xmm0, xmm0
movsxd  rcx, edx
mov     rax, rcx
mov     [rsp+0B8h+var_98], 3F800000h
add     rax, rax
mov     [rsp+0B8h+arg_0], 0
add     rcx, rcx
xorps   xmm3, xmm3
movups  xmm5, xmmword ptr [rdi+rax*8-10h]
lea     rax, [rsp+0B8h+arg_8]
movups  xmm4, xmmword ptr [rdi+rcx*8]
lea     rcx, [rsp+0B8h+arg_0]
movaps  xmm2, xmm5
shufps  xmm2, xmm5, 0FFh
movaps  xmm1, xmm4
shufps  xmm1, xmm4, 0FFh
subss   xmm1, xmm2
cvtss2sd xmm0, xmm2
maxss   xmm1, cs:dword_18046CD54
subsd   xmm6, xmm0
xorps   xmm0, xmm0
cvtss2sd xmm0, xmm1
xorps   xmm1, xmm1
divsd   xmm6, xmm0
cvtsd2ss xmm1, xmm6
comiss  xmm3, xmm1
movss   [rsp+0B8h+arg_8], xmm1
cmovbe  rcx, rax
lea     rax, [rsp+0B8h+var_98]
comiss  xmm1, cs:dword_18042DDB4
cmovbe  rax, rcx
cmp     byte ptr [rdi+404h], 0
movss   xmm2, dword ptr [rax]
jz      short loc_180406991
movss   xmm1, cs:flt_180439BA0
movaps  xmm0, xmm2
addss   xmm0, xmm2
subss   xmm1, xmm0
movaps  xmm0, xmm2
mulss   xmm0, xmm2
movaps  xmm2, xmm1
mulss   xmm2, xmm0
movaps  xmm0, xmm4
movaps  xmm1, xmm4
shufps  xmm1, xmm4, 55h ; 'U'
subss   xmm0, xmm5
shufps  xmm4, xmm4, 0AAh
mulss   xmm0, xmm2
addss   xmm0, xmm5
movss   dword ptr [rbx], xmm0
movaps  xmm0, xmm5
shufps  xmm0, xmm5, 55h ; 'U'
shufps  xmm5, xmm5, 0AAh
subss   xmm1, xmm0
subss   xmm4, xmm5
mulss   xmm1, xmm2
mulss   xmm4, xmm2
addss   xmm1, xmm0
addss   xmm4, xmm5
movss   dword ptr [rbx+4], xmm1
movss   dword ptr [rbx+8], xmm4
jmp     loc_180406847
xor     eax, eax
mov     [rbx], rax
mov     [rbx+8], eax
mov     rax, rbx
add     rsp, 0A8h
pop     rdi
pop     rbx
retn
