; drawTextLabel
; addr 0x1803e1a00 - 0x1803e20be  (1726 bytes)
; IDA 9.4 导出

mov     rax, rsp
mov     [rax+18h], rbx
push    rbp
push    rsi
push    rdi
push    r14
push    r15
sub     rsp, 150h
movaps  xmmword ptr [rax-38h], xmm6
movaps  xmmword ptr [rax-48h], xmm7
movaps  xmmword ptr [rax-58h], xmm8
movaps  xmmword ptr [rax-68h], xmm9
movaps  xmmword ptr [rax-78h], xmm10
movaps  xmmword ptr [rax-88h], xmm11
movaps  xmmword ptr [rax-98h], xmm12
movaps  xmmword ptr [rax-0A8h], xmm13
movaps  xmmword ptr [rax-0B8h], xmm14
movaps  xmmword ptr [rax-0C8h], xmm15
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rsp+178h+var_D0], rax
movdqa  xmm1, cs:xmmword_18049B5C0
lea     rbp, [rsp+178h+var_F8]
mov     rdi, [rcx]
movzx   r14d, r9b
movdqa  xmm0, cs:xmmword_18049B5B0
mov     r15, rdx
movss   xmm2, dword ptr [r8+4]
mov     rsi, rcx
movss   xmm10, dword ptr [r8+8]
xorps   xmm5, xmm5
movss   xmm7, dword ptr [r8+0Ch]
movss   xmm15, dword ptr [r8]
movss   xmm12, cs:dword_1804423BC
movss   xmm9, cs:dword_18048F484
movups  [rsp+178h+var_E8], xmm1
mov     [rsp+178h+var_D8], 42E00000h
movups  [rsp+178h+var_F8], xmm0
movss   xmm14, dword ptr [rdi]
xorps   xmm1, xmm1
movaps  xmm13, xmm14
movss   [rsp+178h+var_128], xmm2
movss   dword ptr [rsp+178h+var_120+8], xmm10
movss   dword ptr [rsp+178h+var_120+0Ch], xmm7
test    r14b, r14b
jz      short loc_1803E1B3C
movaps  xmm0, xmm15
movaps  xmm6, xmm2
addss   xmm0, xmm1
movaps  xmm8, xmm13
addss   xmm6, xmm5
comiss  xmm13, xmm0
movss   dword ptr [rsp+178h+var_120], xmm0
movss   dword ptr [rsp+178h+var_120+4], xmm6
ja      short loc_1803E1B2B
addss   xmm8, dword ptr [rdi+8]
subss   xmm8, xmm10
minss   xmm8, xmm0
movss   dword ptr [rsp+178h+var_120], xmm8
movaps  xmm4, xmm8
movaps  xmm14, xmm13
jmp     short loc_1803E1B7A
movss   xmm6, dword ptr [rdi+4]
movaps  xmm8, xmm15
addss   xmm8, xmm5
movaps  xmm0, xmm2
addss   xmm0, xmm1
movss   dword ptr [rsp+178h+var_120], xmm8
movaps  xmm4, xmm8
comiss  xmm6, xmm0
movss   dword ptr [rsp+178h+var_120+4], xmm0
ja      short loc_1803E1B74
addss   xmm6, dword ptr [rdi+0Ch]
subss   xmm6, xmm7
minss   xmm6, xmm0
movss   dword ptr [rsp+178h+var_120+4], xmm6
comiss  xmm4, xmm14
movaps  xmm3, xmm6
jb      loc_1803E1FAF
movss   xmm2, dword ptr [rdi+4]
comiss  xmm3, xmm2
jb      loc_1803E1FA9
movaps  xmm1, xmm14
movaps  xmm0, xmm10
addss   xmm1, dword ptr [rdi+8]
addss   xmm0, xmm4
comiss  xmm1, xmm0
jb      loc_1803E1FA9
addss   xmm2, dword ptr [rdi+0Ch]
movaps  xmm0, xmm7
addss   xmm0, xmm3
comiss  xmm2, xmm0
jb      loc_1803E1FA9
mov     rax, [rsi+8]
movaps  xmm11, xmm8
addss   xmm11, xmm10
movups  xmm1, xmmword ptr [rax]
comiss  xmm11, xmm1
jbe     short loc_1803E1C27
movaps  xmm0, xmm6
movaps  xmm2, xmm1
addss   xmm0, xmm7
shufps  xmm2, xmm1, 55h ; 'U'
comiss  xmm0, xmm2
jbe     short loc_1803E1C27
movaps  xmm3, xmm1
movaps  xmm0, xmm1
shufps  xmm3, xmm1, 0AAh
addss   xmm0, xmm3
comiss  xmm0, xmm8
jbe     short loc_1803E1C27
shufps  xmm1, xmm1, 0FFh
addss   xmm2, xmm1
comiss  xmm2, xmm6
jbe     short loc_1803E1C27
comiss  xmm10, xmm5
jbe     short loc_1803E1C27
comiss  xmm7, xmm5
jbe     short loc_1803E1C27
comiss  xmm3, xmm5
jbe     short loc_1803E1C27
comiss  xmm1, xmm5
ja      loc_1803E1FA9
mov     rdx, [rsi+10h]
movss   xmm2, dword ptr [rdx+388h]
movss   xmm3, dword ptr [rdx+390h]
movss   xmm4, dword ptr [rdx+394h]
subss   xmm2, cs:flt_180439BA0
addss   xmm3, cs:dword_1804423AC
addss   xmm4, cs:dword_1804423AC
movss   xmm1, dword ptr [rdx+38Ch]
subss   xmm1, cs:flt_180439BA0
comiss  xmm11, xmm2
maxss   xmm3, xmm5
maxss   xmm4, xmm5
jbe     short loc_1803E1CB1
movaps  xmm0, xmm6
addss   xmm0, xmm7
comiss  xmm0, xmm1
jbe     short loc_1803E1CB1
addss   xmm2, xmm3
comiss  xmm2, xmm8
jbe     short loc_1803E1CB1
addss   xmm1, xmm4
comiss  xmm1, xmm6
jbe     short loc_1803E1CB1
comiss  xmm10, xmm5
jbe     short loc_1803E1CB1
comiss  xmm7, xmm5
jbe     short loc_1803E1CB1
comiss  xmm3, xmm5
jbe     short loc_1803E1CB1
comiss  xmm4, xmm5
ja      loc_1803E1FA9
mov     rax, [rsi+18h]
movups  xmm1, xmmword ptr [rax]
comiss  xmm11, xmm1
jbe     short loc_1803E1D0B
movaps  xmm0, xmm6
movaps  xmm2, xmm1
addss   xmm0, xmm7
shufps  xmm2, xmm1, 55h ; 'U'
comiss  xmm0, xmm2
jbe     short loc_1803E1D0B
movaps  xmm3, xmm1
movaps  xmm0, xmm1
shufps  xmm3, xmm1, 0AAh
addss   xmm0, xmm3
comiss  xmm0, xmm8
jbe     short loc_1803E1D0B
shufps  xmm1, xmm1, 0FFh
addss   xmm2, xmm1
comiss  xmm2, xmm6
jbe     short loc_1803E1D0B
comiss  xmm10, xmm5
jbe     short loc_1803E1D0B
comiss  xmm7, xmm5
jbe     short loc_1803E1D0B
comiss  xmm3, xmm5
jbe     short loc_1803E1D0B
comiss  xmm1, xmm5
ja      loc_1803E1FA9
mov     rcx, [rdx+3D0h]
xor     r8b, r8b
mov     rdx, [rdx+3D8h]
sub     rdx, rcx
sar     rdx, 4
test    rdx, rdx
jz      short loc_1803E1D95
nop     dword ptr [rax+rax+00000000h]
movups  xmm1, xmmword ptr [rcx]
comiss  xmm11, xmm1
jbe     short loc_1803E1D86
movaps  xmm0, xmm6
movaps  xmm2, xmm1
addss   xmm0, xmm7
shufps  xmm2, xmm1, 55h ; 'U'
comiss  xmm0, xmm2
jbe     short loc_1803E1D86
movaps  xmm3, xmm1
movaps  xmm0, xmm1
shufps  xmm3, xmm1, 0AAh
addss   xmm0, xmm3
comiss  xmm0, xmm8
jbe     short loc_1803E1D86
shufps  xmm1, xmm1, 0FFh
addss   xmm2, xmm1
comiss  xmm2, xmm6
jbe     short loc_1803E1D86
comiss  xmm10, xmm5
jbe     short loc_1803E1D86
comiss  xmm7, xmm5
jbe     short loc_1803E1D86
comiss  xmm3, xmm5
jbe     short loc_1803E1D86
comiss  xmm1, xmm5
jbe     short loc_1803E1D86
mov     al, 1
jmp     short loc_1803E1D88
xor     al, al
or      r8b, al
add     rcx, 10h
sub     rdx, 1
jnz     short loc_1803E1D30
mov     rax, [rsi+20h]
xor     ecx, ecx
movsxd  r11, dword ptr [rax]
cmp     r11, 4
jl      loc_1803E1F39
mov     rbx, [rsi+28h]
lea     r10, [r11-3]
xor     r9d, r9d
lea     rdx, [rbx+2]
cmp     byte ptr [rdx-2], 0
jz      short loc_1803E1E12
mov     rax, [rsi+30h]
movss   xmm2, dword ptr [rax+r9]
movss   xmm1, dword ptr [rax+rcx*8+4]
subss   xmm2, xmm12
subss   xmm1, xmm12
comiss  xmm11, xmm2
jbe     short loc_1803E1E0D
movaps  xmm0, xmm6
addss   xmm0, xmm7
comiss  xmm0, xmm1
jbe     short loc_1803E1E0D
addss   xmm2, xmm9
comiss  xmm2, xmm8
jbe     short loc_1803E1E0D
addss   xmm1, xmm9
comiss  xmm1, xmm6
jbe     short loc_1803E1E0D
comiss  xmm10, xmm5
jbe     short loc_1803E1E0D
comiss  xmm7, xmm5
jbe     short loc_1803E1E0D
mov     al, 1
jmp     short loc_1803E1E0F
xor     al, al
or      r8b, al
cmp     byte ptr [rdx-1], 0
jz      short loc_1803E1E6D
mov     rax, [rsi+30h]
movss   xmm2, dword ptr [rax+rcx*8+8]
movss   xmm1, dword ptr [rax+rcx*8+0Ch]
subss   xmm2, xmm12
subss   xmm1, xmm12
comiss  xmm11, xmm2
jbe     short loc_1803E1E68
movaps  xmm0, xmm6
addss   xmm0, xmm7
comiss  xmm0, xmm1
jbe     short loc_1803E1E68
addss   xmm2, xmm9
comiss  xmm2, xmm8
jbe     short loc_1803E1E68
addss   xmm1, xmm9
comiss  xmm1, xmm6
jbe     short loc_1803E1E68
comiss  xmm10, xmm5
jbe     short loc_1803E1E68
comiss  xmm7, xmm5
jbe     short loc_1803E1E68
mov     al, 1
jmp     short loc_1803E1E6A
xor     al, al
or      r8b, al
cmp     byte ptr [rdx], 0
jz      short loc_1803E1EC7
mov     rax, [rsi+30h]
movss   xmm2, dword ptr [rax+rcx*8+10h]
movss   xmm1, dword ptr [rax+rcx*8+14h]
subss   xmm2, xmm12
subss   xmm1, xmm12
comiss  xmm11, xmm2
jbe     short loc_1803E1EC2
movaps  xmm0, xmm6
addss   xmm0, xmm7
comiss  xmm0, xmm1
jbe     short loc_1803E1EC2
addss   xmm2, xmm9
comiss  xmm2, xmm8
jbe     short loc_1803E1EC2
addss   xmm1, xmm9
comiss  xmm1, xmm6
jbe     short loc_1803E1EC2
comiss  xmm10, xmm5
jbe     short loc_1803E1EC2
comiss  xmm7, xmm5
jbe     short loc_1803E1EC2
mov     al, 1
jmp     short loc_1803E1EC4
xor     al, al
or      r8b, al
cmp     byte ptr [rdx+1], 0
jz      short loc_1803E1F22
mov     rax, [rsi+30h]
movss   xmm2, dword ptr [rax+rcx*8+18h]
movss   xmm1, dword ptr [rax+rcx*8+1Ch]
subss   xmm2, xmm12
subss   xmm1, xmm12
comiss  xmm11, xmm2
jbe     short loc_1803E1F1D
movaps  xmm0, xmm6
addss   xmm0, xmm7
comiss  xmm0, xmm1
jbe     short loc_1803E1F1D
addss   xmm2, xmm9
comiss  xmm2, xmm8
jbe     short loc_1803E1F1D
addss   xmm1, xmm9
comiss  xmm1, xmm6
jbe     short loc_1803E1F1D
comiss  xmm10, xmm5
jbe     short loc_1803E1F1D
comiss  xmm7, xmm5
jbe     short loc_1803E1F1D
mov     al, 1
jmp     short loc_1803E1F1F
xor     al, al
or      r8b, al
add     rcx, 4
add     rdx, 4
add     r9, 20h ; ' '
cmp     rcx, r10
jl      loc_1803E1DB7
jmp     short loc_1803E1F9F
test    r11, r11
jle     short loc_1803E1FA4
mov     rbx, [rsi+28h]
cmp     byte ptr [rcx+rbx], 0
jz      short loc_1803E1F9C
mov     rax, [rsi+30h]
movss   xmm2, dword ptr [rax+rcx*8]
movss   xmm1, dword ptr [rax+rcx*8+4]
subss   xmm2, xmm12
subss   xmm1, xmm12
comiss  xmm11, xmm2
jbe     short loc_1803E1F97
movaps  xmm0, xmm6
addss   xmm0, xmm7
comiss  xmm0, xmm1
jbe     short loc_1803E1F97
addss   xmm2, xmm9
comiss  xmm2, xmm8
jbe     short loc_1803E1F97
addss   xmm1, xmm9
comiss  xmm1, xmm6
jbe     short loc_1803E1F97
comiss  xmm10, xmm5
jbe     short loc_1803E1F97
comiss  xmm7, xmm5
jbe     short loc_1803E1F97
mov     al, 1
jmp     short loc_1803E1F99
xor     al, al
or      r8b, al
inc     rcx
cmp     rcx, r11
jl      short loc_1803E1F42
test    r8b, r8b
jz      short loc_1803E1FCE
movss   xmm2, [rsp+178h+var_128]
add     rbp, 4
lea     rax, [rsp+178h+var_D4]
cmp     rbp, rax
jz      loc_1803E205F
movss   xmm1, dword ptr [rbp+0]
jmp     loc_1803E1AF1
mov     rdi, [rsi+38h]
lea     rdx, [rsp+178h+var_128]
mov     ebx, cs:dword_1836D6648
mov     rcx, rdi
call    sub_1800EB1D0
mov     [rsp+178h+var_138], 1
lea     rcx, [rsp+178h+var_108]
mov     [rsp+178h+var_140], 1
mov     r9d, ebx
mov     [rsp+178h+var_148], 0
mov     r8, rax
mov     [rsp+178h+var_150], 24h ; '$'
mov     rdx, r15
mov     [rsp+178h+var_158], rcx
mov     rcx, rdi
movss   [rsp+178h+var_108], xmm8
movss   [rsp+178h+var_104], xmm6
movss   [rsp+178h+var_100], xmm10
movss   [rsp+178h+var_FC], xmm7
call    sub_18036CD10
mov     rcx, [rsi+10h]
add     rcx, 3D0h
mov     rdx, [rcx+8]
cmp     rdx, [rcx+10h]
jz      short loc_1803E2055
movups  xmm0, [rsp+178h+var_120]
movups  xmmword ptr [rdx], xmm0
add     qword ptr [rcx+8], 10h
jmp     short loc_1803E205F
lea     r8, [rsp+178h+var_120]
call    sub_1803E02E0
mov     rcx, [rsp+178h+var_D0]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+178h+var_28]
mov     rbx, [r11+40h]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm8, xmmword ptr [r11-30h]
movaps  xmm9, xmmword ptr [r11-40h]
movaps  xmm10, xmmword ptr [r11-50h]
movaps  xmm11, xmmword ptr [r11-60h]
movaps  xmm12, xmmword ptr [r11-70h]
movaps  xmm13, xmmword ptr [r11-80h]
movaps  xmm14, xmmword ptr [r11-90h]
movaps  xmm15, xmmword ptr [r11-0A0h]
mov     rsp, r11
pop     r15
pop     r14
pop     rdi
pop     rsi
pop     rbp
retn
