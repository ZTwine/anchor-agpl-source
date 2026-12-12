; trajectory_eval
; addr 0x180407e30 - 0x180408584  (1876 bytes)
; 由 IDA 9.4 导出

mov     rax, rsp
mov     [rax+10h], rbx
push    rsi
sub     rsp, 0F0h
movaps  xmmword ptr [rax-18h], xmm6
mov     rbx, rdx
mov     edx, [rdx+5Ch]
movaps  xmm0, xmm2
movaps  xmmword ptr [rax-28h], xmm7
mov     rsi, rcx
movaps  xmmword ptr [rax-38h], xmm8
movaps  xmmword ptr [rax-48h], xmm9
movaps  xmmword ptr [rax-58h], xmm10
movaps  xmmword ptr [rax-68h], xmm11
movaps  xmmword ptr [rax-78h], xmm12
movaps  [rsp+0F8h+var_88], xmm13
movaps  [rsp+0F8h+var_98], xmm14
call    sub_180407DA0
cmp     dword ptr [rbx+58h], 0
movaps  xmm8, xmm0
movsd   xmm9, cs:qword_180439B98
xorps   xmm12, xmm12
movsd   xmm7, cs:qword_18042DDB8
xorps   xmm14, xmm14
xorps   xmm13, xmm13
movaps  xmm1, xmm0
jnz     short loc_180407ECE
cmp     byte ptr [rbx+8], 0
jz      short loc_180407ECE
mov     eax, [rbx]
cmp     eax, 1
jz      short loc_180407EB9
cmp     eax, 3
jnz     short loc_180407ECE
mulsd   xmm0, xmm9; X
call    cos
mulsd   xmm0, xmm7
movaps  xmm1, xmm7
subsd   xmm1, xmm0
mov     ecx, [rbx]
cmp     ecx, 1
jnz     short loc_180407F45
cmp     byte ptr [rbx+0Ah], 0
jz      short loc_180407EE9
movsd   xmm2, cs:dbl_18042DDC0
subsd   xmm2, xmm1
jmp     short loc_180407EEC
movaps  xmm2, xmm1
movsd   xmm0, qword ptr [rbx+30h]
movsd   xmm12, qword ptr [rbx+3Ch]
movss   xmm14, dword ptr [rbx+40h]
subss   xmm12, xmm0
movss   xmm13, dword ptr [rbx+44h]
subss   xmm13, dword ptr [rbx+38h]
cvtsd2ss xmm2, xmm2
movsd   qword ptr [rsp+0F8h+var_B8], xmm0
subss   xmm14, [rsp+0F8h+var_B8+4]
mulss   xmm12, xmm2
mulss   xmm13, xmm2
mulss   xmm14, xmm2
addss   xmm12, xmm0
addss   xmm13, dword ptr [rbx+38h]
addss   xmm14, [rsp+0F8h+var_B8+4]
jmp     loc_180408431
cmp     ecx, 2
jnz     loc_180407FD6
movss   xmm1, dword ptr [rbx+4Ch]
xorps   xmm7, xmm7
cmp     byte ptr [rbx+0Ah], 0
mov     eax, 1
movss   xmm0, dword ptr [rbx+9Ch]
mov     edx, 0FFFFFFFFh
movss   xmm6, dword ptr [rbx+20h]
cmovnz  eax, edx
cvtps2pd xmm1, xmm1
cvtsi2sd xmm7, eax
mulsd   xmm1, cs:qword_180439B90
mulsd   xmm7, xmm8
cvtps2pd xmm0, xmm0
divsd   xmm1, cs:qword_180496D58
addsd   xmm7, xmm0
cvtps2pd xmm6, xmm6
mulsd   xmm7, xmm9
addsd   xmm7, xmm1
movaps  xmm0, xmm7; X
call    sin
movss   xmm14, dword ptr [rbx+24h]
xorps   xmm12, xmm12
mulsd   xmm0, xmm6
cvtsd2ss xmm12, xmm0
movaps  xmm0, xmm7; X
call    cos
xorps   xmm0, cs:xmmword_18042F5A0
mulsd   xmm0, xmm6
jmp     loc_180408428
cmp     ecx, 3
jnz     loc_1804080E5
movsd   xmm9, cs:dbl_18042DDC0
addsd   xmm1, xmm1
subsd   xmm1, xmm9
mulsd   xmm1, cs:dbl_180788A60
movaps  xmm0, xmm1; X
call    tanh
movaps  xmm8, xmm0
movsd   xmm0, cs:dbl_180788A60; X
mulsd   xmm8, xmm7
call    tanh
cmp     byte ptr [rbx+0Ah], 0
divsd   xmm8, xmm0
addsd   xmm8, xmm7
jz      short loc_180408030
subsd   xmm9, xmm8
movaps  xmm8, xmm9
movsd   xmm0, qword ptr [rbx+30h]
xorps   xmm3, xmm3
movsd   xmm2, qword ptr [rbx+3Ch]
movss   xmm12, dword ptr [rbx+44h]
movaps  xmm1, xmm2
subss   xmm12, dword ptr [rbx+38h]
movss   xmm13, dword ptr [rbx+44h]
movaps  xmm7, xmm2
subss   xmm13, dword ptr [rbx+38h]
shufps  xmm1, xmm1, 55h ; 'U'
subss   xmm7, xmm0
cvtsd2ss xmm3, xmm8
movsd   qword ptr [rsp+0F8h+var_B8], xmm0
movaps  xmm6, xmm2
subss   xmm1, [rsp+0F8h+var_B8+4]
subss   xmm6, xmm0
mulss   xmm13, xmm3
addss   xmm13, dword ptr [rbx+38h]
mulss   xmm1, xmm3
mulss   xmm6, xmm3
addss   xmm1, [rsp+0F8h+var_B8+4]
addss   xmm6, xmm0
movaps  xmm0, xmm7; X
movaps  xmm14, xmm1
movaps  xmm1, xmm12; Y
call    _hypotf
comiss  xmm0, cs:dword_180449C6C
movss   xmm1, dword ptr [rbx+2Ch]
jbe     short loc_1804080D7
mulss   xmm12, xmm1
mulss   xmm1, xmm7
divss   xmm12, xmm0
divss   xmm1, xmm0
addss   xmm12, xmm6
subss   xmm13, xmm1
jmp     loc_180408431
movaps  xmm12, xmm1
addss   xmm12, xmm6
jmp     loc_180408431
cmp     ecx, 4
jnz     loc_180408176
mulsd   xmm8, xmm9
movaps  xmm0, xmm8; X
call    cos
cmp     byte ptr [rbx+0Ah], 0
mulsd   xmm0, xmm7
subsd   xmm7, xmm0
jz      short loc_180408119
movsd   xmm0, cs:dbl_18042DDC0
subsd   xmm0, xmm7
movaps  xmm7, xmm0
movsd   xmm0, qword ptr [rbx+30h]
movsd   xmm1, qword ptr [rbx+3Ch]
movsd   xmm12, qword ptr [rbx+3Ch]
movss   xmm13, dword ptr [rbx+44h]
subss   xmm12, xmm0
subss   xmm13, dword ptr [rbx+38h]
shufps  xmm1, xmm1, 55h ; 'U'
cvtpd2ps xmm3, xmm7
movsd   qword ptr [rsp+0F8h+var_B8], xmm0
subss   xmm1, [rsp+0F8h+var_B8+4]
mulss   xmm12, xmm3
mulss   xmm13, xmm3
mulss   xmm1, xmm3
addss   xmm12, xmm0
addss   xmm13, dword ptr [rbx+38h]
addss   xmm1, [rsp+0F8h+var_B8+4]
movaps  xmm14, xmm1
jmp     loc_180408431
cmp     ecx, 5
jnz     short loc_1804081D3
cmp     dword ptr [rbx+58h], 0
movzx   eax, byte ptr [rbx+0Ah]
jnz     short loc_180408190
cmp     byte ptr [rbx+8], 0
jz      short loc_180408190
mov     r9b, 1
jmp     short loc_180408193
xor     r9d, r9d
lea     rdx, [rbx+0A4h]
mov     [rsp+0F8h+var_D8], al
movaps  xmm2, xmm8
lea     rcx, [rsp+0F8h+var_A8]
call    sub_180406690
movsd   xmm1, qword ptr [rax]
movss   xmm13, dword ptr [rax+8]
movaps  xmm0, xmm1
shufps  xmm0, xmm0, 55h ; 'U'
movsd   qword ptr [rsp+0F8h+var_B8], xmm1
movaps  xmm14, xmm0
movss   xmm12, [rsp+0F8h+var_B8]
jmp     loc_180408431
lea     eax, [rcx-6]
cmp     eax, 1
jbe     loc_180408345
cmp     ecx, 8
jnz     loc_18040826E
cmp     byte ptr [rbx+0Ah], 0
jz      short loc_1804081FD
movsd   xmm2, cs:dbl_18042DDC0
subsd   xmm2, xmm8
jmp     short loc_180408201
movaps  xmm2, xmm8
movss   xmm1, dword ptr [rbx+4Ch]
movss   xmm0, dword ptr [rbx+84h]
movss   xmm6, dword ptr [rbx+20h]
subss   xmm0, xmm1
cvtps2pd xmm1, xmm1
cvtps2pd xmm7, xmm0
mulsd   xmm7, xmm2
addsd   xmm7, xmm1
mulsd   xmm7, cs:qword_180439B90
divsd   xmm7, cs:qword_180496D58
movaps  xmm0, xmm7; X
call    sin
movss   xmm14, dword ptr [rbx+24h]
xorps   xmm12, xmm12
cvtps2pd xmm1, xmm6
mulsd   xmm0, xmm1
cvtsd2ss xmm12, xmm0
movaps  xmm0, xmm7; X
call    cos
xorps   xmm6, cs:xmmword_180439CB0
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
jmp     loc_180408424
cmp     ecx, 9
jnz     loc_180408431
movss   xmm1, dword ptr [rbx+9Ch]
xorps   xmm6, xmm6
cmp     byte ptr [rbx+0Ah], 0
mov     eax, 1
mov     edx, 0FFFFFFFFh
cmovnz  eax, edx
cvtps2pd xmm1, xmm1
cvtsi2sd xmm6, eax
mulsd   xmm6, xmm8
addsd   xmm6, xmm1
mulsd   xmm6, xmm9
movaps  xmm0, xmm6
addsd   xmm0, xmm6; X
call    sin
movss   xmm1, dword ptr [rbx+88h]
xorps   xmm8, xmm8
cvtps2pd xmm1, xmm1
mulsd   xmm1, xmm7
mulsd   xmm0, xmm1
cvtsd2ss xmm8, xmm0
movaps  xmm0, xmm6; X
call    cos
movss   xmm1, dword ptr [rbx+20h]
xorps   xmm13, xmm13
xorps   xmm1, cs:xmmword_180439CB0
movss   xmm6, dword ptr [rbx+4Ch]
mulss   xmm6, cs:dword_1804422E8
cvtss2sd xmm1, xmm1
mulsd   xmm0, xmm1
cvtsd2ss xmm13, xmm0
movaps  xmm0, xmm6; X
call    sinf
movaps  xmm7, xmm0
movaps  xmm0, xmm6; X
call    cosf
movss   xmm14, dword ptr [rbx+24h]
movaps  xmm1, xmm13
movaps  xmm12, xmm8
mulss   xmm1, xmm7
mulss   xmm12, xmm0
mulss   xmm13, xmm0
mulss   xmm8, xmm7
subss   xmm12, xmm1
addss   xmm13, xmm8
jmp     loc_180408431
cmp     byte ptr [rbx+0Ah], 0
xorps   xmm0, xmm0
movss   xmm6, dword ptr [rbx+80h]
mov     eax, 1
movss   xmm1, dword ptr [rbx+9Ch]
mov     edx, 0FFFFFFFFh
movss   xmm7, dword ptr [rbx+20h]
cmovnz  eax, edx
movss   xmm14, dword ptr [rbx+24h]
cvtps2pd xmm6, xmm6
cvtsi2sd xmm0, eax
mulsd   xmm6, xmm8
cvtps2pd xmm1, xmm1
mulsd   xmm6, xmm0
movss   xmm0, dword ptr [rbx+4Ch]
cvtps2pd xmm0, xmm0
addsd   xmm6, xmm1
mulsd   xmm6, cs:qword_180788B10
addsd   xmm6, xmm0
mulsd   xmm6, cs:qword_180439B90
divsd   xmm6, cs:qword_180496D58
cmp     ecx, 6
jnz     short loc_1804083D2
movss   xmm0, dword ptr [rbx+78h]
subss   xmm0, xmm7
cvtps2pd xmm1, xmm7
cvtps2pd xmm2, xmm0
mulsd   xmm2, xmm8
addsd   xmm2, xmm1
cvtpd2ps xmm7, xmm2
jmp     short loc_1804083F6
cmp     ecx, 7
jnz     short loc_1804083F6
movss   xmm0, dword ptr [rbx+7Ch]
subss   xmm0, xmm14
cvtps2pd xmm1, xmm14
cvtps2pd xmm2, xmm0
mulsd   xmm2, xmm8
addsd   xmm2, xmm1
cvtpd2ps xmm14, xmm2
movaps  xmm0, xmm6; X
call    sin
cvtps2pd xmm1, xmm7
xorps   xmm12, xmm12
mulsd   xmm0, xmm1
cvtsd2ss xmm12, xmm0
movaps  xmm0, xmm6; X
call    cos
xorps   xmm7, cs:xmmword_180439CB0
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm7
mulsd   xmm0, xmm1
xorps   xmm13, xmm13
cvtsd2ss xmm13, xmm0
movss   xmm6, dword ptr [rbx+50h]
mulss   xmm6, cs:dword_1804422E8
movaps  xmm0, xmm6; X
call    sinf
movaps  xmm9, xmm0
movaps  xmm0, xmm6; X
call    cosf
movss   xmm7, dword ptr [rbx+28h]
movaps  xmm11, xmm0
mulss   xmm7, cs:dword_1804422E8
movaps  xmm1, xmm9
mov     [rsp+0F8h+arg_0], 40400000h
movss   xmm6, cs:dword_180439B54
movaps  xmm10, xmm0
movss   xmm0, dword ptr [rbx+18h]; X
mulss   xmm11, xmm13
mov     [rsp+0F8h+var_C8], 3DCCCCCDh
mulss   xmm1, xmm14
movss   [rsp+0F8h+var_C0], xmm0
addss   xmm11, xmm1
call    _fdclass
test    ax, ax
lea     rcx, [rsp+0F8h+var_C8]
lea     rdx, [rsp+0F8h+var_C0]
movaps  xmm0, xmm7; X
cmovg   rdx, rcx
lea     rax, [rsp+0F8h+arg_0]
lea     rcx, [rsp+0F8h+var_C8]
movss   xmm1, dword ptr [rdx]
comiss  xmm6, xmm1
cmovbe  rcx, rdx
comiss  xmm1, cs:flt_180439BA0
cmovbe  rax, rcx
movss   xmm8, dword ptr [rax]
call    sinf
movaps  xmm6, xmm0
movaps  xmm0, xmm7; X
call    cosf
lea     r11, [rsp+0F8h+var_8]
mulss   xmm10, xmm14
mov     rbx, [r11+18h]
mov     rax, rsi
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm1, xmm11
movaps  xmm14, [rsp+0F8h+var_98]
movaps  xmm2, xmm0
mulss   xmm1, xmm6
mulss   xmm6, xmm12
mulss   xmm9, xmm13
movaps  xmm13, xmmword ptr [r11-80h]
mulss   xmm11, xmm0
mulss   xmm2, xmm12
subss   xmm10, xmm9
movaps  xmm9, xmmword ptr [r11-40h]
addss   xmm11, xmm6
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm12, xmmword ptr [r11-70h]
subss   xmm2, xmm1
mulss   xmm10, xmm8
mulss   xmm11, xmm8
mulss   xmm2, xmm8
movaps  xmm8, xmmword ptr [r11-30h]
movss   dword ptr [rsi+8], xmm11
movaps  xmm11, xmmword ptr [r11-60h]
movss   dword ptr [rsi+4], xmm10
movaps  xmm10, xmmword ptr [r11-50h]
movss   dword ptr [rsi], xmm2
mov     rsp, r11
pop     rsi
retn
