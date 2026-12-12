; processBlock
; addr 0x180409310 - 0x18040ad32  (6690 bytes)
; 由 IDA 9.4 导出

mov     rax, rsp
mov     [rax+18h], rbx
mov     [rax+20h], rsi
push    rbp
push    rdi
push    r12
push    r14
push    r15
lea     rbp, [rax-708h]
sub     rsp, 7E0h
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
mov     [rbp+700h+var_D0], rax
mov     r15, rdx
mov     rdi, rcx
movzx   r14d, byte ptr [rdx+31h]
cmp     byte ptr [rcx+0A1A5h], 0
jnz     short loc_18040939C
mov     [rcx+0A1D0h], r14b
movzx   ebx, byte ptr [rcx+0A1D0h]
cmp     bl, r14b
jz      short loc_1804093AF
mov     byte ptr [rcx+0B9C9h], 1
lea     rcx, [rbp+700h+var_650]; void *
mov     r8d, 578h; Size
call    memcpy
mov     [rbp+700h+var_61F], bl
mov     ecx, [r15+0Ch]
mov     eax, [rdi+0A5E4h]
xor     r12d, r12d
xorps   xmm13, xmm13
cmp     eax, ecx
jz      short loc_180409450
test    eax, eax
js      short loc_1804093F7
movss   xmm0, dword ptr [rdi+0B9B8h]
comiss  xmm0, xmm13
jbe     short loc_1804093F7
mov     byte ptr [rdi+0B9C9h], 1
jmp     short loc_180409450
mov     [rdi+0A5E4h], ecx
mov     [rdi+0A160h], r12
mov     [rdi+0A168h], r12b
mov     [rdi+0A178h], r12
mov     [rdi+0A170h], r12
mov     dword ptr [rdi+0A188h], 0FFFFFFFFh
mov     [rdi+0A18Ch], r12
mov     [rdi+0A180h], r12
mov     dword ptr [rdi+0A194h], 0FFFFFFFFh
mov     [rdi+0AB6Ch], r12b
mov     [rdi+0A1A5h], r12b
mov     [rdi+0A5DCh], r12
cmp     [rdi+0B9C9h], r12b
jz      loc_1804095D1
comiss  xmm13, dword ptr [rdi+0B9B8h]
jb      loc_1804095D1
mov     [rbp+700h+var_77C], 2
mov     [rbp+700h+var_780], r12d
lea     rax, [r15+4]
mov     edx, [rax]
lea     rcx, [rbp+700h+var_780]
test    edx, edx
cmovns  rcx, rax
lea     rax, [rbp+700h+var_77C]
cmp     edx, 2
cmovle  rax, rcx
movsxd  rdx, dword ptr [rax]
cmp     edx, [rdi+0AC10h]
jz      short loc_18040950A
mov     [rbp+700h+var_778], edx
mov     [rsp+800h+var_7B0], 2
mov     dword ptr [rsp+800h+var_7A8], r12d
lea     rcx, [rsp+800h+var_7A8]
lea     rax, [rbp+700h+var_778]
test    edx, edx
cmovns  rcx, rax
lea     rax, [rsp+800h+var_7B0]
cmp     edx, 2
cmovle  rax, rcx
movsxd  rax, dword ptr [rax]
movzx   ecx, byte ptr [rax+rdi+0AB90h]
nop
test    cl, cl
jz      short loc_18040950A
mov     [rdi+0AC10h], edx
mov     rax, [rdi+rdx*8+0ABC8h]
mov     [rdi+0AC18h], rax
mov     rax, [rdi+rdx*8+0ABE0h]
mov     [rdi+0AC20h], rax
mov     rax, [rdi+rdx*8+0ABF8h]
mov     [rdi+18C8h], rax
mov     rax, [rdi+17E0h]
mov     rcx, [rdi+0AC20h]
call    rax
mov     rax, [rdi+1800h]
mov     rcx, [rdi+0AC28h]
call    rax
lea     rbx, [rdi+18C8h]
lea     rsi, [rbx+8898h]
cmp     rbx, rsi
jz      short loc_180409571
nop     dword ptr [rax]
mov     rax, [rdi+17E0h]
mov     rcx, [rbx]
call    rax
mov     rcx, [rbx+8]
test    rcx, rcx
jz      short loc_18040955E
mov     rax, [rdi+1800h]
call    rax
mov     dword ptr [rbx+10h], 0BF800000h
add     rbx, 8898h
cmp     rbx, rsi
jnz     short loc_180409540
mov     rcx, [rdi+0A5E8h]
test    rcx, rcx
jz      short loc_180409586
mov     rax, [rdi+1800h]
call    rax
mov     [rdi+0AB6Ch], r12b
mov     [rdi+0B9C9h], r12b
lock inc dword ptr [rdi+0B910h]
mov     [rdi+0A178h], r12
mov     [rdi+0A170h], r12
mov     word ptr [rdi+0A18Ch], 1
mov     eax, [r15+0Ch]
mov     [rdi+0A5E4h], eax
mov     [rdi+0A5DCh], r12
mov     [rdi+0A1D0h], r14b
mov     [rbp+700h+var_61F], r14b
mov     rcx, r12
lea     rax, [rdi+0B4ACh]
movdqa  xmm2, cs:xmmword_18042DF50
movss   xmm3, cs:dword_180449C68
nop     dword ptr [rax+rax+00h]
movss   xmm1, dword ptr [rax+200h]
andps   xmm1, xmm2
movss   xmm0, dword ptr [rax]
andps   xmm0, xmm2
maxss   xmm1, xmm0
comiss  xmm1, xmm3
ja      short loc_18040961D
inc     rcx
add     rax, 4
cmp     rcx, 80h
jl      short loc_1804095F0
jmp     short loc_180409624
mov     byte ptr [rdi+0AB6Ch], 1
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040963A
cmp     [rbp+700h+var_610], r12d
jz      short loc_18040963A
mov     al, 1
jmp     short loc_18040963C
xor     al, al
xchg    al, [rdi+0AB7Ch]
movss   xmm6, [rbp+700h+var_158]
movsd   xmm0, [rbp+700h+var_61C]
movsd   [rsp+800h+var_7C0], xmm0
mov     eax, [rbp+700h+var_614]
mov     dword ptr [rsp+800h+var_7B8], eax
movsd   xmm0, cs:qword_18047F760
divsd   xmm0, qword ptr [rdi+0B940h]
lea     rcx, [rdi+0A160h]
movzx   eax, byte ptr [rdi+0AB6Ch]
mov     [rsp+800h+var_7D0], al
movsd   qword ptr [rsp+800h+var_7D8], xmm0
lea     rax, [rsp+800h+var_7C0]
mov     [rsp+800h+var_7E0], rax
lea     r9, [rbp+700h+var_140]
lea     r8, [rbp+700h+var_610]
lea     rdx, [rbp+700h+var_730]
call    sub_1804072E0
movsd   xmm3, qword ptr [rax]
movaps  xmm0, xmm6
mulss   xmm0, xmm3
movss   dword ptr [rsp+800h+var_7A0], xmm0
movaps  xmm2, xmm6
movaps  xmm1, xmm3
shufps  xmm1, xmm1, 55h ; 'U'
movsd   [rsp+800h+var_7C0], xmm3
mulss   xmm2, xmm1
movss   dword ptr [rsp+800h+var_7A0+4], xmm2
mulss   xmm6, dword ptr [rax+8]
movss   dword ptr [rsp+800h+var_798], xmm6
lea     rdx, [rsp+800h+var_7A0]
lea     rcx, [rbp+700h+var_740]
call    sub_1801A8B30
movsd   xmm4, qword ptr [rax]
movsd   [rsp+800h+var_7A0], xmm4
mov     ecx, [rax+8]
mov     dword ptr [rsp+800h+var_798], ecx
mov     eax, [rdi+0A190h]
xchg    eax, [rdi+0AC30h]
movsd   xmm0, qword ptr [rdi+0A178h]
cvtpd2ps xmm0, xmm0
movd    eax, xmm0
xchg    eax, [rdi+0AC34h]
movss   xmm8, cs:dword_18042DDB4
movss   xmm0, [rbp+700h+X]; X
comiss  xmm8, xmm0
jbe     loc_1804097FE
mov     [rsp+800h+var_7B0], 3F800000h
mov     [rsp+800h+var_790], r12d
movss   [rbp+700h+var_770], xmm0
call    _fdclass
lea     rdx, [rbp+700h+var_770]
lea     rcx, [rsp+800h+var_790]
test    ax, ax
cmovg   rdx, rcx
movss   xmm0, dword ptr [rdx]
lea     rcx, [rsp+800h+var_790]
comiss  xmm13, xmm0
cmovbe  rcx, rdx
lea     rax, [rsp+800h+var_7B0]
comiss  xmm0, xmm8
cmovbe  rax, rcx
movss   xmm6, dword ptr [rax]
movsd   xmm0, [rbp+700h+var_61C]
movsd   [rsp+800h+var_7C0], xmm0
mov     eax, [rbp+700h+var_614]
mov     dword ptr [rsp+800h+var_7B8], eax
lea     rdx, [rsp+800h+var_7C0]
lea     rcx, [rbp+700h+var_740]
call    sub_1801A8B30
movsd   xmm0, qword ptr [rax]
movss   xmm1, dword ptr [rsp+800h+var_7A0]
movsd   [rsp+800h+var_7C0], xmm0
subss   xmm1, xmm0
mulss   xmm1, xmm6
addss   xmm1, xmm0
movss   xmm2, dword ptr [rsp+800h+var_7A0+4]
subss   xmm2, dword ptr [rsp+800h+var_7C0+4]
mulss   xmm2, xmm6
addss   xmm2, dword ptr [rsp+800h+var_7C0+4]
movss   xmm3, dword ptr [rsp+800h+var_798]
subss   xmm3, dword ptr [rax+8]
mulss   xmm3, xmm6
addss   xmm3, dword ptr [rax+8]
movd    ecx, xmm3
movaps  xmm4, xmm1
unpcklps xmm4, xmm2
jmp     short loc_18040980E
movd    xmm3, ecx
movss   xmm2, dword ptr [rsp+800h+var_7A0+4]
movss   xmm1, dword ptr [rsp+800h+var_7A0]
movss   xmm7, dword ptr [rdi+0B950h]
cmp     [rdi+0A1A5h], r12b
jnz     short loc_180409836
movsd   qword ptr [rdi+0A198h], xmm4
mov     [rdi+0A1A0h], ecx
mov     byte ptr [rdi+0A1A5h], 1
jmp     short loc_18040988C
movsd   xmm0, qword ptr [rdi+0A198h]
movsd   [rsp+800h+var_7C0], xmm0
subss   xmm1, xmm0
mulss   xmm1, xmm7
addss   xmm1, xmm0
movss   dword ptr [rdi+0A198h], xmm1
subss   xmm2, dword ptr [rsp+800h+var_7C0+4]
mulss   xmm2, xmm7
addss   xmm2, dword ptr [rsp+800h+var_7C0+4]
movss   dword ptr [rdi+0A19Ch], xmm2
movd    xmm0, dword ptr [rdi+0A1A0h]
subss   xmm3, xmm0
mulss   xmm3, xmm7
addss   xmm3, xmm0
movss   dword ptr [rdi+0A1A0h], xmm3
mov     [rbp+700h+var_760], 42AD3852h
movss   xmm6, cs:dword_180449C78
mov     [rbp+700h+var_768], 3EB33333h
movsd   xmm2, qword ptr [rdi+0A198h]
movsd   [rsp+800h+var_7C0], xmm2
mulss   xmm2, xmm2
movss   xmm0, dword ptr [rsp+800h+var_7C0+4]
mulss   xmm0, xmm0
addss   xmm2, xmm0
movss   xmm1, dword ptr [rdi+0A1A0h]
mulss   xmm1, xmm1
addss   xmm2, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm2
ja      short loc_1804098E3
xorps   xmm0, xmm0
sqrtss  xmm0, xmm2
jmp     short loc_1804098EB
movaps  xmm0, xmm2; X
call    sqrtf
movss   [rbp+700h+var_764], xmm0
lea     rcx, [rbp+700h+var_768]
lea     rax, [rbp+700h+var_764]
comiss  xmm6, xmm0
cmovbe  rcx, rax
lea     rax, [rbp+700h+var_760]
comiss  xmm0, cs:dword_180449CB4
cmovbe  rax, rcx
movss   xmm6, dword ptr [rax]
movsd   xmm2, qword ptr [rdi+0A198h]
movsd   [rsp+800h+var_7C0], xmm2
mulss   xmm2, xmm2
movss   xmm0, dword ptr [rsp+800h+var_7C0+4]
mulss   xmm0, xmm0
addss   xmm2, xmm0
movss   xmm1, dword ptr [rdi+0A1A0h]
mulss   xmm1, xmm1
addss   xmm2, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm2
ja      short loc_180409953
xorps   xmm0, xmm0
sqrtss  xmm0, xmm2
jmp     short loc_18040995B
movaps  xmm0, xmm2; X
call    sqrtf
comiss  xmm0, cs:dword_18042DD98
jbe     loc_1804099EB
movsd   xmm2, qword ptr [rdi+0A198h]
movsd   [rsp+800h+var_7C0], xmm2
mulss   xmm2, xmm2
movss   xmm0, dword ptr [rsp+800h+var_7C0+4]
mulss   xmm0, xmm0
addss   xmm2, xmm0
movss   xmm1, dword ptr [rdi+0A1A0h]
mulss   xmm1, xmm1
addss   xmm2, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm2
ja      short loc_1804099A9
xorps   xmm0, xmm0
sqrtss  xmm0, xmm2
jmp     short loc_1804099B1
movaps  xmm0, xmm2; X
call    sqrtf
movaps  xmm9, xmm8
divss   xmm9, xmm0
movsd   xmm1, qword ptr [rdi+0A198h]
movaps  xmm10, xmm9
mulss   xmm10, dword ptr [rdi+0A1A0h]
movaps  xmm12, xmm9
movaps  xmm0, xmm1
shufps  xmm0, xmm0, 55h ; 'U'
mulss   xmm12, xmm0
movsd   [rbp+700h+var_740], xmm1
mulss   xmm9, xmm1
jmp     short loc_1804099FC
movss   xmm10, cs:dword_180439BB8
movaps  xmm12, xmm13
movaps  xmm9, xmm13
mov     eax, [rdi+0A198h]
xchg    eax, [rdi+0A1A8h]
mov     eax, [rdi+0A19Ch]
xchg    eax, [rdi+0A1ACh]
mov     eax, [rdi+0A1A0h]
xchg    eax, [rdi+0A1B0h]
movsd   xmm0, qword ptr [rdi+0A170h]
cvtpd2ps xmm0, xmm0
movd    eax, xmm0
xchg    eax, [rdi+0B904h]
movzx   eax, byte ptr [rdi+0A168h]
xchg    al, [rdi+0A1B8h]
ucomiss xmm6, dword ptr [rdi+0B96Ch]
jp      short loc_180409A52
jz      loc_180409B11
movss   dword ptr [rdi+0B96Ch], xmm6
mov     dword ptr [rdi+0B978h], 3
comiss  xmm8, xmm6
jbe     short loc_180409A81
movaps  xmm0, xmm8
subss   xmm0, xmm6
mulss   xmm0, cs:dword_180496C48
addss   xmm0, xmm8
jmp     short loc_180409A91
movss   xmm1, cs:flt_18048F4C0; Y
movaps  xmm0, xmm6; X
call    powf
movss   dword ptr [rdi+0B980h], xmm0
movaps  xmm0, xmm6
subss   xmm0, xmm8
maxss   xmm0, xmm13; X
call    cs:log1pf; api-ms-win-crt-math-l1-1-0
mulss   xmm0, cs:dword_1804423AC
xorps   xmm1, xmm1
xor     eax, eax
movups  [rbp+700h+var_688], xmm1
movups  [rbp+700h+var_678], xmm1
mov     qword ptr [rbp+700h+var_668], rax
mov     [rsp+800h+var_7A0], rax
mov     dword ptr [rsp+800h+var_798], eax
mov     [rsp+800h+var_7C0], rax
xorps   xmm0, cs:xmmword_180439CB0
movss   dword ptr [rsp+800h+var_7B8], xmm0
lea     rax, [rdi+0B984h]
mov     r10, [rdi+1810h]
mov     [rsp+800h+var_7E0], rax
lea     r9, [rbp+700h+var_688]
lea     r8, [rsp+800h+var_7A0]
lea     rdx, [rsp+800h+var_7C0]
mov     rcx, [rdi+0AB88h]
call    r10
mov     [rbp+700h+var_758], 3F800000h
mov     [rbp+700h+var_75C], r12d
movss   xmm0, dword ptr [r15]
movss   xmm1, dword ptr [rdi+0ACA8h]
lea     rcx, [rbp+700h+var_75C]
comiss  xmm13, xmm0
cmovbe  rcx, r15
lea     rax, [rbp+700h+var_758]
comiss  xmm0, xmm8
cmovbe  rax, rcx
movss   xmm3, dword ptr [rax]
subss   xmm3, xmm1
mulss   xmm3, xmm7
addss   xmm3, xmm1
movss   dword ptr [rdi+0ACA8h], xmm3
movups  xmm0, xmmword ptr [rdi+0B978h]
movups  [rbp+700h+var_6B8], xmm0
movups  xmm2, xmmword ptr [rdi+0B988h]
movups  [rbp+700h+var_6A8], xmm2
movsd   xmm0, qword ptr [rdi+0B998h]
movsd   [rbp+700h+var_698], xmm0
mov     eax, [rdi+0B9A0h]
mov     [rbp+700h+var_690], eax
comiss  xmm3, xmm13
jbe     short loc_180409BE7
movaps  xmm1, xmm3
lea     rcx, [rbp+700h+var_710]
call    sub_1804025E0
movups  xmm2, xmmword ptr [rax]
movups  xmm0, xmmword ptr [rax+10h]
movups  [rbp+700h+var_678], xmm0
movups  xmm1, xmmword ptr [rax+20h]
movups  [rbp+700h+var_668], xmm1
movss   xmm3, dword ptr [rbp+700h+var_6B8+8]
mulss   xmm3, xmm2
movss   dword ptr [rbp+700h+var_6B8+8], xmm3
movaps  xmm1, xmm2
shufps  xmm1, xmm2, 55h ; 'U'
movss   xmm0, dword ptr [rbp+700h+var_6A8]
mulss   xmm0, xmm1
movss   dword ptr [rbp+700h+var_6A8], xmm0
shufps  xmm2, xmm2, 0AAh
movss   xmm0, dword ptr [rbp+700h+var_6A8+4]
mulss   xmm0, xmm2
movss   dword ptr [rbp+700h+var_6A8+4], xmm0
jmp     short loc_180409BEC
movss   xmm3, dword ptr [rbp+700h+var_6B8+8]
movss   xmm1, [rbp+700h+var_148]
comiss  xmm8, xmm1
jbe     short loc_180409C34
subss   xmm3, xmm8
mulss   xmm3, xmm1
addss   xmm3, xmm8
movss   dword ptr [rbp+700h+var_6B8+8], xmm3
lea     rax, [rbp+700h+var_6B8+0Ch]
movss   xmm0, dword ptr [rax]
subss   xmm0, xmm8
mulss   xmm0, xmm1
addss   xmm0, xmm8
movss   dword ptr [rax], xmm0
add     rax, 4
lea     rcx, [rbp+700h+var_6A8+8]
cmp     rax, rcx
jnz     short loc_180409C11
movd    eax, xmm6
xchg    eax, [rdi+18A8h]
mov     eax, dword ptr [rbp+700h+var_6B8+8]
xchg    eax, [rdi+18ACh]
mov     eax, dword ptr [rbp+700h+var_6A8+4]
xchg    eax, [rdi+18B0h]
mov     [rbp+700h+var_6E0], r12
mov     [rbp+700h+var_6D8], r12d
mov     [rbp+700h+var_6CC], r12d
mov     [rbp+700h+var_6C0], r12
mov     [rbp+700h+var_6D4], 1
movss   xmm0, [rbp+700h+var_148]
movss   [rbp+700h+var_6D0], xmm0
mov     rax, [rdi+0AC18h]
mov     [rbp+700h+var_6C8], rax
mov     [rsp+800h+var_7B0], 3F800000h
mov     [rsp+800h+var_788], r12d
movss   xmm0, [rbp+700h+var_160]; X
movss   [rbp+700h+var_750], xmm0
call    _fdclass
lea     rdx, [rbp+700h+var_750]
lea     rcx, [rsp+800h+var_788]
test    ax, ax
cmovg   rdx, rcx
movss   xmm0, dword ptr [rdx]
movss   xmm1, dword ptr [rdi+0A1C8h]
lea     rcx, [rsp+800h+var_788]
comiss  xmm13, xmm0
cmovbe  rcx, rdx
lea     rax, [rsp+800h+var_7B0]
comiss  xmm0, xmm8
cmovbe  rax, rcx
movss   xmm11, dword ptr [rax]
subss   xmm11, xmm1
mulss   xmm11, xmm7
addss   xmm11, xmm1
movss   dword ptr [rdi+0A1C8h], xmm11
movss   dword ptr [rdi+1888h], xmm11
movss   xmm0, [rbp+700h+var_154]
movss   dword ptr [rdi+188Ch], xmm0
movzx   eax, [rbp+700h+var_61F]
mov     [rdi+1890h], al
lea     rdx, [rbp+700h+var_6B8]
test    al, al
jz      loc_18040A331
lea     rax, [rdi+0B4ACh]
mov     [rbp+700h+var_720], rax
lea     rax, [rdi+0B6ACh]
mov     [rbp+700h+var_718], rax
lea     rax, [rdi+0A1DCh]
mov     [rsp+800h+var_7C0], rax
lea     rbx, [rdi+0A3DCh]
mov     [rsp+800h+var_7B8], rbx
mov     [rbp+700h+var_730], 2
mov     [rbp+700h+var_72C], 80h
lea     rax, [rbp+700h+var_720]
mov     [rbp+700h+var_728], rax
mov     dword ptr [rbp+700h+var_740], 2
mov     dword ptr [rbp+700h+var_740+4], 80h
lea     rax, [rsp+800h+var_7C0]
mov     [rbp+700h+var_738], rax
mov     rax, [rdi+1808h]
lea     r9, [rbp+700h+var_740]
lea     r8, [rbp+700h+var_730]
mov     rcx, [rdi+0A5E8h]
call    rax
mulss   xmm11, cs:dword_1804898FC
addss   xmm11, cs:dword_1804423BC
mulss   xmm11, cs:flt_180442394
divss   xmm11, cs:dword_1804423E8
movaps  xmm15, xmm9
movss   dword ptr [rsp+800h+var_7A8], xmm12
movaps  xmm14, xmm10
movss   xmm6, [rbp+700h+var_154]
comiss  xmm6, xmm13
jbe     loc_180409E51
mulss   xmm6, cs:dword_180442320
addss   xmm6, xmm12
movaps  xmm2, xmm9
mulss   xmm2, xmm9
movaps  xmm0, xmm6
mulss   xmm0, xmm6
addss   xmm2, xmm0
movaps  xmm1, xmm10
mulss   xmm1, xmm10
addss   xmm2, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm2
ja      short loc_180409E1A
xorps   xmm0, xmm0
sqrtss  xmm0, xmm2
jmp     short loc_180409E22
movaps  xmm0, xmm2; X
call    sqrtf
maxss   xmm0, cs:dword_1804422E4
movaps  xmm1, xmm8
divss   xmm1, xmm0
movaps  xmm15, xmm9
mulss   xmm15, xmm1
movaps  xmm0, xmm1
mulss   xmm0, xmm6
movss   dword ptr [rsp+800h+var_7A8], xmm0
movaps  xmm14, xmm10
mulss   xmm14, xmm1
movaps  xmm6, xmm11
xorps   xmm6, cs:xmmword_180439CB0
movaps  xmm0, xmm6; X
call    sinf
movaps  xmm7, xmm0
movaps  xmm0, xmm6; X
call    cosf
movaps  xmm2, xmm15
mulss   xmm2, xmm0
movaps  xmm1, xmm14
mulss   xmm1, xmm7
subss   xmm2, xmm1
movss   dword ptr [rbp+700h+var_6E0], xmm2
movss   xmm3, dword ptr [rsp+800h+var_7A8]
movss   dword ptr [rbp+700h+var_6E0+4], xmm3
mulss   xmm14, xmm0
mulss   xmm15, xmm7
addss   xmm14, xmm15
movss   [rbp+700h+var_6D8], xmm14
mov     dword ptr [rsp+800h+var_7A0], 1
mov     dword ptr [rsp+800h+var_7A0+4], 80h
lea     rax, [rsp+800h+var_7C0]
mov     [rsp+800h+var_798], rax
lea     r9, [rdi+0B8F0h]
mov     rax, [rdi+17E8h]
lea     r8, [rsp+800h+var_7A0]
lea     rdx, [rbp+700h+var_6E0]
mov     rcx, [rdi+0AC20h]
call    rax
lea     rcx, [rdi+9B28h]; void *
mov     r8d, 200h; Size
mov     rdx, rbx; Src
call    memmove
movss   xmm7, cs:dword_180439B60
movss   xmm0, [rbp+700h+var_154]
comiss  xmm0, xmm13
jbe     loc_180409F86
mulss   xmm0, xmm7
subss   xmm12, xmm0
movaps  xmm6, xmm12
movaps  xmm2, xmm9
mulss   xmm2, xmm9
movaps  xmm0, xmm6
mulss   xmm0, xmm6
addss   xmm2, xmm0
movaps  xmm1, xmm10
mulss   xmm1, xmm10
addss   xmm2, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm2
ja      short loc_180409F50
xorps   xmm0, xmm0
sqrtss  xmm0, xmm2
jmp     short loc_180409F58
movaps  xmm0, xmm2; X
call    sqrtf
maxss   xmm0, cs:dword_1804422E4
movaps  xmm2, xmm8
divss   xmm2, xmm0
movaps  xmm1, xmm2
mulss   xmm1, xmm9
movaps  xmm9, xmm1
movaps  xmm12, xmm2
mulss   xmm12, xmm6
mulss   xmm2, xmm10
movaps  xmm10, xmm2
movaps  xmm0, xmm11; X
call    sinf
movaps  xmm6, xmm0
movaps  xmm0, xmm11; X
call    cosf
movaps  xmm2, xmm9
mulss   xmm2, xmm0
movaps  xmm1, xmm10
mulss   xmm1, xmm6
subss   xmm2, xmm1
movss   dword ptr [rbp+700h+var_6E0], xmm2
movss   dword ptr [rbp+700h+var_6E0+4], xmm12
mulss   xmm10, xmm0
mulss   xmm9, xmm6
addss   xmm10, xmm9
movss   [rbp+700h+var_6D8], xmm10
lea     r9, [rdi+0A150h]
lea     r8, [rdi+0A140h]
mov     rax, [rdi+17E8h]
lea     rdx, [rbp+700h+var_6E0]
mov     rcx, [rdi+18C8h]
call    rax
lea     rax, [rdi+0B0ACh]
mov     ebx, 8
mov     ecx, ebx
nop
movss   xmm0, dword ptr [rax-1384h]
addss   xmm0, dword ptr [rax]
mulss   xmm0, xmm7
movss   dword ptr [rax], xmm0
movss   xmm1, dword ptr [rax-1184h]
addss   xmm1, dword ptr [rax+200h]
mulss   xmm1, xmm7
movss   dword ptr [rax+200h], xmm1
movss   xmm0, dword ptr [rax-1380h]
addss   xmm0, dword ptr [rax+4]
mulss   xmm0, xmm7
movss   dword ptr [rax+4], xmm0
movss   xmm1, dword ptr [rax-1180h]
addss   xmm1, dword ptr [rax+204h]
mulss   xmm1, xmm7
movss   dword ptr [rax+204h], xmm1
movss   xmm0, dword ptr [rax-137Ch]
addss   xmm0, dword ptr [rax+8]
mulss   xmm0, xmm7
movss   dword ptr [rax+8], xmm0
movss   xmm1, dword ptr [rax-117Ch]
addss   xmm1, dword ptr [rax+208h]
mulss   xmm1, xmm7
movss   dword ptr [rax+208h], xmm1
movss   xmm0, dword ptr [rax-1378h]
addss   xmm0, dword ptr [rax+0Ch]
mulss   xmm0, xmm7
movss   dword ptr [rax+0Ch], xmm0
movss   xmm1, dword ptr [rax-1178h]
addss   xmm1, dword ptr [rax+20Ch]
mulss   xmm1, xmm7
movss   dword ptr [rax+20Ch], xmm1
movss   xmm0, dword ptr [rax-1374h]
addss   xmm0, dword ptr [rax+10h]
mulss   xmm0, xmm7
movss   dword ptr [rax+10h], xmm0
movss   xmm1, dword ptr [rax-1174h]
addss   xmm1, dword ptr [rax+210h]
mulss   xmm1, xmm7
movss   dword ptr [rax+210h], xmm1
movss   xmm0, dword ptr [rax-1370h]
addss   xmm0, dword ptr [rax+14h]
mulss   xmm0, xmm7
movss   dword ptr [rax+14h], xmm0
movss   xmm1, dword ptr [rax-1170h]
addss   xmm1, dword ptr [rax+214h]
mulss   xmm1, xmm7
movss   dword ptr [rax+214h], xmm1
movss   xmm0, dword ptr [rax-136Ch]
addss   xmm0, dword ptr [rax+18h]
mulss   xmm0, xmm7
movss   dword ptr [rax+18h], xmm0
movss   xmm1, dword ptr [rax-116Ch]
addss   xmm1, dword ptr [rax+218h]
mulss   xmm1, xmm7
movss   dword ptr [rax+218h], xmm1
movss   xmm0, dword ptr [rax-1368h]
addss   xmm0, dword ptr [rax+1Ch]
mulss   xmm0, xmm7
movss   dword ptr [rax+1Ch], xmm0
movss   xmm1, dword ptr [rax-1168h]
addss   xmm1, dword ptr [rax+21Ch]
mulss   xmm1, xmm7
movss   dword ptr [rax+21Ch], xmm1
movss   xmm0, dword ptr [rax-1364h]
addss   xmm0, dword ptr [rax+20h]
mulss   xmm0, xmm7
movss   dword ptr [rax+20h], xmm0
movss   xmm1, dword ptr [rax-1164h]
addss   xmm1, dword ptr [rax+220h]
mulss   xmm1, xmm7
movss   dword ptr [rax+220h], xmm1
movss   xmm0, dword ptr [rax-1360h]
addss   xmm0, dword ptr [rax+24h]
mulss   xmm0, xmm7
movss   dword ptr [rax+24h], xmm0
movss   xmm1, dword ptr [rax-1160h]
addss   xmm1, dword ptr [rax+224h]
mulss   xmm1, xmm7
movss   dword ptr [rax+224h], xmm1
movss   xmm0, dword ptr [rax-135Ch]
addss   xmm0, dword ptr [rax+28h]
mulss   xmm0, xmm7
movss   dword ptr [rax+28h], xmm0
movss   xmm1, dword ptr [rax-115Ch]
addss   xmm1, dword ptr [rax+228h]
mulss   xmm1, xmm7
movss   dword ptr [rax+228h], xmm1
movss   xmm0, dword ptr [rax-1358h]
addss   xmm0, dword ptr [rax+2Ch]
mulss   xmm0, xmm7
movss   dword ptr [rax+2Ch], xmm0
movss   xmm1, dword ptr [rax-1158h]
addss   xmm1, dword ptr [rax+22Ch]
mulss   xmm1, xmm7
movss   dword ptr [rax+22Ch], xmm1
movss   xmm0, dword ptr [rax-1354h]
addss   xmm0, dword ptr [rax+30h]
mulss   xmm0, xmm7
movss   dword ptr [rax+30h], xmm0
movss   xmm1, dword ptr [rax-1154h]
addss   xmm1, dword ptr [rax+230h]
mulss   xmm1, xmm7
movss   dword ptr [rax+230h], xmm1
movss   xmm0, dword ptr [rax-1350h]
addss   xmm0, dword ptr [rax+34h]
mulss   xmm0, xmm7
movss   dword ptr [rax+34h], xmm0
movss   xmm1, dword ptr [rax-1150h]
addss   xmm1, dword ptr [rax+234h]
mulss   xmm1, xmm7
movss   dword ptr [rax+234h], xmm1
movss   xmm0, dword ptr [rax-134Ch]
addss   xmm0, dword ptr [rax+38h]
mulss   xmm0, xmm7
movss   dword ptr [rax+38h], xmm0
movss   xmm1, dword ptr [rax-114Ch]
addss   xmm1, dword ptr [rax+238h]
mulss   xmm1, xmm7
movss   dword ptr [rax+238h], xmm1
movss   xmm0, dword ptr [rax-1348h]
addss   xmm0, dword ptr [rax+3Ch]
mulss   xmm0, xmm7
movss   dword ptr [rax+3Ch], xmm0
movss   xmm1, dword ptr [rax-1148h]
addss   xmm1, dword ptr [rax+23Ch]
mulss   xmm1, xmm7
movss   dword ptr [rax+23Ch], xmm1
add     rax, 40h ; '@'
sub     rcx, 1
jnz     loc_18040A000
jmp     loc_18040A418
lea     r8, [rdi+0B8E0h]
mov     rax, [rdi+1808h]
lea     r9, [rdi+0B8C0h]
mov     rcx, [rdi+0AC28h]
call    rax
movss   dword ptr [rbp+700h+var_6E0], xmm9
movss   dword ptr [rbp+700h+var_6E0+4], xmm12
movss   [rbp+700h+var_6D8], xmm10
lea     r9, [rdi+0B8F0h]
mov     rax, [rdi+17E8h]
lea     r8, [rdi+0B8C0h]
lea     rdx, [rbp+700h+var_6E0]
mov     rcx, [rdi+0AC20h]
call    rax
lea     rax, [rdi+0B2ACh]
mov     ebx, 8
mov     ecx, ebx
movaps  xmm2, cs:xmmword_18046CDE0
nop     dword ptr [rax+rax+00000000h]
movups  xmm0, xmmword ptr [rax-200h]
mulps   xmm0, xmm2
movups  xmm1, xmmword ptr [rax]
mulps   xmm1, xmm2
movups  xmmword ptr [rax-200h], xmm0
movups  xmmword ptr [rax], xmm1
movups  xmm0, xmmword ptr [rax-1F0h]
mulps   xmm0, xmm2
movups  xmm1, xmmword ptr [rax+10h]
mulps   xmm1, xmm2
movups  xmmword ptr [rax-1F0h], xmm0
movups  xmmword ptr [rax+10h], xmm1
movups  xmm0, xmmword ptr [rax-1E0h]
mulps   xmm0, xmm2
movups  xmm1, xmmword ptr [rax+20h]
mulps   xmm1, xmm2
movups  xmmword ptr [rax-1E0h], xmm0
movups  xmmword ptr [rax+20h], xmm1
movups  xmm0, xmmword ptr [rax-1D0h]
mulps   xmm0, xmm2
movups  xmm1, xmmword ptr [rax+30h]
mulps   xmm1, xmm2
movups  xmmword ptr [rax-1D0h], xmm0
movups  xmmword ptr [rax+30h], xmm1
lea     rax, [rax+40h]
sub     rcx, 1
jnz     short loc_18040A3A0
lea     r8, [rdi+0B2ACh]
lea     rdx, [rdi+0B0ACh]
lea     rcx, [rdi+0AC68h]
movss   xmm0, dword ptr [rdi+0ACA8h]
movss   dword ptr [rsp+800h+var_7E0], xmm0
mov     r9d, 80h
call    sub_180408B30
movss   xmm0, [rbp+700h+var_150]
comiss  xmm0, xmm13
ja      short loc_18040A4B6
cmp     [rbp+700h+var_610], 2
jnz     short loc_18040A46C
cmp     [rbp+700h+var_5C8], r12b
jz      short loc_18040A46C
movaps  xmm0, xmm8
jmp     short loc_18040A4B6
movss   xmm2, dword ptr [rbp+700h+var_61C+4]
mulss   xmm2, xmm2
movss   xmm0, dword ptr [rbp+700h+var_61C]
mulss   xmm0, xmm0
addss   xmm2, xmm0
movss   xmm1, [rbp+700h+var_614]
mulss   xmm1, xmm1
addss   xmm2, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm2
ja      short loc_18040A4A9
xorps   xmm0, xmm0
sqrtss  xmm0, xmm2
jmp     short loc_18040A4B1
movaps  xmm0, xmm2; X
call    sqrtf
maxss   xmm0, xmm8; X
ucomiss xmm0, dword ptr [rdi+0B970h]
jp      short loc_18040A4C1
jz      short loc_18040A4EE
movss   dword ptr [rdi+0B970h], xmm0
movss   xmm1, cs:flt_18049AC34; Y
call    powf
mulss   xmm0, cs:dword_180788B24
minss   xmm0, cs:dword_1804423A0
movss   dword ptr [rdi+0B974h], xmm0
cmp     [rbp+700h+var_61E], r12b
jz      short loc_18040A501
movss   xmm0, dword ptr [rdi+0B974h]
jmp     short loc_18040A505
movaps  xmm0, xmm8
lea     rax, [rdi+0B0ACh]
mov     ecx, 10h
xorps   xmm2, xmm2
cvtss2sd xmm2, xmm0
movss   xmm3, dword ptr [rdi+0B95Ch]
cvtps2pd xmm3, xmm3
nop     dword ptr [rax+00h]
nop     word ptr [rax+rax+00000000h]
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax], xmm0
movss   xmm0, dword ptr [rax+200h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+200h], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A594
mov     [rax+200h], r12d
mov     [rax], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+4]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+4], xmm0
movss   xmm0, dword ptr [rax+204h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+204h], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A5FB
mov     [rax+204h], r12d
mov     [rax+4], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+8]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+8], xmm0
movss   xmm0, dword ptr [rax+208h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+208h], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A662
mov     [rax+208h], r12d
mov     [rax+8], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+0Ch]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+0Ch], xmm0
movss   xmm0, dword ptr [rax+20Ch]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+20Ch], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A6C9
mov     [rax+20Ch], r12d
mov     [rax+0Ch], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+10h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+10h], xmm0
movss   xmm0, dword ptr [rax+210h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+210h], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A730
mov     [rax+210h], r12d
mov     [rax+10h], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+14h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+14h], xmm0
movss   xmm0, dword ptr [rax+214h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+214h], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A797
mov     [rax+214h], r12d
mov     [rax+14h], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+18h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+18h], xmm0
movss   xmm0, dword ptr [rax+218h]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+218h], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A7FE
mov     [rax+218h], r12d
mov     [rax+18h], r12d
movsd   xmm0, qword ptr [rdi+0A1C0h]
movaps  xmm1, xmm2
subsd   xmm1, xmm0
mulsd   xmm1, xmm3
addsd   xmm1, xmm0
movsd   qword ptr [rdi+0A1C0h], xmm1
movss   xmm0, dword ptr [rax+1Ch]
cvtps2pd xmm0, xmm0
mulsd   xmm0, xmm1
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+1Ch], xmm0
movss   xmm0, dword ptr [rax+21Ch]
cvtps2pd xmm0, xmm0
mulsd   xmm0, qword ptr [rdi+0A1C0h]
cvtpd2ps xmm0, xmm0
movss   dword ptr [rax+21Ch], xmm0
cmp     [rdi+0AB6Ch], r12b
jnz     short loc_18040A865
mov     [rax+21Ch], r12d
mov     [rax+1Ch], r12d
add     rax, 20h ; ' '
sub     rcx, 1
jnz     loc_18040A530
cmp     [r15+540h], r12d
jnz     loc_18040ACAC
movss   xmm3, [rbp+700h+var_148]
comiss  xmm8, xmm3
jbe     loc_18040ACAC
subss   xmm8, xmm3
lea     rax, [rdi+0B0ACh]
xchg    ax, ax
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+400h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax]
addss   xmm1, xmm0
movss   dword ptr [rax], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+600h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+200h]
addss   xmm2, xmm0
movss   dword ptr [rax+200h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+404h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+4]
addss   xmm1, xmm0
movss   dword ptr [rax+4], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+604h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+204h]
addss   xmm2, xmm0
movss   dword ptr [rax+204h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+408h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+8]
addss   xmm1, xmm0
movss   dword ptr [rax+8], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+608h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+208h]
addss   xmm2, xmm0
movss   dword ptr [rax+208h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+40Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+0Ch]
addss   xmm1, xmm0
movss   dword ptr [rax+0Ch], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+60Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+20Ch]
addss   xmm2, xmm0
movss   dword ptr [rax+20Ch], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+410h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+10h]
addss   xmm1, xmm0
movss   dword ptr [rax+10h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+610h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+210h]
addss   xmm2, xmm0
movss   dword ptr [rax+210h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+414h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+14h]
addss   xmm1, xmm0
movss   dword ptr [rax+14h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+614h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+214h]
addss   xmm2, xmm0
movss   dword ptr [rax+214h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+418h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+18h]
addss   xmm1, xmm0
movss   dword ptr [rax+18h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+618h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+218h]
addss   xmm2, xmm0
movss   dword ptr [rax+218h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+41Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+1Ch]
addss   xmm1, xmm0
movss   dword ptr [rax+1Ch], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+61Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+21Ch]
addss   xmm2, xmm0
movss   dword ptr [rax+21Ch], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+420h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+20h]
addss   xmm1, xmm0
movss   dword ptr [rax+20h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+620h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+220h]
addss   xmm2, xmm0
movss   dword ptr [rax+220h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+424h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+24h]
addss   xmm1, xmm0
movss   dword ptr [rax+24h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+624h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+224h]
addss   xmm2, xmm0
movss   dword ptr [rax+224h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+428h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+28h]
addss   xmm1, xmm0
movss   dword ptr [rax+28h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+628h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+228h]
addss   xmm2, xmm0
movss   dword ptr [rax+228h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+42Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+2Ch]
addss   xmm1, xmm0
movss   dword ptr [rax+2Ch], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+62Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+22Ch]
addss   xmm2, xmm0
movss   dword ptr [rax+22Ch], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+430h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+30h]
addss   xmm1, xmm0
movss   dword ptr [rax+30h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+630h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+230h]
addss   xmm2, xmm0
movss   dword ptr [rax+230h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+434h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+34h]
addss   xmm1, xmm0
movss   dword ptr [rax+34h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+634h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+234h]
addss   xmm2, xmm0
movss   dword ptr [rax+234h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+438h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+38h]
addss   xmm1, xmm0
movss   dword ptr [rax+38h], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+638h]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+238h]
addss   xmm2, xmm0
movss   dword ptr [rax+238h], xmm2
movaps  xmm1, xmm8
mulss   xmm1, dword ptr [rax+43Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+3Ch]
addss   xmm1, xmm0
movss   dword ptr [rax+3Ch], xmm1
movaps  xmm2, xmm8
mulss   xmm2, dword ptr [rax+63Ch]
movaps  xmm0, xmm3
mulss   xmm0, dword ptr [rax+23Ch]
addss   xmm2, xmm0
movss   dword ptr [rax+23Ch], xmm2
add     rax, 40h ; '@'
sub     rbx, 1
jnz     loc_18040A8A0
movsd   xmm0, qword ptr [rdi+0A1C0h]; X
call    log10
mulsd   xmm0, cs:qword_180788B28
cvtsd2ss xmm0, xmm0
movd    eax, xmm0
xchg    eax, [rdi+0A1B4h]
mov     rcx, [rbp+700h+var_D0]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+800h+var_20]
mov     rbx, [r11+40h]
mov     rsi, [r11+48h]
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
pop     r12
pop     rdi
pop     rbp
retn
