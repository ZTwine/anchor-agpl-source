; dragProject
; addr 0x1803e3670 - 0x1803e3d85  (1813 bytes)
; 由 IDA 9.4 导出

mov     [rsp-8+arg_8], rbx
push    rbp
push    rsi
push    rdi
lea     rbp, [rsp-40h]
sub     rsp, 140h
mov     eax, [rcx+4]
mov     rsi, r8
mov     qword ptr [rsp+150h+X], r9
mov     rdi, rdx
mov     rbx, rcx
cmp     eax, 1
jnz     loc_1803E371F
mov     r8d, [rcx+1Ch]
cmp     [rcx+20h], r8d
movss   xmm0, [rsp+150h+X]
cmovl   r8d, [rcx+20h]
xor     eax, eax
movd    xmm1, r8d
cvtdq2ps xmm1, xmm1
mulss   xmm1, cs:dword_18042DDB0
mulss   xmm1, dword ptr [rcx+30h]
divss   xmm1, dword ptr [rcx+8]
mov     [rdx+4], eax
maxss   xmm1, cs:dword_1804422E4
divss   xmm0, xmm1
movss   dword ptr [rdx], xmm0
mov     ecx, [rcx+1Ch]
cmp     [rbx+20h], ecx
movss   xmm0, [rsp+150h+X+4]
cmovl   ecx, [rbx+20h]
movd    xmm1, ecx
cvtdq2ps xmm1, xmm1
mulss   xmm1, cs:dword_18042DDB0
mulss   xmm1, dword ptr [rbx+30h]
divss   xmm1, dword ptr [rbx+8]
maxss   xmm1, cs:dword_1804422E4
divss   xmm0, xmm1
movss   dword ptr [rdx+8], xmm0
jmp     loc_1803E3D6F
cmp     eax, 2
jnz     loc_1803E37AC
movss   xmm1, [rsp+150h+X+4]
xor     eax, eax
xorps   xmm1, cs:xmmword_180439CB0
mov     [rdx], eax
mov     ecx, [rcx+1Ch]
cmp     [rbx+20h], ecx
cmovl   ecx, [rbx+20h]
movd    xmm0, ecx
cvtdq2ps xmm0, xmm0
mulss   xmm0, cs:dword_18042DDB0
mulss   xmm0, dword ptr [rbx+30h]
divss   xmm0, dword ptr [rbx+8]
maxss   xmm0, cs:dword_1804422E4
divss   xmm1, xmm0
movss   xmm0, [rsp+150h+X]
movss   dword ptr [rdx+4], xmm1
mov     ecx, [rbx+1Ch]
cmp     [rbx+20h], ecx
cmovl   ecx, [rbx+20h]
movd    xmm1, ecx
cvtdq2ps xmm1, xmm1
mulss   xmm1, cs:dword_18042DDB0
mulss   xmm1, dword ptr [rbx+30h]
divss   xmm1, dword ptr [rbx+8]
maxss   xmm1, cs:dword_1804422E4
divss   xmm0, xmm1
movss   dword ptr [rdx+8], xmm0
jmp     loc_1803E3D6F
cmp     byte ptr [rcx], 0
jz      loc_1803E385F
movss   xmm0, cs:flt_180496C78; X
call    tanf
movd    xmm1, dword ptr [rbx+20h]
addss   xmm0, xmm0
cvtdq2ps xmm1, xmm1
xor     eax, eax
divss   xmm1, xmm0
mulss   xmm1, dword ptr [rbx+30h]
divss   xmm1, dword ptr [rbx+2Ch]
maxss   xmm1, cs:dword_18042DD98
cmp     [rbp+50h+arg_20], al
jz      short loc_1803E3813
movss   xmm0, [rsp+150h+X+4]
xorps   xmm0, cs:xmmword_180439CB0
mov     [rdi], eax
mulss   xmm1, dword ptr [rbx+14h]
mov     [rdi+8], eax
divss   xmm0, xmm1
movss   dword ptr [rdi+4], xmm0
jmp     loc_1803E3D6F
movss   xmm3, [rsp+150h+X]
movss   xmm2, [rsp+150h+X+4]
divss   xmm3, xmm1
mulss   xmm1, dword ptr [rbx+18h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rbx+0Ch]
divss   xmm2, xmm1
movaps  xmm1, xmm2
mulss   xmm1, dword ptr [rbx+10h]
mov     [rdi+4], eax
addss   xmm1, xmm0
movss   dword ptr [rdi], xmm1
mulss   xmm2, dword ptr [rbx+0Ch]
mulss   xmm3, dword ptr [rbx+10h]
subss   xmm2, xmm3
movss   dword ptr [rdi+8], xmm2
jmp     loc_1803E3D6F
movaps  [rsp+150h+var_30], xmm7
movss   xmm7, [rsp+150h+X+4]
movaps  [rsp+150h+var_40], xmm8
movaps  xmm1, xmm7; Y
movss   xmm8, [rsp+150h+X]
movaps  xmm0, xmm8; X
call    _hypotf
movss   xmm1, cs:dword_18046CD54
comiss  xmm1, xmm0
jbe     short loc_1803E38A3
xor     eax, eax
mov     [rdi], rax
mov     [rdi+8], eax
jmp     loc_1803E3D5E
movsd   xmm0, qword ptr [rsi]
movsd   xmm1, qword ptr [rbx+40h]
movaps  xmm3, xmm0
movaps  [rsp+150h+var_20], xmm6
movsd   [rsp+150h+var_120], xmm0
movaps  [rsp+150h+var_50], xmm9
movss   xmm9, dword ptr [rbx+18h]
movaps  [rsp+150h+var_60], xmm10
movaps  xmm6, xmm9
xorps   xmm6, cs:xmmword_180439CB0
movaps  [rsp+150h+var_70], xmm11
movss   xmm11, dword ptr [rbx+0Ch]
movaps  [rsp+150h+var_80], xmm12
movss   xmm12, dword ptr [rbx+2Ch]
movaps  [rsp+150h+var_90], xmm13
movss   xmm13, dword ptr [rbx+10h]
movsd   [rsp+150h+var_120], xmm1
movaps  [rsp+150h+var_A0], xmm14
movss   xmm14, dword ptr [rbx+14h]
movaps  [rsp+150h+var_B0], xmm15
movaps  xmm15, xmm0
subss   xmm15, xmm1
shufps  xmm3, xmm3, 55h ; 'U'
movaps  xmm0, xmm1
movss   xmm1, dword ptr [rsi+8]
subss   xmm1, dword ptr [rbx+48h]
shufps  xmm0, xmm0, 55h ; 'U'
subss   xmm3, xmm0
movaps  xmm0, xmm15
mulss   xmm15, xmm11
mulss   xmm0, xmm13
movaps  xmm2, xmm1
mulss   xmm2, xmm11
movaps  xmm10, xmm3
mulss   xmm6, xmm3
addss   xmm2, xmm0
mulss   xmm1, xmm13
mulss   xmm10, xmm14
subss   xmm15, xmm1
movaps  xmm0, xmm2
mulss   xmm2, xmm14
mulss   xmm0, xmm9
subss   xmm6, xmm2
movss   [rsp+150h+var_100], xmm15
subss   xmm10, xmm0
movss   xmm0, cs:flt_180496C78; X
addss   xmm6, xmm12
maxss   xmm6, cs:dword_180439B60
call    tanf
cmp     [rbp+50h+arg_20], 0
addss   xmm0, xmm0
xorps   xmm1, xmm1
lea     rax, [rsp+150h+X]
cvtsi2ss xmm1, dword ptr [rbx+20h]
mov     [rsp+150h+var_E0], rax
lea     rax, [rbp+50h+arg_0]
mov     [rsp+150h+var_D8], rax
movss   [rsp+150h+var_110], xmm1
divss   xmm1, xmm0
mulss   xmm1, dword ptr [rbx+30h]
movaps  xmm4, xmm1
movss   [rsp+150h+var_F0], xmm1
divss   xmm4, xmm6
maxss   xmm4, cs:dword_1804422E4
movss   [rbp+50h+arg_0], xmm4
jz      loc_1803E3B7B
movsd   xmm0, qword ptr [rsi]
lea     r8, [rsp+150h+var_120]
mov     eax, [rsi+8]
lea     rdx, [rsp+150h+var_100]
mov     rcx, rbx
movsd   [rsp+150h+var_120], xmm0
mov     [rsp+150h+var_118], eax
call    sub_1803DEE70
xorps   xmm0, xmm0
movaps  xmm2, xmm9
cvtsi2ss xmm0, dword ptr [rbx+1Ch]
movaps  xmm4, xmm9
xorps   xmm1, xmm1
mulss   xmm0, cs:dword_18042DDB0
addss   xmm7, dword ptr [rax+4]
addss   xmm8, dword ptr [rax]
subss   xmm8, xmm0
movss   xmm0, [rsp+150h+var_110]
mulss   xmm0, cs:dword_18042DDB0
subss   xmm8, dword ptr [rbx+38h]
subss   xmm7, xmm0
divss   xmm8, [rsp+150h+var_F0]
subss   xmm7, dword ptr [rbx+3Ch]
mulss   xmm4, xmm8
xorps   xmm7, cs:xmmword_180439CB0
movaps  xmm0, xmm4
divss   xmm7, [rsp+150h+var_F0]
mulss   xmm0, xmm4
mulss   xmm2, xmm7
addss   xmm2, xmm14
movaps  xmm3, xmm2
mulss   xmm3, xmm2
addss   xmm3, xmm0
comiss  xmm3, cs:dword_180449C68
jbe     short loc_1803E3ADA
movaps  xmm1, xmm6
movaps  xmm0, xmm6
mulss   xmm1, xmm7
mulss   xmm0, xmm8
subss   xmm1, xmm10
subss   xmm0, xmm15
mulss   xmm1, xmm2
mulss   xmm0, xmm4
addss   xmm1, xmm0
divss   xmm1, xmm3
comiss  xmm9, cs:dword_1804422D8
jbe     short loc_1803E3AF8
subss   xmm6, cs:dword_180439B60
divss   xmm6, xmm9
minss   xmm6, xmm1
movaps  xmm1, xmm6
movss   xmm6, cs:dword_180496DEC
movaps  xmm0, xmm1; X
movss   [rsp+150h+var_E8], xmm1
mov     [rsp+150h+var_110], 42C80000h
mov     [rsp+150h+var_108], 0C2C80000h
call    _fdclass
movss   xmm3, cs:dword_1804423A0
lea     rcx, [rsp+150h+var_108]
test    ax, ax
mov     [rsp+150h+var_100], 0
lea     rdx, [rsp+150h+var_E8]
mov     [rsp+150h+var_F8], 0
cmovg   rdx, rcx
lea     rax, [rsp+150h+var_110]
lea     rcx, [rsp+150h+var_108]
lea     r8, [rsp+150h+var_100]
movss   xmm0, dword ptr [rdx]
comiss  xmm6, xmm0
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_1804423E4
cmovbe  rax, rcx
movss   xmm0, dword ptr [rax]
movss   [rsp+150h+var_FC], xmm0
jmp     loc_1803E3D0A
movss   xmm15, dword ptr [rsi+4]
movaps  xmm0, xmm9
movdqa  xmm5, cs:xmmword_18042DF50
movaps  xmm1, xmm15
subss   xmm1, dword ptr [rbx+44h]
mulss   xmm0, xmm12
mulss   xmm12, cs:dword_18042DD98
subss   xmm1, xmm0
andps   xmm1, xmm5
comiss  xmm1, xmm12
jbe     loc_1803E3C38
movsd   xmm0, qword ptr [rsi]
lea     r8, [rsp+150h+var_120]
mov     eax, [rsi+8]
lea     rdx, [rsp+150h+var_100]
mov     rcx, rbx
movsd   [rsp+150h+var_120], xmm0
mov     [rsp+150h+var_118], eax
call    sub_1803DEE70
movsd   xmm6, qword ptr [rsi]
lea     rdx, [rbp+50h+var_C0]
movaps  xmm3, xmm15
mov     rcx, rbx
addss   xmm8, dword ptr [rax]
addss   xmm7, dword ptr [rax+4]
unpcklps xmm8, xmm7
movq    r8, xmm8
call    sub_1803E5100
movsd   xmm0, qword ptr [rax]
movss   xmm1, dword ptr [rax+4]
subss   xmm0, xmm6
movss   dword ptr [rsp+150h+var_120], xmm0
movaps  xmm0, xmm6
shufps  xmm0, xmm0, 55h ; 'U'
subss   xmm1, xmm0
movss   dword ptr [rsp+150h+var_120+4], xmm1
movss   xmm1, dword ptr [rax+8]
subss   xmm1, dword ptr [rsi+8]
movss   [rsp+150h+var_118], xmm1
jmp     loc_1803E3CE7
mulss   xmm10, xmm14
movaps  xmm1, xmm9
movaps  xmm3, xmm4
xorps   xmm0, xmm0
mulss   xmm3, [rsp+150h+var_100]
divss   xmm10, xmm6
mulss   xmm3, xmm14
subss   xmm1, xmm10
divss   xmm3, xmm6
mulss   xmm1, xmm4
ucomiss xmm1, xmm0
jp      short loc_1803E3C75
jnz     short loc_1803E3C75
movss   xmm0, cs:dword_18042DDB4
jmp     short loc_1803E3C78
movaps  xmm0, xmm1
movaps  xmm2, xmm0
mov     dword ptr [rsp+150h+var_120+4], 0
andps   xmm1, xmm5
movaps  xmm0, xmm4
mulss   xmm0, cs:dword_180449C78
maxss   xmm0, xmm1
movaps  xmm1, xmm0
xorps   xmm1, xmm2
andps   xmm1, xmm5
xorps   xmm1, xmm2
divss   xmm7, xmm1
movaps  xmm1, xmm13
movaps  xmm0, xmm7
mulss   xmm1, xmm7
mulss   xmm0, xmm3
subss   xmm8, xmm0
movaps  xmm0, xmm11
mulss   xmm11, xmm7
divss   xmm8, xmm4
mulss   xmm0, xmm8
mulss   xmm13, xmm8
addss   xmm1, xmm0
subss   xmm11, xmm13
movss   dword ptr [rsp+150h+var_120], xmm1
movss   [rsp+150h+var_118], xmm11
maxss   xmm9, cs:dword_18048C4E8
movss   xmm3, cs:dword_180439B80
lea     r8, [rsp+150h+var_120]
divss   xmm3, xmm9
maxss   xmm3, cs:dword_1804423A0
mov     rdx, rdi
lea     rcx, [rsp+150h+var_E0]
call    sub_1803E2FA0
movaps  xmm14, [rsp+150h+var_A0]
movaps  xmm13, [rsp+150h+var_90]
movaps  xmm12, [rsp+150h+var_80]
movaps  xmm11, [rsp+150h+var_70]
movaps  xmm10, [rsp+150h+var_60]
movaps  xmm9, [rsp+150h+var_50]
movaps  xmm6, [rsp+150h+var_20]
movaps  xmm15, [rsp+150h+var_B0]
movaps  xmm7, [rsp+150h+var_30]
movaps  xmm8, [rsp+150h+var_40]
mov     rbx, [rsp+150h+arg_8]
mov     rax, rdi
add     rsp, 140h
pop     rdi
pop     rsi
pop     rbp
retn
