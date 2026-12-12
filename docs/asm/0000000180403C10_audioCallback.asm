; audioCallback
; addr 0x180403c10 - 0x180404998  (3464 bytes)
; IDA 9.4 导出

mov     rax, rsp
mov     [rax+20h], rbx
push    rbp
push    rsi
push    rdi
push    r12
push    r13
push    r14
push    r15
lea     rbp, [rax-618h]
sub     rsp, 6E0h
movaps  xmmword ptr [rax-48h], xmm6
movaps  xmmword ptr [rax-58h], xmm7
movaps  xmmword ptr [rax-68h], xmm8
movaps  xmmword ptr [rax-78h], xmm9
movaps  xmmword ptr [rax-88h], xmm10
movaps  xmmword ptr [rax-98h], xmm11
movaps  xmmword ptr [rax-0B8h], xmm13
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+610h+var_E0], rax
mov     rax, gs:58h
mov     esi, r9d
mov     r13, [rbp+610h+Src]
mov     rdi, rcx
mov     [rsp+710h+var_6A8], r9d
mov     r14, r8
mov     r9d, cs:TlsIndex
mov     r15, rdx
mov     ecx, 1210h
mov     rax, [rax+r9*8]
xor     r9d, r9d
mov     [rbp+610h+var_680], rax
movzx   ebx, byte ptr [rax+rcx]
mov     byte ptr [rax+rcx], 1
movzx   eax, byte ptr [rdi+0B900h]
nop
mov     byte ptr [rsp+710h+var_6D0+2], bl
mov     byte ptr [rsp+710h+var_6D0], al
test    al, al
jz      short loc_180403D2D
mov     edx, [r13+4]
cmp     edx, [rdi+0AC10h]
jz      short loc_180403D2D
test    edx, edx
mov     [rsp+710h+var_6B8], edx
lea     rax, [rsp+710h+var_6B8]
mov     [rsp+710h+var_6C8], 2
lea     rcx, [rsp+710h+var_6C4]
mov     [rsp+710h+var_6C4], r9d
cmovns  rcx, rax
cmp     edx, 2
lea     rax, [rsp+710h+var_6C8]
cmovle  rax, rcx
movsxd  rax, dword ptr [rax]
movzx   ecx, byte ptr [rax+rdi+0AB90h]
nop
test    cl, cl
jz      short loc_180403D2D
cmp     [rdi+0AC4Ch], r9b
jnz     short loc_180403D24
mov     eax, [rdi+0AC50h]
mov     [rdi+0AC48h], eax
mov     byte ptr [rdi+0AC4Ch], 1
mov     word ptr [rdi+0B9C8h], 101h
movzx   r12d, byte ptr [rdi]
mov     byte ptr [rsp+710h+var_6D0+1], r12b
test    r12b, r12b
jz      loc_180403EF7
cmp     [rdi+1818h], r9b
jnz     loc_180403EF7
mov     rcx, rdi
call    sub_1804058E0
lea     rax, [rdi+8]
lea     rsi, [rax+2A0h]
cmp     rax, rsi
jz      short loc_180403D9F
lea     rdx, [rdi+78h]
nop     dword ptr [rax+rax+00000000h]
lea     rax, [rdx-70h]
mov     r8, rdx
cmp     rax, rdx
jz      short loc_180403D96
lea     rcx, [rdx-48h]
xor     eax, eax
mov     [rcx+8], rax
mov     [rcx], rax
lea     rcx, [rcx+38h]
lea     rax, [rcx-28h]
cmp     rax, rdx
jnz     short loc_180403D80
add     rdx, 70h ; 'p'
cmp     r8, rsi
jnz     short loc_180403D70
xor     edx, edx; Val
lea     rcx, [rbp+610h+var_660]; void *
mov     r8d, 2D0h; Size
call    memset
lea     rax, [rbp+610h+var_660]
mov     ecx, 5
nop     dword ptr [rax+00000000h]
lea     rsi, [rsi+80h]
movups  xmm0, xmmword ptr [rax]
movups  xmm1, xmmword ptr [rax+10h]
lea     rax, [rax+80h]
movups  xmmword ptr [rsi-80h], xmm0
movups  xmm0, xmmword ptr [rax-60h]
movups  xmmword ptr [rsi-70h], xmm1
movups  xmm1, xmmword ptr [rax-50h]
movups  xmmword ptr [rsi-60h], xmm0
movups  xmm0, xmmword ptr [rax-40h]
movups  xmmword ptr [rsi-50h], xmm1
movups  xmm1, xmmword ptr [rax-30h]
movups  xmmword ptr [rsi-40h], xmm0
movups  xmm0, xmmword ptr [rax-20h]
movups  xmmword ptr [rsi-30h], xmm1
movups  xmm1, xmmword ptr [rax-10h]
movups  xmmword ptr [rsi-20h], xmm0
movups  xmmword ptr [rsi-10h], xmm1
sub     rcx, 1
jnz     short loc_180403DC0
movups  xmm0, xmmword ptr [rax]
xor     r9d, r9d
lea     rcx, [rdi+744h]
movups  xmm1, xmmword ptr [rax+10h]
lea     r8, [rcx+0Ch]
mov     [rdi+730h], r9
movups  xmmword ptr [rsi], xmm0
mov     [rdi+728h], r9
mov     edx, 0C2C80000h
movups  xmm0, xmmword ptr [rax+20h]
mov     [rdi+73Ch], r9d
movups  xmmword ptr [rsi+10h], xmm1
movups  xmm1, xmmword ptr [rax+30h]
movups  xmmword ptr [rsi+20h], xmm0
movups  xmm0, xmmword ptr [rax+40h]
xor     eax, eax
mov     [rbp+610h+var_668], rax
movups  xmmword ptr [rsi+30h], xmm1
xorps   xmm1, xmm1
movups  xmmword ptr [rdi+5A8h], xmm1
movups  xmmword ptr [rdi+5B8h], xmm1
movups  xmmword ptr [rdi+5C8h], xmm1
movups  xmmword ptr [rdi+5D8h], xmm1
movups  xmmword ptr [rdi+5E8h], xmm1
movups  xmmword ptr [rsi+40h], xmm0
movsd   xmm0, [rbp+610h+var_668]
mov     [rbp+610h+var_668], rax
movups  xmmword ptr [rdi+5F8h], xmm1
movups  xmmword ptr [rdi+578h], xmm1
movsd   qword ptr [rdi+588h], xmm0
movsd   xmm0, [rbp+610h+var_668]
movups  xmmword ptr [rdi+608h], xmm1
movups  xmmword ptr [rdi+590h], xmm1
movsd   qword ptr [rdi+5A0h], xmm0
movups  xmmword ptr [rdi+618h], xmm1
xchg    al, [rdi+740h]
cmp     rcx, r8
jz      short loc_180403EED
nop     dword ptr [rax+00000000h]
mov     eax, edx
xchg    eax, [rcx]
add     rcx, 4
cmp     rcx, r8
jnz     short loc_180403EE0
xchg    edx, [rdi+750h]
mov     esi, [rsp+710h+var_6A8]
mov     [rdi+1818h], r12b
cmp     byte ptr [r13+2Ah], 0
jnz     short loc_180403F0C
mov     [rdi+0AC54h], r9d
cmp     byte ptr [r13+30h], 0
xorps   xmm10, xmm10
xorps   xmm11, xmm11
movss   [rsp+710h+var_6B0], xmm10
movss   [rsp+710h+var_6B8], xmm11
jz      short loc_180403F33
movss   xmm7, cs:flt_180449CA0
jmp     short loc_180403F36
xorps   xmm7, xmm7
movss   xmm6, dword ptr [r13+1Ch]
movss   xmm8, cs:dword_180449CD4
movaps  xmm0, xmm6; X
movss   [rsp+710h+var_69C], xmm7
mov     [rsp+710h+var_6A4], 0C1C00000h
call    _fdclass
test    ax, ax
jle     short loc_180403F63
xorps   xmm6, xmm6
comiss  xmm8, xmm6
lea     rax, [rsp+710h+var_6A0]
lea     rcx, [rsp+710h+var_6A4]
movss   [rsp+710h+var_6A0], xmm6
cmovbe  rcx, rax
lea     rax, [rsp+710h+var_69C]
comiss  xmm6, xmm7
cmovbe  rax, rcx
cmp     byte ptr [r13+24h], 0
movss   xmm1, dword ptr [rax]
jnz     short loc_180403FC2
ucomiss xmm1, dword ptr [rdi+0B964h]
jp      short loc_180403F9D
jz      short loc_180403FC2
movss   xmm0, cs:flt_180439BA4; X
movss   dword ptr [rdi+0B964h], xmm1
divss   xmm1, cs:dword_180449CA4; Y
call    powf
movss   dword ptr [rdi+0B968h], xmm0
cmp     byte ptr [r13+24h], 0
lea     r12, [rdi+0AC50h]
movss   xmm13, cs:dword_18042DDB4
jz      short loc_180403FE8
movss   [rsp+710h+var_6C8], xmm10
movss   xmm7, dword ptr [r12]
jmp     short loc_180404045
movss   xmm7, dword ptr [rdi+0B968h]
movss   xmm6, dword ptr [r13+14h]
movaps  xmm0, xmm6; X
mov     [rsp+710h+var_6CC], 3F800000h
mov     [rsp+710h+var_6C4], 0
call    _fdclass
test    ax, ax
jle     short loc_180404016
xorps   xmm6, xmm6
comiss  xmm10, xmm6
lea     rax, [rsp+710h+var_6C8]
lea     rcx, [rsp+710h+var_6C4]
movss   [rsp+710h+var_6C8], xmm6
cmovbe  rcx, rax
lea     rax, [rsp+710h+var_6CC]
comiss  xmm6, xmm13
cmovbe  rax, rcx
movss   xmm0, dword ptr [rax]
movss   [rsp+710h+var_6C8], xmm0
movss   xmm9, dword ptr [rdi+0B960h]
movss   [rbp+610h+var_688], xmm9
mov     [rsp+710h+var_6CC], 0
test    esi, esi
jle     loc_180404928
movdqa  xmm8, cs:xmmword_18042DF50
sub     r15, r14
mov     ebx, [rsp+710h+var_6CC]
movaps  [rsp+710h+var_A8+8], xmm12
movaps  [rsp+710h+var_C8+8], xmm14
movaps  [rsp+710h+var_D8+8], xmm15
nop
movss   xmm15, dword ptr [r14+r15]
movaps  xmm0, xmm15; X
movss   [rsp+710h+var_6C4], xmm7
call    _fdclass
test    ax, ax
jle     short loc_1804040AE
movaps  xmm15, xmm10
cmp     [rbp+610h+arg_20], 0
jz      short loc_1804040BD
movaps  xmm14, xmm15
jmp     short loc_1804040D4
movss   xmm14, dword ptr [r14]
movaps  xmm0, xmm14; X
call    _fdclass
test    ax, ax
jle     short loc_1804040D4
movaps  xmm14, xmm10
movsxd  rcx, dword ptr [rdi+0B9C0h]
lea     rdx, [rsp+710h+var_6C0]
movss   xmm4, [rsp+710h+var_6C8]
lea     rax, [rsp+710h+var_6CC]
movaps  xmm1, xmm14
movaps  xmm0, xmm15
andps   xmm0, xmm8
andps   xmm1, xmm8
movss   xmm12, dword ptr [rdi+rcx*4+0B4ACh]
movss   xmm11, dword ptr [rdi+rcx*4+0B6ACh]
comiss  xmm1, xmm0
movss   dword ptr [rdi+rcx*4+0B4ACh], xmm15
movss   [rsp+710h+var_6CC], xmm1
movaps  xmm1, xmm15
mulss   xmm1, cs:dword_18042DDB0
cmovbe  rax, rdx
movss   [rsp+710h+var_6C0], xmm0
movss   xmm0, dword ptr [rax]
maxss   xmm0, [rsp+710h+var_6B0]
movsxd  rax, dword ptr [rdi+0B9C0h]
movss   dword ptr [rdi+rax*4+0B6ACh], xmm14
movsxd  rax, dword ptr [rdi+0B9C0h]
movss   [rsp+710h+var_6B0], xmm0
movaps  xmm0, xmm14
mulss   xmm0, cs:dword_18042DDB0
addss   xmm1, xmm0
movss   dword ptr [rdi+rax*4+0ACACh], xmm1
movss   xmm0, dword ptr [rdi+0B9A4h]
movzx   edx, byte ptr [rdi+0B9C9h]
subss   xmm4, xmm0
movss   xmm1, dword ptr [rdi+0B9B8h]
mulss   xmm4, dword ptr [rdi+0B9ACh]
addss   xmm4, xmm0
movss   dword ptr [rdi+0B9A4h], xmm4
test    dl, dl
jz      short loc_1804041B8
subss   xmm1, xmm9
maxss   xmm1, xmm10
jmp     short loc_1804041C2
addss   xmm1, xmm9
minss   xmm1, xmm13
movzx   eax, byte ptr [rdi+0B9C8h]
movss   dword ptr [rdi+0B9B8h], xmm1
movzx   ecx, al
test    al, al
jz      short loc_1804041F0
test    dl, dl
jnz     short loc_1804041F0
comiss  xmm1, xmm13
jb      short loc_1804041F0
mov     [rdi+0B9C8h], dl
xor     cl, cl
mov     [rdi+0AC4Ch], dl
cmp     byte ptr [rdi+0AC4Ch], 0
jz      short loc_180404203
movss   xmm3, dword ptr [rdi+0AC48h]
jmp     short loc_180404207
movaps  xmm3, xmm13
test    cl, cl
jz      short loc_18040422A
movaps  xmm2, xmm13
subss   xmm2, xmm1
movaps  xmm0, xmm2
mulss   xmm2, xmm11
mulss   xmm0, xmm12
mulss   xmm2, xmm3
mulss   xmm0, xmm3
jmp     short loc_180404232
movaps  xmm0, xmm10
movaps  xmm2, xmm10
cmp     byte ptr [rsp+710h+var_6D0], 0
jz      short loc_1804042A9
movsxd  rax, dword ptr [rdi+0B9C0h]
movss   [rsp+710h+var_6C4], xmm7
mulss   xmm1, dword ptr [rdi+rax*4+0B0ACh]
addss   xmm1, xmm0
movaps  xmm0, xmm13
subss   xmm0, xmm4
mulss   xmm1, xmm4
mulss   xmm0, xmm12
addss   xmm1, xmm0
movaps  xmm0, xmm13
movss   dword ptr [r14+r15], xmm1
movss   xmm1, dword ptr [rdi+0B9A4h]
movsxd  rax, dword ptr [rdi+0B9C0h]
subss   xmm0, xmm1
movss   xmm3, dword ptr [rdi+rax*4+0B2ACh]
mulss   xmm3, dword ptr [rdi+0B9B8h]
mulss   xmm0, xmm11
addss   xmm3, xmm2
mulss   xmm3, xmm1
addss   xmm3, xmm0
jmp     short loc_1804042B3
movss   dword ptr [r14+r15], xmm12
movaps  xmm3, xmm11
movss   dword ptr [r14], xmm3
movaps  xmm1, xmm7
movss   xmm0, dword ptr [rdi+0AB78h]
subss   xmm1, xmm0
mulss   xmm1, dword ptr [rdi+0B9ACh]
addss   xmm1, xmm0
movss   dword ptr [rdi+0AB78h], xmm1
mulss   xmm1, dword ptr [r14+r15]
movss   dword ptr [r14+r15], xmm1
movss   xmm0, dword ptr [rdi+0AB78h]
mulss   xmm0, dword ptr [r14]
movss   dword ptr [r14], xmm0
cmp     byte ptr [r13+30h], 0
jz      loc_1804043C8
cmp     byte ptr [r13+24h], 0
jnz     loc_1804043C8
movss   xmm7, dword ptr [r14+r15]
movaps  xmm0, xmm7; X
call    _fdclass
test    ax, ax
jle     short loc_180404326
movaps  xmm7, xmm10
movss   xmm9, cs:dword_180445B64
movaps  xmm0, xmm7
andps   xmm0, xmm8
comiss  xmm9, xmm0
jnb     short loc_18040436B
subss   xmm0, xmm9
movaps  xmm6, xmm7
divss   xmm0, cs:dword_180439B50; X
call    tanhf
mulss   xmm0, cs:dword_180439B50
addss   xmm0, xmm9
movaps  xmm7, xmm0
xorps   xmm7, xmm6
andps   xmm7, xmm8
xorps   xmm7, xmm6
movss   dword ptr [r14+r15], xmm7
movss   xmm7, dword ptr [r14]
movaps  xmm0, xmm7; X
call    _fdclass
test    ax, ax
jle     short loc_180404387
movaps  xmm7, xmm10
movaps  xmm0, xmm7
andps   xmm0, xmm8
comiss  xmm9, xmm0
jnb     short loc_1804043C3
subss   xmm0, xmm9
movaps  xmm6, xmm7
divss   xmm0, cs:dword_180439B50; X
call    tanhf
mulss   xmm0, cs:dword_180439B50
addss   xmm0, xmm9
movaps  xmm7, xmm0
xorps   xmm7, xmm6
andps   xmm7, xmm8
xorps   xmm7, xmm6
movss   dword ptr [r14], xmm7
movsd   xmm6, cs:qword_18042DDB8
cvtps2pd xmm0, xmm11
cvtps2pd xmm3, xmm12
mulsd   xmm0, xmm0
mulsd   xmm3, xmm3
addsd   xmm3, xmm0
mulsd   xmm3, xmm6
addsd   xmm3, qword ptr [rdi+0AC38h]
movsd   qword ptr [rdi+0AC38h], xmm3
cmp     byte ptr [r13+24h], 0
jz      short loc_180404450
movss   xmm4, dword ptr [r13+14h]
movaps  xmm2, xmm13
movsxd  rax, dword ptr [rdi+0B9C0h]
subss   xmm2, xmm4
movss   xmm1, dword ptr [rdi+0B968h]
movaps  xmm5, xmm4
mulss   xmm5, dword ptr [rdi+rax*4+0B0ACh]
mulss   xmm4, dword ptr [rdi+rax*4+0B2ACh]
movaps  xmm0, xmm2
mulss   xmm0, xmm12
mulss   xmm2, xmm11
addss   xmm5, xmm0
addss   xmm4, xmm2
mulss   xmm5, xmm1
mulss   xmm4, xmm1
jmp     short loc_18040445B
movss   xmm5, dword ptr [r14+r15]
movss   xmm4, dword ptr [r14]
mov     esi, [rdi+0AC60h]
inc     esi
mov     [rdi+0AC60h], esi
cvtps2pd xmm0, xmm4
cvtps2pd xmm1, xmm5
mulsd   xmm0, xmm0
mulsd   xmm1, xmm1
addsd   xmm1, xmm0
mulsd   xmm1, xmm6
addsd   xmm1, qword ptr [rdi+0AC40h]
movsd   qword ptr [rdi+0AC40h], xmm1
cmp     esi, 80h
jl      loc_18040457C
comisd  xmm3, cs:qword_180439B58
jbe     loc_180404564
comisd  xmm1, cs:qword_180496C20
jbe     loc_180404564
divsd   xmm1, xmm3
mov     [rsp+710h+var_6AC], 42000000h
mov     [rsp+710h+var_6C0], 3A83126Fh
xorps   xmm0, xmm0
ucomisd xmm0, xmm1
ja      short loc_1804044DA
sqrtpd  xmm0, xmm1
jmp     short loc_1804044E2
movaps  xmm0, xmm1; X
call    sqrt
movsd   xmm1, qword ptr [rdi+0B940h]
xorps   xmm6, xmm6
mulsd   xmm1, cs:qword_180439B78
neg     esi
cvtsd2ss xmm6, xmm0
movd    xmm0, esi
cvtdq2pd xmm0, xmm0
movss   [rsp+710h+var_6CC], xmm6
divsd   xmm0, xmm1; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
xorps   xmm0, cs:xmmword_18042F5A0
lea     rax, [rsp+710h+var_6CC]
xorps   xmm1, xmm1
lea     rcx, [rsp+710h+var_6C0]
cvtsd2ss xmm1, xmm0
movss   xmm0, cs:dword_18042DD98
comiss  xmm0, xmm6
cmovbe  rcx, rax
lea     rax, [rsp+710h+var_6AC]
comiss  xmm6, cs:dword_1804423CC
cmovbe  rax, rcx
movss   xmm0, dword ptr [rax]
subss   xmm0, dword ptr [r12]
mulss   xmm0, xmm1
addss   xmm0, dword ptr [r12]
movss   dword ptr [r12], xmm0
xor     esi, esi
mov     [rdi+0AC40h], rsi
mov     [rdi+0AC38h], rsi
mov     [rdi+0AC60h], esi
jmp     short loc_18040457E
xor     esi, esi
cmp     byte ptr [r13+2Ah], 0
movss   xmm0, dword ptr [r12]
movss   xmm8, dword ptr [r14+r15]
movaps  xmm2, xmm0
movss   xmm9, dword ptr [r14]
mulss   xmm2, xmm12
mulss   xmm0, xmm11
subss   xmm8, xmm2
subss   xmm9, xmm0
jz      short loc_1804045BA
cmp     byte ptr [r13+28h], 0
jz      short loc_1804045BA
movaps  xmm1, xmm13
jmp     short loc_1804045BE
movaps  xmm1, xmm10
movss   xmm7, dword ptr [rdi+0AC54h]
lea     rcx, [rdi+0AC5Ch]
movss   xmm3, dword ptr [rcx]
subss   xmm1, xmm7
movss   xmm4, dword ptr cs:xmmword_180439CB0
lea     rax, [rsp+710h+var_698]
movaps  xmm0, xmm3
lea     rdx, [rsp+710h+var_694]
xorps   xmm0, xmm4
movss   [rsp+710h+var_698], xmm0
comiss  xmm0, xmm1
movss   [rsp+710h+var_694], xmm1
cmovbe  rax, rdx
comiss  xmm1, xmm3
cmova   rax, rcx
addss   xmm7, dword ptr [rax]
comiss  xmm7, xmm10
movss   dword ptr [rdi+0AC54h], xmm7
jbe     short loc_180404674
movaps  xmm0, xmm2
call    sub_1804049A0
subss   xmm0, dword ptr [r14+r15]
mulss   xmm0, xmm7
addss   xmm0, dword ptr [r14+r15]
movss   dword ptr [r14+r15], xmm0
movaps  xmm0, xmm11
mulss   xmm0, dword ptr [r12]
call    sub_1804049A0
subss   xmm0, dword ptr [r14]
movss   xmm4, dword ptr cs:xmmword_180439CB0
lea     rcx, [rdi+0AC5Ch]
mulss   xmm0, dword ptr [rdi+0AC54h]
addss   xmm0, dword ptr [r14]
movss   dword ptr [r14], xmm0
movss   xmm3, dword ptr [rdi+0AC5Ch]
cmp     byte ptr [r13+2Ah], 0
jz      short loc_180404688
cmp     byte ptr [r13+29h], 0
jz      short loc_180404688
movaps  xmm2, xmm13
jmp     short loc_18040468C
movaps  xmm2, xmm10
movss   xmm1, dword ptr [rdi+0AC58h]
lea     rax, [rbp+610h+var_690]
subss   xmm2, xmm1
movaps  xmm0, xmm3
xorps   xmm0, xmm4
lea     rdx, [rbp+610h+var_68C]
movss   [rbp+610h+var_690], xmm0
comiss  xmm0, xmm2
movss   [rbp+610h+var_68C], xmm2
cmovbe  rax, rdx
comiss  xmm2, xmm3
cmova   rax, rcx
addss   xmm1, dword ptr [rax]
comiss  xmm1, xmm10
movss   dword ptr [rdi+0AC58h], xmm1
jbe     short loc_180404709
movss   xmm0, dword ptr [r14+r15]
mulss   xmm1, xmm12
mulss   xmm1, dword ptr [r12]
subss   xmm0, xmm1
movss   dword ptr [r14+r15], xmm0
mulss   xmm11, dword ptr [rdi+0AC58h]
movss   xmm0, dword ptr [r14]
mulss   xmm11, dword ptr [r12]
subss   xmm0, xmm11
movss   dword ptr [r14], xmm0
cmp     byte ptr [r13+27h], 0
movss   xmm5, dword ptr [r14+r15]
movss   xmm6, dword ptr [r14]
movss   xmm0, dword ptr [rdi+18C4h]
jz      short loc_180404729
movaps  xmm1, xmm13
jmp     short loc_18040472D
movaps  xmm1, xmm10
movaps  xmm4, xmm1
subss   xmm4, xmm0
mulss   xmm4, dword ptr [rdi+0B9ACh]
addss   xmm4, xmm0
ucomiss xmm4, xmm0
movss   dword ptr [rdi+18C4h], xmm4
jp      short loc_18040474F
jz      short loc_18040476A
movss   xmm2, cs:dword_18046CD54
movaps  xmm0, xmm4
subss   xmm0, xmm1
andps   xmm0, cs:xmmword_18042DF50
comiss  xmm2, xmm0
jbe     short loc_180404775
movss   dword ptr [rdi+18C4h], xmm1
movaps  xmm4, xmm1
comiss  xmm4, xmm10
jbe     short loc_1804047C9
movss   xmm2, dword ptr [r14+r15]
movss   xmm0, dword ptr [r14]
movaps  xmm3, xmm2
mulss   xmm3, cs:dword_18042DDB0
mulss   xmm0, cs:dword_18042DDB0
addss   xmm3, xmm0
movaps  xmm1, xmm3
subss   xmm1, xmm2
mulss   xmm1, xmm4
addss   xmm1, xmm2
movss   dword ptr [r14+r15], xmm1
subss   xmm3, dword ptr [r14]
mulss   xmm3, dword ptr [rdi+18C4h]
addss   xmm3, dword ptr [r14]
movss   dword ptr [r14], xmm3
cmp     byte ptr [rsp+710h+var_6D0+1], 0
jz      short loc_18040482A
movss   xmm3, dword ptr [r14]
movaps  xmm1, xmm15
movss   xmm2, dword ptr [r14+r15]
mov     rcx, rdi
movss   [rsp+710h+var_6E0], xmm14
movss   [rsp+710h+var_6E8], xmm6
movss   [rsp+710h+var_6F0], xmm5
call    sub_180404A40
movss   xmm0, dword ptr [r14]
lea     rcx, [rdi+8]
movss   xmm3, dword ptr [r14+r15]
movaps  xmm2, xmm14
movss   [rsp+710h+var_6E0], xmm9
movaps  xmm1, xmm15
movss   [rsp+710h+var_6E8], xmm8
movss   [rsp+710h+var_6F0], xmm0
call    sub_180404D50
movss   xmm1, dword ptr [r14]
lea     rax, [rsp+710h+var_6AC]
movdqa  xmm8, cs:xmmword_18042DF50
lea     rcx, [rsp+710h+var_6C0]
movss   xmm0, dword ptr [r14+r15]
andps   xmm1, xmm8
andps   xmm0, xmm8
movss   [rsp+710h+var_6AC], xmm1
comiss  xmm1, xmm0
movss   [rsp+710h+var_6C0], xmm0
cmovbe  rax, rcx
inc     dword ptr [rdi+0B9C0h]
cmp     dword ptr [rdi+0B9C0h], 80h
movss   xmm0, dword ptr [rax]
maxss   xmm0, [rsp+710h+var_6B8]
movss   [rsp+710h+var_6B8], xmm0
movaps  xmm11, xmm0
jnz     short loc_1804048EC
cmp     byte ptr [rsp+710h+var_6D0], 0
mov     [rdi+0B9C0h], esi
jz      short loc_1804048EC
lea     rcx, [rbp+610h+var_660]; void *
mov     rdx, r13; Src
mov     r8d, 578h; Size
call    memcpy
cmp     [rbp+610h+var_12F], 0
jz      short loc_1804048E0
movsd   xmm0, [rbp+610h+var_128]
lea     eax, [rbx+1]
movd    xmm1, eax
cvtdq2pd xmm1, xmm1
subsd   xmm1, cs:qword_180486F60
divsd   xmm1, qword ptr [rdi+0B940h]
addsd   xmm0, xmm1
movsd   [rbp+610h+var_128], xmm0
lea     rdx, [rbp+610h+var_660]
mov     rcx, rdi
call    sub_180409100
movss   xmm7, [rsp+710h+var_6C4]
inc     ebx
movss   xmm9, [rbp+610h+var_688]
add     r14, 4
cmp     ebx, [rsp+710h+var_6A8]
jl      loc_180404090
movaps  xmm15, [rsp+710h+var_D8+8]
movaps  xmm14, [rsp+710h+var_C8+8]
movaps  xmm12, [rsp+710h+var_A8+8]
movzx   ebx, byte ptr [rsp+710h+var_6D0+2]
mov     rax, [rbp+610h+var_680]
movss   xmm1, [rsp+710h+var_6B0]
mov     ecx, 1210h
movss   dword ptr [rdi+0B908h], xmm1
movss   dword ptr [rdi+0B90Ch], xmm11
mov     [rax+rcx], bl
mov     rcx, [rbp+610h+var_E0]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+710h+var_30]
mov     rbx, [r11+58h]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm8, xmmword ptr [r11-30h]
movaps  xmm9, xmmword ptr [r11-40h]
movaps  xmm10, xmmword ptr [r11-50h]
movaps  xmm11, xmmword ptr [r11-60h]
movaps  xmm13, xmmword ptr [r11-80h]
mov     rsp, r11
pop     r15
pop     r14
pop     r13
pop     r12
pop     rdi
pop     rsi
pop     rbp
retn
