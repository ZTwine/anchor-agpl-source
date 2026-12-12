; spherical_to_cartesian
; addr 0x1801a8c70 - 0x1801a8efa  (650 bytes)
; IDA 9.4 导出

mov     rax, rsp
mov     [rax+8], rbx
mov     [rax+18h], rsi
mov     [rax+20h], rdi
push    rbp
lea     rbp, [rax-5Fh]
sub     rsp, 0F0h
movaps  xmmword ptr [rax-18h], xmm6
movaps  xmmword ptr [rax-28h], xmm7
movaps  xmmword ptr [rax-38h], xmm8
movaps  xmmword ptr [rax-48h], xmm9
movaps  xmmword ptr [rax-58h], xmm10
movaps  xmmword ptr [rax-68h], xmm11
movaps  xmmword ptr [rax-78h], xmm12
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     qword ptr [rbp+57h+var_80], rax
movss   xmm6, dword ptr [rdx]
movaps  xmm12, xmm2
movaps  xmm0, xmm6; X
mov     rdi, rdx
mov     rsi, rcx
call    _fdclass
xorps   xmm11, xmm11
test    ax, ax
jle     short loc_1801A8CDC
xorps   xmm6, xmm6
movss   xmm1, cs:flt_1804423F4; Y
movaps  xmm0, xmm6; X
call    cs:remainderf; api-ms-win-crt-math-l1-1-0
movss   xmm6, cs:dword_180449CE0
movaps  xmm8, xmm0
movss   xmm0, dword ptr [rdi+4]; X
mulss   xmm8, cs:dword_1804422E8
mov     [rbp+57h+var_D0], 42B40000h
movss   [rbp+57h+var_B0], xmm0
mov     [rbp+57h+var_C8], 0C2B40000h
call    _fdclass
test    ax, ax
lea     rcx, [rbp+57h+var_C8]
lea     rdx, [rbp+57h+var_B0]
cmovg   rdx, rcx
lea     rax, [rbp+57h+var_D0]
lea     rcx, [rbp+57h+var_C8]
movss   xmm0, dword ptr [rdx]
comiss  xmm6, xmm0
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_1804423DC
cmovbe  rax, rcx
movss   xmm6, dword ptr [rax]
mulss   xmm6, cs:dword_1804422E8
movaps  xmm0, xmm6; X
call    cosf
movaps  xmm7, xmm0
movaps  xmm0, xmm8; X
call    sinf
movaps  xmm10, xmm0
movaps  xmm0, xmm6; X
mulss   xmm10, xmm7
call    sinf
movaps  xmm9, xmm0
movaps  xmm0, xmm8; X
call    cosf
movdqa  xmm2, cs:xmmword_18042DF50
lea     rdx, [rbp+57h+var_80]
movss   xmm6, cs:dword_18042DD98
lea     rcx, [rbp+57h+var_90]
movaps  xmm8, xmm0
mov     [rbp+57h+var_90], 3A83126Fh
xorps   xmm8, cs:xmmword_180439CB0
movaps  xmm1, xmm10
andps   xmm1, xmm2
mulss   xmm8, xmm7
xor     r8d, r8d
movss   [rbp+57h+var_8C], xmm1
movaps  xmm1, xmm9
andps   xmm1, xmm2
movaps  xmm0, xmm8
movss   [rbp+57h+var_88], xmm1
andps   xmm0, xmm2
movss   [rbp+57h+var_84], xmm0
call    sub_18040CFE0
movaps  xmm0, xmm12; X
movss   [rbp+57h+var_A8], xmm12
mov     rbx, rax
mov     [rbp+57h+var_A0], 42480000h
mov     [rbp+57h+var_C0], 3A83126Fh
call    _fdclass
test    ax, ax
mov     [rbp+57h+var_B8], 0
lea     rcx, [rbp+57h+var_C0]
lea     rdx, [rbp+57h+var_A8]
cmovg   rdx, rcx
lea     rax, [rbp+57h+var_A0]
lea     rcx, [rbp+57h+var_C0]
movss   xmm0, dword ptr [rdx]
comiss  xmm6, xmm0
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_180449CAC
movss   xmm0, dword ptr [rdi+8]; X
movss   [rbp+57h+var_98], xmm0
cmovbe  rax, rcx
movss   xmm6, dword ptr [rax]
divss   xmm6, dword ptr [rbx]
minss   xmm6, cs:dword_180449CB4
movss   [rbp+57h+var_D0], xmm6
call    _fdclass
lea     rdx, [rbp+57h+var_98]
test    ax, ax
lea     rcx, [rbp+57h+var_B8]
lea     rax, [rbp+57h+var_D0]
cmovg   rdx, rcx
lea     rcx, [rbp+57h+var_B8]
movss   xmm0, dword ptr [rdx]
comiss  xmm11, xmm0
cmovbe  rcx, rdx
comiss  xmm0, xmm6
cmovbe  rax, rcx
movss   xmm2, dword ptr [rax]
mov     rax, rsi
movaps  xmm0, xmm2
movaps  xmm1, xmm2
mulss   xmm0, xmm10
mulss   xmm1, xmm9
mulss   xmm2, xmm8
movss   dword ptr [rsi], xmm0
movss   dword ptr [rsi+4], xmm1
movss   dword ptr [rsi+8], xmm2
mov     rcx, qword ptr [rbp+57h+var_80]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+0F0h+var_s0]
mov     rbx, [r11+10h]
mov     rsi, [r11+20h]
mov     rdi, [r11+28h]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm8, xmmword ptr [r11-30h]
movaps  xmm9, xmmword ptr [r11-40h]
movaps  xmm10, xmmword ptr [r11-50h]
movaps  xmm11, xmmword ptr [r11-60h]
movaps  xmm12, xmmword ptr [r11-70h]
mov     rsp, r11
pop     rbp
retn
