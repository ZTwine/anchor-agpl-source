; motionState_advance
; addr 0x1804072e0 - 0x180407a15  (1845 bytes)
; 由 IDA 9.4 导出

mov     rax, rsp
push    rbp
push    rbx
push    rsi
push    rdi
push    r15
lea     rbp, [rax-4D8h]
sub     rsp, 5B0h
movaps  xmmword ptr [rax-38h], xmm6
movaps  xmmword ptr [rax-48h], xmm7
movaps  xmmword ptr [rax-88h], xmm11
movaps  xmmword ptr [rax-98h], xmm12
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+4D0h+var_B0], rax
mov     eax, [rcx+28h]
mov     rsi, r9
mov     rbx, r8
movsd   xmm12, cs:dbl_180439B88
mov     r15, rdx
mov     rdi, rcx
xorps   xmm7, xmm7
cmp     [r8], eax
jnz     short loc_180407350
mov     eax, [rcx+34h]
cmp     [r8+0A0h], eax
jz      loc_1804073F3
cmp     byte ptr [r8+54h], 0
jz      short loc_1804073AE
movss   xmm6, dword ptr [r8+98h]
movaps  xmm0, xmm6; X
movsd   [rsp+5D0h+var_5B0], xmm12
movsd   [rsp+5D0h+var_590], xmm7
call    _fdclass
test    ax, ax
jg      short loc_18040737F
cvtps2pd xmm0, xmm6
jmp     short loc_180407382
xorps   xmm0, xmm0
comisd  xmm7, xmm0
lea     rax, [rsp+5D0h+var_578]
lea     rcx, [rsp+5D0h+var_590]
movsd   [rsp+5D0h+var_578], xmm0
cmovbe  rcx, rax
lea     rax, [rsp+5D0h+var_5B0]
comisd  xmm0, xmm12
cmovbe  rax, rcx
movsd   xmm1, qword ptr [rax]
jmp     short loc_1804073B1
xorps   xmm1, xmm1
unpcklpd xmm1, xmm1
movups  xmmword ptr [rdi+10h], xmm1
movss   xmm6, dword ptr [rbx+9Ch]
movaps  xmm0, xmm6; X
call    _fdclass
test    ax, ax
jle     short loc_1804073D1
xorps   xmm6, xmm6
movss   dword ptr [rdi+30h], xmm6
mov     byte ptr [rdi+2Fh], 0
mov     byte ptr [rdi+2Dh], 0
mov     eax, [rbx]
mov     [rdi+28h], eax
mov     eax, [rbx+0A0h]
mov     [rdi+34h], eax
movzx   eax, byte ptr [rbx+0Ah]
mov     [rdi+2Eh], al
cmp     byte ptr [rbx+54h], 0
movsd   xmm11, cs:dbl_18042DDC0
movaps  [rsp+5D0h+var_58+8], xmm8
movaps  [rsp+5D0h+var_68+8], xmm9
movaps  [rsp+5D0h+var_78+8], xmm10
jz      loc_1804074BA
movzx   edx, byte ptr [rdi+2Eh]
movzx   r8d, byte ptr [rbx+0Ah]
cmp     r8b, dl
jz      loc_1804074BA
mov     ecx, [rbx]
movss   xmm10, cs:dword_18042DDB4
cmp     ecx, 2
jz      short loc_180407450
lea     eax, [rcx-6]
cmp     eax, 1
jbe     short loc_180407466
cmp     ecx, 9
jnz     short loc_1804074BA
movaps  xmm9, xmm10
movsd   xmm6, cs:qword_180439BC0
test    dl, dl
jz      short loc_180407471
movaps  xmm8, xmm6
jmp     short loc_180407475
movss   xmm9, dword ptr [rbx+80h]
jmp     short loc_180407454
movaps  xmm8, xmm11
test    r8b, r8b
jnz     short loc_18040747E
movaps  xmm6, xmm11
mov     edx, [rbx+5Ch]
movsd   xmm0, qword ptr [rdi+10h]
call    sub_180407DA0
subsd   xmm8, xmm6
movaps  xmm1, xmm10; Y
cvtps2pd xmm2, xmm9
mulsd   xmm0, xmm8
mulsd   xmm0, xmm2
cvtsd2ss xmm0, xmm0
addss   xmm0, dword ptr [rdi+30h]; X
movss   dword ptr [rdi+30h], xmm0
call    cs:remainderf; api-ms-win-crt-math-l1-1-0
movss   dword ptr [rdi+30h], xmm0
movzx   eax, byte ptr [rbx+0Ah]
mov     [rdi+2Eh], al
cmp     dword ptr [rbx], 0
jnz     short loc_180407502
mov     rcx, [rbp+4D0h+arg_20]
lea     rdx, [rsp+5D0h+var_5B0]
movsd   xmm0, qword ptr [rcx]
mov     ecx, [rcx+8]
mov     [rsp+5D0h+var_5A8], ecx
lea     rcx, [rsp+5D0h+var_578]
movsd   [rsp+5D0h+var_5B0], xmm0
call    sub_1801A8B30
movsd   xmm0, qword ptr [rax]
movsd   qword ptr [r15], xmm0
mov     ecx, [rax+8]
mov     [r15+8], ecx
jmp     loc_1804079C2
cmp     byte ptr [rbx+54h], 0
movsd   xmm8, [rbp+4D0h+arg_28]
jz      short loc_180407579
cmp     byte ptr [rsi+21h], 0
jz      short loc_180407579
movsd   xmm6, qword ptr [rsi+28h]
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      short loc_180407579
movsd   xmm0, qword ptr [rbx+90h]; X
call    _dclass
test    ax, ax
jg      short loc_180407579
cmp     byte ptr [rdi+2Dh], 0
jz      short loc_180407579
movsd   xmm1, qword ptr [rdi+20h]
movaps  xmm0, xmm1
subsd   xmm0, cs:qword_18042F4B8
comisd  xmm0, xmm6
ja      short loc_180407575
movaps  xmm0, xmm8
subsd   xmm6, xmm1
mulsd   xmm0, cs:qword_180445B70
maxsd   xmm0, cs:qword_18042F4D0
comisd  xmm6, xmm0
jbe     short loc_180407579
mov     byte ptr [rdi+2Fh], 1
cmp     [rbp+4D0h+arg_30], 0
jz      loc_18040784E
cmp     byte ptr [rsi+20h], 0
jz      short loc_180407596
cmp     byte ptr [rsi+2], 0
jz      loc_18040784E
movss   xmm0, dword ptr [rbx+1Ch]; X
movaps  [rsp+5D0h+var_A8+8], xmm14
movss   xmm14, cs:dword_180449C74
movss   [rsp+5D0h+var_588], xmm0
mov     dword ptr [rsp+5D0h+var_590], 42F00000h
mov     [rsp+5D0h+var_5A0], 3E000000h
call    _fdclass
test    ax, ax
lea     rcx, [rsp+5D0h+var_5A0]
lea     rdx, [rsp+5D0h+var_588]
cmovg   rdx, rcx
lea     rax, [rsp+5D0h+var_590]
lea     rcx, [rsp+5D0h+var_5A0]
movss   xmm0, dword ptr [rdx]
comiss  xmm14, xmm0
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_180449CB8
cmovbe  rax, rcx
cmp     byte ptr [rbx+9], 0
movss   xmm9, dword ptr [rax]
cvtps2pd xmm9, xmm9
jz      short loc_18040762A
cmp     byte ptr [rsi], 0
jz      short loc_180407626
movsd   xmm6, qword ptr [rsi+10h]
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      short loc_180407626
comisd  xmm7, xmm6
jb      short loc_18040762A
mov     al, 1
jmp     short loc_18040762C
xor     al, al
mov     [rdi+8], al
cmp     byte ptr [rbx+9], 0
jz      short loc_1804076AB
test    al, al
jnz     short loc_1804076AB
movsd   xmm10, qword ptr [rdi]
comisd  xmm7, xmm10
jb      short loc_18040764C
movsd   xmm6, qword ptr [rsi+10h]
jmp     short loc_18040767E
movaps  xmm0, xmm8
xorps   xmm0, cs:xmmword_18042F5A0
divsd   xmm0, cs:qword_180449C88; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
movsd   xmm6, qword ptr [rsi+10h]
xorps   xmm0, cs:xmmword_18042F5A0
subsd   xmm6, xmm10
mulsd   xmm6, xmm0
addsd   xmm6, qword ptr [rdi]
mov     rdx, rsi
movsd   qword ptr [rdi], xmm6
mov     rcx, rbx
call    sub_180408A30
comisd  xmm0, xmm7
jbe     short loc_1804076A7
movaps  xmm9, xmm0
mulsd   xmm9, cs:qword_18042F4E0
divsd   xmm9, xmm6
jmp     short loc_1804076AB
mov     byte ptr [rdi+8], 1
movaps  xmm0, xmm8; X
call    _dclass
test    ax, ax
jg      short loc_1804076F7
movsd   xmm0, cs:qword_18048F6F8
lea     rax, [rbp+4D0h+arg_28]
comisd  xmm7, xmm8
lea     rcx, [rsp+5D0h+var_5B0]
movsd   [rsp+5D0h+var_578], xmm0
movsd   [rsp+5D0h+var_5B0], xmm7
cmovbe  rcx, rax
lea     rax, [rsp+5D0h+var_578]
comisd  xmm8, xmm0
cmovbe  rax, rcx
movsd   xmm8, qword ptr [rax]
jmp     short loc_1804076FB
xorps   xmm8, xmm8
cmp     byte ptr [rbx+9], 0
divsd   xmm8, xmm9
jz      short loc_180407771
cmp     byte ptr [rdi+8], 0
jnz     loc_180407831
cmp     byte ptr [rsi], 0
jz      loc_180407831
cmp     byte ptr [rdi+2Dh], 0
jz      short loc_180407729
cmp     byte ptr [rdi+2Fh], 0
jz      loc_180407831
movsd   xmm6, qword ptr [rsi+8]
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      loc_180407831
mov     rdx, rsi
mov     rcx, rbx
call    sub_180408A30
comisd  xmm0, xmm7
jbe     short loc_180407762
divsd   xmm6, xmm0
maxsd   xmm6, xmm7
movsd   qword ptr [rdi+18h], xmm6
jmp     loc_18040783D
movsd   xmm6, qword ptr [rdi+18h]
movsd   qword ptr [rdi+18h], xmm6
jmp     loc_18040783D
cmp     byte ptr [rbx+54h], 0
jz      loc_180407831
cmp     byte ptr [rsi+21h], 0
jz      loc_180407831
movsd   xmm6, qword ptr [rsi+28h]
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      loc_180407831
movsd   xmm9, qword ptr [rbx+90h]
movaps  xmm0, xmm9; X
call    _dclass
test    ax, ax
jg      short loc_180407831
cmp     byte ptr [rdi+2Dh], 0
jz      short loc_1804077BE
cmp     byte ptr [rdi+2Fh], 0
jz      short loc_180407831
cmp     byte ptr [rdi+2Ch], 0
jnz     short loc_180407831
movss   xmm0, dword ptr [rbx+1Ch]; X
movss   dword ptr [rsp+5D0h+var_580], xmm0
mov     dword ptr [rsp+5D0h+var_590], 42F00000h
mov     dword ptr [rsp+5D0h+var_598], 3E000000h
call    _fdclass
test    ax, ax
lea     rcx, [rsp+5D0h+var_598]
lea     rdx, [rsp+5D0h+var_580]
cmovg   rdx, rcx
subsd   xmm6, xmm9
lea     rcx, [rsp+5D0h+var_598]
lea     rax, [rsp+5D0h+var_590]
movss   xmm0, dword ptr [rdx]
comiss  xmm14, xmm0
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_180449CB8
cmovbe  rax, rcx
movss   xmm0, dword ptr [rax]
cvtps2pd xmm0, xmm0
divsd   xmm6, xmm0
maxsd   xmm6, xmm7
movsd   qword ptr [rdi+18h], xmm6
jmp     short loc_18040783D
addsd   xmm8, qword ptr [rdi+18h]
movsd   qword ptr [rdi+18h], xmm8
movaps  xmm14, [rsp+5D0h+var_A8+8]
mov     byte ptr [rdi+2Ch], 0
mov     byte ptr [rdi+2Fh], 0
cmp     byte ptr [rsi+21h], 0
jz      short loc_180407881
movsd   xmm6, qword ptr [rsi+28h]
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      short loc_180407881
movsd   xmm0, qword ptr [rbx+90h]; X
call    _dclass
test    ax, ax
jg      short loc_180407881
movsd   qword ptr [rdi+20h], xmm6
mov     byte ptr [rdi+2Dh], 1
movsd   xmm6, qword ptr [rdi+18h]
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jle     short loc_18040789E
mov     qword ptr [rdi+18h], 0
xorps   xmm6, xmm6
mov     eax, [rbx+58h]
cmp     eax, 2
jz      short loc_1804078B3
test    eax, eax
jnz     short loc_1804078AF
cmp     [rbx+8], al
jnz     short loc_1804078B3
xor     cl, cl
jmp     short loc_1804078B5
mov     cl, 1
cmp     eax, 3
jnz     short loc_1804078E0
movaps  xmm1, xmm12; Y
movaps  xmm0, xmm6; X
call    fmod
comisd  xmm11, xmm0
movsd   qword ptr [rdi+18h], xmm0
movaps  xmm6, xmm0
jnb     short loc_180407900
subsd   xmm12, xmm0
movaps  xmm6, xmm12
jmp     short loc_180407900
test    cl, cl
jz      short loc_1804078F2
movaps  xmm0, xmm6; X
call    floor
subsd   xmm6, xmm0
jmp     short loc_1804078FB
minsd   xmm11, xmm6
movaps  xmm6, xmm11
movsd   qword ptr [rdi+18h], xmm6
movsd   qword ptr [rdi+10h], xmm6
lea     rax, [rsp+5D0h+var_560]
mov     ecx, 9
nop
lea     rax, [rax+80h]
movups  xmm0, xmmword ptr [rbx]
movups  xmm1, xmmword ptr [rbx+10h]
lea     rbx, [rbx+80h]
movups  xmmword ptr [rax-80h], xmm0
movups  xmm0, xmmword ptr [rbx-60h]
movups  xmmword ptr [rax-70h], xmm1
movups  xmm1, xmmword ptr [rbx-50h]
movups  xmmword ptr [rax-60h], xmm0
movups  xmm0, xmmword ptr [rbx-40h]
movups  xmmword ptr [rax-50h], xmm1
movups  xmm1, xmmword ptr [rbx-30h]
movups  xmmword ptr [rax-40h], xmm0
movups  xmm0, xmmword ptr [rbx-20h]
movups  xmmword ptr [rax-30h], xmm1
movups  xmm1, xmmword ptr [rbx-10h]
movups  xmmword ptr [rax-20h], xmm0
movups  xmmword ptr [rax-10h], xmm1
sub     rcx, 1
jnz     short loc_180407910
movups  xmm0, xmmword ptr [rbx]
lea     r9, [rsp+5D0h+var_5B0]
movups  xmm1, xmmword ptr [rbx+10h]
lea     rdx, [rsp+5D0h+var_560]
movups  xmmword ptr [rax], xmm0
lea     rcx, [rsp+5D0h+var_578]
movups  xmm0, xmmword ptr [rbx+20h]
movups  xmmword ptr [rax+10h], xmm1
movss   xmm1, dword ptr [rdi+30h]
movaps  xmm2, xmm6
movups  xmmword ptr [rax+20h], xmm0
mov     rax, [rbp+4D0h+arg_20]
movss   [rbp+4D0h+var_4C4], xmm1
movsd   xmm0, qword ptr [rax]
mov     eax, [rax+8]
movsd   [rsp+5D0h+var_5B0], xmm0
mov     [rsp+5D0h+var_5A8], eax
call    sub_180408590
movsd   xmm0, qword ptr [rax]
movsd   qword ptr [r15], xmm0
mov     eax, [rax+8]
mov     [r15+8], eax
movaps  xmm10, [rsp+5D0h+var_78+8]
mov     rax, r15
movaps  xmm9, [rsp+5D0h+var_68+8]
movaps  xmm8, [rsp+5D0h+var_58+8]
mov     rcx, [rbp+4D0h+var_B0]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+5D0h+var_20]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm11, xmmword ptr [r11-60h]
movaps  xmm12, xmmword ptr [r11-70h]
mov     rsp, r11
pop     r15
pop     rdi
pop     rsi
pop     rbx
pop     rbp
retn
