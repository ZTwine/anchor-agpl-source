; host_process
; addr 0x1801abc20 - 0x1801ad2e2  (5826 bytes)
; IDA 9.4 导出

mov     rax, rsp
mov     [rax+18h], rbx
push    rbp
push    rsi
push    rdi
push    r12
push    r13
push    r14
push    r15
lea     rbp, [rax-0A58h]
sub     rsp, 0B20h
movaps  xmmword ptr [rax-48h], xmm6
movaps  xmmword ptr [rax-58h], xmm7
movaps  xmmword ptr [rax-68h], xmm8
movaps  xmmword ptr [rax-78h], xmm9
movaps  xmmword ptr [rax-88h], xmm10
movaps  xmmword ptr [rax-98h], xmm11
movaps  xmmword ptr [rax-0A8h], xmm12
movaps  xmmword ptr [rax-0B8h], xmm13
movaps  xmmword ptr [rax-0C8h], xmm14
movaps  xmmword ptr [rax-0D8h], xmm15
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+0A50h+var_E0], rax
movzx   ebx, r8b
mov     [rsp+0B50h+var_B10], bl
mov     r15, rdx
mov     r14, rcx
lea     rcx, [rsp+0B50h+var_B0F]
call    sub_1804016E0
nop
lea     rcx, [rsp+0B50h+var_AE8]
call    sub_180052590
nop
xor     eax, eax
xchg    al, [r14+0E7A6h]
test    al, al
jz      short loc_1801ABCCE
mov     word ptr [r14+0CCA0h], 101h
mov     ecx, [r14+0CE80h]
mov     [rsp+0B50h+var_AF0], ecx
nop
cmp     dword ptr [r15], 2
jl      loc_1801AD26B
movzx   eax, byte ptr [r14+0CBD8h]
nop
test    al, al
jnz     short loc_1801ABD35
cmp     dword ptr [r14+108h], 1
jnz     loc_1801AD26B
mov     r8d, [r15+4]
test    r8d, r8d
jle     loc_1801AD26B
cmp     [r15+120h], al
jnz     loc_1801AD26B
mov     [r15+120h], al
mov     rcx, [r15+10h]
mov     rdx, [rcx]
mov     rcx, [rcx+8]
call    sub_180052790
jmp     loc_1801AD26B
mov     eax, ecx
mov     r10d, 1
movss   xmm9, cs:dword_18042DDB4
and     eax, r10d
mov     [rsp+0B50h+var_AEC], eax
jnz     loc_1801ABE3E
movzx   eax, byte ptr [r14+0D45Bh]
nop
test    al, al
jnz     short loc_1801ABDB9
xor     edx, edx
lea     r8, [r14+0D570h]
lea     r9, [r14+0D4B0h]
lea     rax, [rdx-6]
cmp     rax, r10
jbe     short loc_1801ABD92
mov     rax, [r9]
mov     ecx, [rax]
nop
mov     eax, [r8]
nop
movd    xmm1, ecx
movd    xmm0, eax
ucomiss xmm1, xmm0
jp      short loc_1801ABDA5
jnz     short loc_1801ABDA5
inc     rdx
add     r9, 8
add     r8, 4
cmp     rdx, 18h
jb      short loc_1801ABD70
jmp     short loc_1801ABDB9
mov     eax, r10d
xchg    al, [r14+0D45Bh]
mov     eax, r10d
xchg    al, [r14+0D45Ch]
movzx   eax, byte ptr [r14+0D45Ch]
nop
test    al, al
jnz     short loc_1801ABE16
xor     edx, edx
lea     r8, [r14+0D628h]
lea     r9, [r14+0D5D0h]
mov     rax, [r9]
mov     ecx, [r8]
nop
mov     eax, [rax]
nop
movd    xmm1, eax
movd    xmm0, ecx
ucomiss xmm1, xmm0
jp      short loc_1801ABE02
jnz     short loc_1801ABE02
inc     rdx
add     r9, 8
add     r8, 4
cmp     rdx, 0Bh
jb      short loc_1801ABDD6
jmp     short loc_1801ABE16
mov     eax, r10d
xchg    al, [r14+0D45Bh]
mov     ecx, r10d
xchg    cl, [r14+0D45Ch]
mov     rax, [r14+0D678h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm9
jb      short loc_1801ABE3E
mov     eax, r10d
xchg    al, [r14+0D45Bh]
mov     ecx, r10d
xchg    cl, [r14+0D45Ch]
lea     rcx, [rbp+0A50h+Src]
call    sub_1801A6350
mov     rax, [r14+12B8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvttss2si eax, xmm0
mov     [rbp+0A50h+var_A6C], eax
mov     rax, [r14+12A8h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+Src], ecx
mov     rax, [r14+0D468h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
movsd   xmm6, cs:qword_18042DDE0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, [rsp+0B50h+var_B20]
mov     [rbp+0A50h+var_A68], eax
mov     rax, [r14+0D490h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, [rsp+0B50h+var_B20]
mov     [rbp+0A50h+var_A64], eax
mov     rax, [r14+0D470h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A60], ecx
mov     rax, [r14+0D478h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A5C], ecx
mov     rax, [r14+0D488h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A58], ecx
mov     rax, [r14+0D4A0h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A50], ecx
mov     rax, [r14+0D498h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A54], ecx
mov     rax, [r14+0D4A8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
movss   xmm7, cs:dword_18042DDB0
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A4A]
test    bl, bl
jnz     short loc_1801ABF2D
mov     rax, [r14+0D480h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
mov     [rbp+0A50h+var_A4C], bl
jbe     short loc_1801ABF31
mov     [rbp+0A50h+var_A4C], 1
movzx   eax, byte ptr [r14+0D459h]
nop
mov     [rbp+0A50h+var_A4B], al
movzx   eax, byte ptr [r14+0D45Bh]
nop
mov     [rbp+0A50h+var_A40], al
movzx   eax, byte ptr [r14+0D45Ch]
nop
mov     [rbp+0A50h+var_A3D], al
lea     rdx, [rsp+0B50h+var_B08+8]
mov     rcx, r14
call    sub_18034C1B0
movsd   xmm0, qword ptr [rax]
movsd   [rbp+0A50h+var_A3C], xmm0
mov     eax, [rax+8]
mov     [rbp+0A50h+var_A34], eax
mov     rax, [r14+0D548h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
jbe     short loc_1801ABF92
cmp     dword ptr [r14+108h], 1
jle     short loc_1801ABF92
mov     al, 1
jmp     short loc_1801ABF94
xor     al, al
mov     [rbp+0A50h+var_A3F], al
mov     rax, [r14+0D560h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A3E]
mov     rax, [r14+0D550h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_580], ecx
mov     rax, [r14+0D558h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_57C], ecx
mov     eax, [r14+0D404h]
nop
mov     ecx, [r14+0D408h]
nop
mov     edx, [r14+0D40Ch]
nop
mov     [rbp+0A50h+var_A24], eax
mov     [rbp+0A50h+var_A20], ecx
mov     [rbp+0A50h+var_A1C], edx
mov     eax, [r14+0D41Ch]
nop
mov     [rbp+0A50h+var_A18], eax
mov     rax, [r14+0D4C8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, [rsp+0B50h+var_B20]
mov     [rbp+0A50h+var_A30], eax
mov     rax, [r14+0D4D0h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A14], ecx
mov     rax, [r14+0D4D8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A28]
mov     rax, [r14+12B0h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A27]
mov     rax, [r14+12B0h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvttss2si eax, xmm0
inc     eax
mov     [rbp+0A50h+var_A2C], eax
mov     rax, [r14+0D4F0h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A10], ecx
mov     rax, [r14+0D4F8h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A0C], ecx
mov     rax, [r14+0D500h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A08], ecx
mov     rax, [r14+0D508h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A26]
mov     rax, [r14+0D510h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A04], ecx
mov     rax, [r14+0D518h]
mov     r8d, [rax]
nop
mov     rax, [r14+0D520h]
mov     edx, [rax]
nop
mov     rax, [r14+0D528h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A00], r8d
mov     [rbp+0A50h+var_9FC], edx
mov     [rbp+0A50h+var_9F8], ecx
mov     rax, [r14+0D530h]
mov     r8d, [rax]
nop
mov     rax, [r14+0D538h]
mov     edx, [rax]
nop
mov     rax, [r14+0D540h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9F4], r8d
mov     [rbp+0A50h+var_9F0], edx
mov     [rbp+0A50h+var_9EC], ecx
lea     rdi, [r14+0DEFCh]
xor     ebx, ebx
mov     r13d, ebx
nop
mov     esi, [rdi+408h]
nop
mov     r12d, 8
cmp     esi, [r14+0E308h]
jz      loc_1801AC27F
test    sil, 1
jnz     loc_1801AC1FF
xor     edx, edx; Val
mov     r8d, 400h; Size
lea     rcx, [rbp+0A50h+var_4F0]; void *
call    memset
mov     ecx, 40h ; '@'
lea     rax, [rbp+0A50h+var_4E8]
nop     dword ptr [rax+00h]
nop     dword ptr [rax+rax+00000000h]
mov     qword ptr [rax-8], 0
mov     qword ptr [rax], 0
lea     rax, [rax+10h]
sub     rcx, 1
jnz     short loc_1801AC160
mov     eax, [rdi+400h]
mov     [rbp+0A50h+var_F0], eax
movzx   eax, byte ptr [rdi+404h]
mov     [rbp+0A50h+var_EC], al
mov     eax, [rbp+0A50h+var_F0]
cmp     eax, 40h ; '@'
ja      short loc_1801AC1FF
mov     r10d, ebx
test    eax, eax
jle     short loc_1801AC1F3
lea     r9, [rdi+8]
lea     r11, [rbp+0A50h+var_4F0]
sub     r11, rdi
lea     rbx, [rbp+0A50h+var_4EC]
sub     rbx, rdi
nop     dword ptr [rax+00h]
mov     eax, [r9-8]
mov     ecx, [r9-4]
mov     edx, [r9]
mov     r8d, [r9+4]
mov     [r9+r11-8], eax
mov     [r9+rbx-8], ecx
mov     [r9+r11], edx
mov     [r9+rbx], r8d
inc     r10d
lea     r9, [r9+10h]
cmp     r10d, [rbp+0A50h+var_F0]
jl      short loc_1801AC1C0
xor     ebx, ebx
nop
mov     eax, [rdi+408h]
nop
cmp     esi, eax
jz      short loc_1801AC20E
inc     r13d
cmp     r13d, 3
jl      loc_1801AC110
jmp     short loc_1801AC27F
lea     rcx, [r14+0DAE0h]
lea     rax, [rbp+0A50h+var_4F0]
mov     rdx, r12
nop
movups  xmm0, xmmword ptr [rax]
movups  xmmword ptr [rcx], xmm0
movups  xmm1, xmmword ptr [rax+10h]
movups  xmmword ptr [rcx+10h], xmm1
movups  xmm0, xmmword ptr [rax+20h]
movups  xmmword ptr [rcx+20h], xmm0
movups  xmm1, xmmword ptr [rax+30h]
movups  xmmword ptr [rcx+30h], xmm1
movups  xmm0, xmmword ptr [rax+40h]
movups  xmmword ptr [rcx+40h], xmm0
movups  xmm1, xmmword ptr [rax+50h]
movups  xmmword ptr [rcx+50h], xmm1
movups  xmm0, xmmword ptr [rax+60h]
movups  xmmword ptr [rcx+60h], xmm0
lea     rcx, [rcx+80h]
movups  xmm1, xmmword ptr [rax+70h]
movups  xmmword ptr [rcx-10h], xmm1
lea     rax, [rax+80h]
sub     rdx, 1
jnz     short loc_1801AC220
mov     rax, [rax]
mov     [rcx], rax
mov     [r14+0E308h], esi
lea     r13, aMotionParamete; "motion parameter / host"
lea     rax, [r14+0DAE0h]
lea     rcx, [rbp+0A50h+var_98C]
nop     dword ptr [rax+00h]
nop     dword ptr [rax+rax+00000000h]
movups  xmm0, xmmword ptr [rax]
movups  xmmword ptr [rcx], xmm0
movups  xmm1, xmmword ptr [rax+10h]
movups  xmmword ptr [rcx+10h], xmm1
movups  xmm0, xmmword ptr [rax+20h]
movups  xmmword ptr [rcx+20h], xmm0
movups  xmm1, xmmword ptr [rax+30h]
movups  xmmword ptr [rcx+30h], xmm1
movups  xmm0, xmmword ptr [rax+40h]
movups  xmmword ptr [rcx+40h], xmm0
movups  xmm1, xmmword ptr [rax+50h]
movups  xmmword ptr [rcx+50h], xmm1
movups  xmm0, xmmword ptr [rax+60h]
movups  xmmword ptr [rcx+60h], xmm0
lea     rcx, [rcx+80h]
movups  xmm1, xmmword ptr [rax+70h]
movups  xmmword ptr [rcx-10h], xmm1
lea     rax, [rax+80h]
sub     r12, 1
jnz     short loc_1801AC2A0
mov     rax, [rax]
mov     [rcx], rax
mov     rax, [r14+0D608h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_588]
mov     rax, [r14+0D600h]
mov     ecx, [rax]
nop
mov     edx, 5
movd    xmm0, ecx
comiss  xmm0, xmm7
jbe     short loc_1801AC33B
cmp     [rbp+0A50h+var_58C], 2
jl      short loc_1801AC33B
mov     [rbp+0A50h+var_A30], edx
lea     r13, aPathmode; "pathMode"
movzx   eax, byte ptr [r14+0D45Ch]
nop
test    al, al
jz      short loc_1801AC35F
mov     rax, [r14+0D610h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm7, xmm0
jbe     short loc_1801AC35F
mov     al, 1
jmp     short loc_1801AC361
xor     al, al
mov     [rbp+0A50h+var_9E8], al
mov     rax, [r14+0D618h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9E4], ecx
mov     rax, [r14+0D620h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9E0], ecx
movzx   eax, byte ptr [r14+0D45Ch]
nop
test    al, al
jz      loc_1801AC436
mov     rax, [r14+0D5D0h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, [rsp+0B50h+var_B20]
mov     dword ptr [rbp+0A50h+var_530], eax
mov     rax, [r14+0D5D8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, [rsp+0B50h+var_B20]
mov     dword ptr [rbp+0A50h+var_530+4], eax
mov     rax, [r14+0D5E0h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, [rsp+0B50h+var_B20]
mov     dword ptr [rbp+0A50h+var_530+8], eax
mov     rax, [r14+0D5E8h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_530+0Ch], ecx
mov     rax, [r14+0D5F0h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_520], ecx
mov     rax, [r14+0D5F8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  byte ptr [rbp+0A50h+var_520+4]
mov     rax, [r14+0D658h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
cmp     [rsp+0B50h+var_B20], 1
jnz     short loc_1801AC464
mov     dword ptr [rbp+0A50h+var_530], 4
jmp     short loc_1801AC493
mov     rax, [r14+0D658h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     eax, dword ptr [rbp+0A50h+var_530]
cmp     [rsp+0B50h+var_B20], 2
cmovz   eax, edx
mov     dword ptr [rbp+0A50h+var_530], eax
mov     rax, [r14+0D660h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_568], ecx
mov     dword ptr [rbp+0A50h+var_520+0Ch], ecx
mov     rax, [r14+0D668h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_510], ecx
mov     rax, [r14+0D670h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A49]
mov     rax, [r14+0D678h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvtps2pd xmm1, xmm0
addsd   xmm1, xmm6
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
mov     ecx, [rsp+0B50h+var_B20]
lea     eax, [rcx-1]
cmp     eax, 2
ja      short loc_1801AC4FE
lea     eax, [rcx+5]
mov     dword ptr [rbp+0A50h+var_530], eax
mov     rax, [r14+0D680h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_510+4], ecx
mov     rax, [r14+0D688h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_510+8], ecx
mov     rax, [r14+0D690h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_510+0Ch], ecx
mov     rax, [r14+0D698h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0A50h+var_500], ecx
mov     rax, [r14+0D6A0h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_A64], ebx
mov     [rbp+0A50h+var_A4A], 0
mov     qword ptr [rsp+0B50h+var_AE8+8], 0
mov     [rsp+0B50h+var_AD8], ebx
mov     [rsp+0B50h+var_AD4], 3F000000h
mov     dword ptr [rbp+0A50h+var_AD0], 3EB33333h
mov     byte ptr [rbp+0A50h+var_AD0+4], 1
movdqa  xmm1, cs:xmmword_180449D00
movups  [rbp+0A50h+var_AD0+8], xmm1
mov     dword ptr [rbp+0A50h+var_AC0+8], 3E4CCCCDh
mov     dword ptr [rbp+0A50h+var_AC0+0Ch], 3D0F5C29h
mov     dword ptr [rbp+0A50h+var_AB0], 40800000h
mov     byte ptr [rbp+0A50h+var_AB0+4], 0
movups  xmm1, [rsp+0B50h+var_AE8+8]
movaps  [rbp+0A50h+var_530], xmm1
movups  xmm0, [rbp+0A50h+var_AD0]
movaps  [rbp+0A50h+var_520], xmm0
movups  xmm1, [rbp+0A50h+var_AC0]
movaps  [rbp+0A50h+var_510], xmm1
movsd   xmm0, [rbp+0A50h+var_AB0]
movsd   [rbp+0A50h+var_500], xmm0
mov     [rbp+0A50h+var_A40], 1
mov     [rbp+0A50h+var_A3D], 1
mov     rax, [r14+0D560h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_A3E]
mov     [rbp+0A50h+var_568], 3F800000h
xorps   xmm10, xmm10
mov     [rbp+0A50h+var_580], 0
mov     [rbp+0A50h+var_574], 0
mov     rax, [r14+11F8h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
setnbe  [rbp+0A50h+var_9DC]
mov     eax, [r14+0D440h]
nop
mov     ecx, [r14+0D444h]
nop
mov     edx, [r14+0D448h]
nop
mov     [rbp+0A50h+var_9D0], eax
mov     [rbp+0A50h+var_9CC], ecx
mov     [rbp+0A50h+var_9C8], edx
mov     rax, [r14+1218h]
mov     r8d, [rax]
nop
mov     rax, [r14+1220h]
mov     edx, [rax]
nop
mov     rax, [r14+1228h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9C4], r8d
mov     [rbp+0A50h+var_9C0], edx
mov     [rbp+0A50h+var_9BC], ecx
mov     eax, [r14+0D424h]
nop
mov     [rbp+0A50h+var_998], eax
mov     eax, [r14+0D428h]
nop
mov     [rbp+0A50h+var_994], eax
mov     eax, [r14+0D42Ch]
nop
mov     [rbp+0A50h+var_990], eax
mov     rax, [r14+0D430h]
nop
mov     [rbp+0A50h+var_9A0], rax
mov     rax, [r14+1208h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvttss2si eax, xmm0
mov     [rbp+0A50h+var_9D8], eax
mov     rax, [r14+1210h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvttss2si eax, xmm0
mov     [rbp+0A50h+var_9D4], eax
mov     rax, [r14+1230h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9B8], ecx
mov     rax, [r14+1238h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9B4], ecx
mov     rax, [r14+1240h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9B0], ecx
mov     rax, [r14+1248h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9AC], ecx
mov     rax, [r14+1250h]
mov     ecx, [rax]
nop
mov     [rbp+0A50h+var_9A8], ecx
mov     rax, [r14+1200h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
jbe     short loc_1801AC758
mov     rax, [r14+1200h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
cvttss2si eax, xmm0
add     eax, 5
mov     [rbp+0A50h+var_A30], eax
lea     r13, aShape; "shape"
mov     rax, [r14+11F0h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm7, xmm0
jbe     short loc_1801AC77A
mov     [rbp+0A50h+var_A30], ebx
lea     r13, aMotionenabled0; "motionEnabled<0.5"
jmp     loc_1801AC8BF
mov     eax, [rbp+0A50h+var_A30]
test    eax, eax
jle     short loc_1801AC7ED
mov     ebx, [r14+0D410h]
nop
mov     edi, [r14+0D414h]
nop
mov     esi, [r14+0D418h]
nop
lea     rdx, [rsp+0B50h+var_B08+8]
mov     rcx, r14
call    sub_18034C1B0
movsd   xmm3, qword ptr [rax]
mov     ecx, [rax+8]
movaps  xmm1, xmm3
movd    xmm0, ebx
addss   xmm1, xmm0
movss   dword ptr [rbp+0A50h+var_A3C], xmm1
movaps  xmm2, xmm3
shufps  xmm2, xmm2, 55h ; 'U'
movsd   qword ptr [rsp+0B50h+var_B08+8], xmm3
movd    xmm0, edi
addss   xmm2, xmm0
movss   dword ptr [rbp+0A50h+var_A3C+4], xmm2
movd    xmm1, ecx
movd    xmm0, esi
addss   xmm1, xmm0
movss   [rbp+0A50h+var_A34], xmm1
mov     eax, [rbp+0A50h+var_A30]
xor     ebx, ebx
cmp     eax, 5
jnz     loc_1801AC8BF
mov     eax, [r14+0D440h]
nop
mov     ecx, [r14+0D444h]
nop
mov     edx, [r14+0D448h]
nop
movss   xmm6, dword ptr [rbp+0A50h+var_A3C]
movd    xmm0, eax
subss   xmm6, xmm0
movss   xmm8, dword ptr [rbp+0A50h+var_A3C+4]
movd    xmm0, ecx
subss   xmm8, xmm0
movss   xmm9, [rbp+0A50h+var_A34]
movd    xmm0, edx
subss   xmm9, xmm0
movzx   eax, byte ptr [r14+0DEF8h]
nop
test    al, al
jz      short loc_1801AC871
mov     eax, [r14+0DEE8h]
nop
mov     [rsp+0B50h+var_B20], eax
mov     eax, [r14+0DEECh]
nop
mov     [rsp+0B50h+var_B1C], eax
mov     eax, [r14+0DEF0h]
nop
mov     [rsp+0B50h+var_B18], eax
lea     rax, [rsp+0B50h+var_B20]
jmp     short loc_1801AC87E
lea     rdx, [rsp+0B50h+var_B08+8]
mov     rcx, r14
call    sub_18034C1B0
movsd   xmm2, qword ptr [rax]
mov     eax, [rax+8]
movaps  xmm0, xmm2
addss   xmm0, xmm6
movss   dword ptr [rbp+0A50h+var_A3C], xmm0
movaps  xmm1, xmm2
shufps  xmm1, xmm1, 55h ; 'U'
movsd   qword ptr [rsp+0B50h+var_B08+8], xmm2
addss   xmm1, xmm8
movss   dword ptr [rbp+0A50h+var_A3C+4], xmm1
movd    xmm0, eax
addss   xmm0, xmm9
movss   [rbp+0A50h+var_A34], xmm0
movss   xmm9, cs:dword_18042DDB4
mov     rax, [r14+0D600h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
jbe     short loc_1801AC8F2
mov     eax, [r14+0DEF4h]
nop
movd    xmm0, eax
comiss  xmm0, xmm10
jbe     short loc_1801AC8F2
mov     eax, [r14+0DEF4h]
nop
mov     [rbp+0A50h+var_570], eax
movzx   eax, byte ptr [r14+0E360h]
nop
test    al, al
jz      short loc_1801AC933
lea     rdx, [rsp+0B50h+var_B08+8]
mov     rcx, r14
call    sub_18034C1B0
movsd   xmm0, qword ptr [rax]
movsd   [rbp+0A50h+var_A3C], xmm0
mov     eax, [rax+8]
mov     [rbp+0A50h+var_A34], eax
mov     eax, [r14+0E374h]
nop
mov     [rbp+0A50h+var_570], eax
mov     [rbp+0A50h+var_A30], ebx
lea     r13, aRecording; "recording"
cmp     [rbp+0A50h+var_A40], 0
jz      short loc_1801AC955
mov     rax, [r14+0D568h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
movss   xmm1, [rbp+0A50h+var_A54]
addss   xmm1, xmm0
movss   [rbp+0A50h+var_A54], xmm1
movzx   eax, byte ptr [r14+0D421h]
nop
test    al, al
jz      short loc_1801AC98B
cmp     [rbp+0A50h+var_A30], 0
jnz     short loc_1801AC98B
lea     rdx, [rsp+0B50h+var_B08+8]
mov     rcx, r14
call    sub_18034C1B0
movsd   xmm0, qword ptr [rax]
movsd   [rbp+0A50h+var_A3C], xmm0
mov     eax, [rax+8]
mov     [rbp+0A50h+var_A34], eax
lea     r13, aManualsourcehe; "manualSourceHeld (already static)"
cmp     [rsp+0B50h+var_AEC], 0
jnz     loc_1801ACA9F
mov     eax, [r14+0CE80h]
nop
cmp     [rsp+0B50h+var_AF0], eax
jnz     loc_1801ACA9F
mov     r12b, 1
movzx   eax, byte ptr [r14+0CC5h]
nop
test    al, al
jz      loc_1801ACA5C
mov     ebx, [r14+0CC8h]
mov     edi, [r14+0CCCh]
mov     esi, [r14+0CD0h]
lea     rdx, [rsp+0B50h+var_B08+8]
mov     rcx, r14
call    sub_18034C1B0
movsd   xmm1, qword ptr [rax]
movaps  xmm2, xmm1
movd    xmm0, ebx
subss   xmm2, xmm0
movaps  xmm3, xmm1
shufps  xmm3, xmm3, 55h ; 'U'
movsd   qword ptr [rsp+0B50h+var_B20], xmm1
movd    xmm0, edi
subss   xmm3, xmm0
movss   xmm1, dword ptr [rax+8]
movd    xmm0, esi
subss   xmm1, xmm0
mulss   xmm3, xmm3
mulss   xmm2, xmm2
addss   xmm3, xmm2
mulss   xmm1, xmm1
addss   xmm3, xmm1
xorps   xmm0, xmm0
ucomiss xmm0, xmm3
ja      short loc_1801ACA34
xorps   xmm0, xmm0
sqrtss  xmm0, xmm3
jmp     short loc_1801ACA3C
movaps  xmm0, xmm3; X
call    sqrtf
comiss  xmm0, cs:dword_1804422D8
jbe     short loc_1801ACA5C
mov     eax, [r14+0CE80h]
nop
cmp     [rsp+0B50h+var_AF0], eax
jnz     short loc_1801ACA5C
nop
mov     byte ptr [r14+0CC5h], 0
mov     r8d, [rbp+0A50h+var_A30]
cmp     r8d, [r14+0CE74h]
jnz     short loc_1801ACA72
cmp     r13, [r14+0CE78h]
jz      short loc_1801ACA92
mov     [r14+0CE74h], r8d
mov     [r14+0CE78h], r13
mov     r9, r13
lea     rdx, aEffectiveMotio; "effective motion"
mov     rcx, r14
call    sub_1801B09D0
lea     rcx, [r14+0CE88h]
lea     rdx, [rbp+0A50h+Src]
jmp     short loc_1801ACAAD
xor     r12b, r12b
lea     rcx, [rbp+0A50h+Src]; void *
lea     rdx, [r14+0CE88h]; Src
mov     r8d, 578h; Size
call    memcpy
mov     rcx, [r14+10h]
nop
xorps   xmm8, xmm8
test    rcx, rcx
jz      loc_1801ACC8F
mov     rax, [rcx]
lea     rdx, [rsp+0B50h+var_AE8+8]
call    qword ptr [rax+8]
cmp     [rbp+0A50h+var_A78], 0
jz      loc_1801ACC8F
mov     rbx, [rbp+0A50h+var_A80]
test    bl, bl
jns     short loc_1801ACB27
movsd   xmm0, [rbp+0A50h+X]
mov     byte ptr [rsp+0B50h+var_AF8], 1
movaps  xmm6, [rsp+0B50h+var_B08+8]
movsd   xmm6, xmm0
movaps  [rsp+0B50h+var_B08+8], xmm6
movsd   [rbp+0A50h+var_550], xmm6
movaps  xmm0, xmm6; X
call    _dclass
test    ax, ax
jg      short loc_1801ACB1F
comisd  xmm6, xmm8
jbe     short loc_1801ACB1F
mov     al, 1
jmp     short loc_1801ACB21
xor     al, al
mov     [rbp+0A50h+var_560], al
test    bl, 20h
jz      short loc_1801ACB4C
movsd   xmm0, [rbp+0A50h+var_AB0]
mov     byte ptr [rsp+0B50h+var_AF8], 1
movaps  xmm1, [rsp+0B50h+var_B08+8]
movsd   xmm1, xmm0
movaps  [rsp+0B50h+var_B08+8], xmm1
movsd   [rbp+0A50h+var_558], xmm1
test    bl, 1
jz      short loc_1801ACBA1
mov     rax, qword ptr [rsp+0B50h+var_AE8+8]
mov     qword ptr [rsp+0B50h+var_B20], rax
mov     byte ptr [rsp+0B50h+var_B18], 1
movsd   xmm0, qword ptr [rsp+0B50h+var_B20]
movsd   qword ptr [rsp+0B50h+var_B08+8], xmm0
mov     eax, [rsp+0B50h+var_B18]
mov     [rsp+0B50h+var_AF8], eax
mov     eax, dword ptr [rsp+0B50h+var_B08+8]
mov     dword ptr [rbp+0A50h+var_548], eax
mov     rcx, qword ptr [rsp+0B50h+var_B08+8]
shr     rcx, 20h
mov     dword ptr [rbp+0A50h+var_548+4], ecx
test    eax, eax
jle     short loc_1801ACB99
test    ecx, ecx
jle     short loc_1801ACB99
mov     al, 1
jmp     short loc_1801ACB9B
xor     al, al
mov     [rbp+0A50h+var_55F], al
test    bl, 8
jz      short loc_1801ACBF6
movsd   xmm0, qword ptr [rbp+0A50h+var_AC0]
mov     byte ptr [rsp+0B50h+var_AF8], 1
movaps  xmm1, [rsp+0B50h+var_B08+8]
movsd   xmm1, xmm0
movaps  [rsp+0B50h+var_B08+8], xmm1
movsd   [rbp+0A50h+var_538], xmm1
movq    rax, xmm1
shr     rax, 34h
and     eax, 7FFh
cmp     eax, 7FFh
setnz   al
mov     [rbp+0A50h+var_53F], al
test    al, al
jz      short loc_1801ACBF6
movq    rax, xmm1
xchg    rax, [r14+0D438h]
mov     rbx, [rbp+0A50h+var_A80]
shr     rbx, 0Bh
and     bl, 1
xchg    bl, [r14+1265h]
mov     rax, [rbp+0A50h+var_A80]
shr     rax, 0Ch
and     al, 1
xchg    al, [r14+1266h]
mov     rax, [rbp+0A50h+var_A80]
shr     rax, 0Bh
and     al, 1
mov     [rbp+0A50h+var_55E], al
movzx   eax, byte ptr [r14+41h]
nop
test    al, al
setz    [rbp+0A50h+var_540]
movzx   edx, [rbp+0A50h+var_A40]
test    dl, dl
jz      short loc_1801ACC45
cmp     [rbp+0A50h+var_A30], 0
setnle  al
jmp     short loc_1801ACC57
cmp     [rbp+0A50h+var_A64], 0
jg      short loc_1801ACC55
cmp     [rbp+0A50h+var_A68], 5
jz      short loc_1801ACC55
xor     al, al
jmp     short loc_1801ACC57
mov     al, 1
movzx   ecx, [rbp+0A50h+var_55E]
test    cl, cl
jz      short loc_1801ACC88
cmp     byte ptr [r14+0D458h], 0
jnz     short loc_1801ACC88
test    al, al
jz      short loc_1801ACC88
cmp     [rbp+0A50h+var_9DC], 0
jnz     short loc_1801ACC88
test    dl, dl
jz      short loc_1801ACC80
cmp     [rbp+0A50h+var_A27], 0
jnz     short loc_1801ACC88
mov     byte ptr [r14+0CCA1h], 1
mov     [r14+0D458h], cl
cmp     [rbp+0A50h+var_55F], 0
jz      short loc_1801ACCBE
movd    xmm1, dword ptr [rbp+0A50h+var_548]
cvtdq2pd xmm1, xmm1
mulsd   xmm1, cs:qword_180445B70
movd    xmm0, dword ptr [rbp+0A50h+var_548+4]
cvtdq2pd xmm0, xmm0
divsd   xmm1, xmm0
jmp     short loc_1801ACCC6
movsd   xmm1, cs:qword_180445B70
movq    rax, xmm1
xchg    rax, [r14+12A0h]
cmp     [rbp+0A50h+var_560], 0
jz      short loc_1801ACCF9
cmp     [rbp+0A50h+var_A27], 0
jz      short loc_1801ACCF0
cmp     [rbp+0A50h+var_A2C], 4
jl      short loc_1801ACCF0
cmp     [rbp+0A50h+var_55F], 0
jz      short loc_1801ACCF9
movsd   xmm8, [rbp+0A50h+var_550]
movq    rax, xmm8
xchg    rax, [r14+1298h]
mov     ecx, [r14+0D44Ch]
test    r12b, r12b
jz      short loc_1801ACD49
cmp     ecx, [r14+0D454h]
jz      short loc_1801ACD49
cmp     [rbp+0A50h+var_A40], 0
jz      short loc_1801ACD2E
xor     eax, eax
cmp     [rbp+0A50h+var_A30], eax
setnle  al
test    eax, eax
jz      short loc_1801ACD42
jmp     short loc_1801ACD3A
cmp     [rbp+0A50h+var_A64], 0
jg      short loc_1801ACD3A
cmp     [rbp+0A50h+var_A68], 5
jnz     short loc_1801ACD42
mov     byte ptr [r14+0CCA1h], 1
mov     [r14+0D454h], ecx
mov     rax, [r14+1258h]
mov     ecx, [rax]
nop
movd    xmm0, ecx
comiss  xmm0, xmm7
jbe     short loc_1801ACD6A
mov     [rbp+0A50h+var_540], 1
mov     [rbp+0A50h+var_55E], 0
movzx   ecx, byte ptr [r14+41h]
nop
movzx   eax, cl
xchg    al, [r14+1267h]
movzx   edx, byte ptr [r14+1261h]
nop
test    dl, dl
jz      short loc_1801ACDAF
test    cl, cl
jnz     short loc_1801ACDAF
movzx   eax, byte ptr [r14+1266h]
nop
test    al, al
jnz     short loc_1801ACDAF
mov     [rbp+0A50h+var_A46], 1
movzx   eax, byte ptr [r14+1262h]
nop
test    al, al
jz      short loc_1801ACDB3
mov     byte ptr [rbp+0A50h+var_A48], 1
jmp     short loc_1801ACDB7
mov     [rbp+0A50h+var_A46], 0
mov     byte ptr [rbp+0A50h+var_A48], 0
cmp     [rbp+0A50h+var_A46], 0
jz      short loc_1801ACDCE
movzx   eax, byte ptr [r14+1260h]
nop
test    al, al
mov     byte ptr [rbp+0A50h+var_A48+1], 1
jnz     short loc_1801ACDD2
mov     byte ptr [rbp+0A50h+var_A48+1], 0
test    dl, dl
jz      short loc_1801ACDFE
test    cl, cl
jnz     short loc_1801ACDFE
movzx   eax, byte ptr [r14+1265h]
nop
test    al, al
jnz     short loc_1801ACDFE
movzx   eax, byte ptr [r14+1266h]
nop
test    al, al
jnz     short loc_1801ACDFE
cmp     [rsp+0B50h+var_B10], al
jnz     short loc_1801ACDFE
mov     bl, 1
jmp     short loc_1801ACE00
xor     bl, bl
xor     eax, eax
xchg    al, [r14+1263h]
test    al, al
jnz     short loc_1801ACE64
test    bl, bl
jz      short loc_1801ACE64
xor     sil, sil
mov     edi, 1
mov     eax, [r14+1280h]
nop
cmp     eax, [r14+1284h]
jz      loc_1801ACF2A
mov     [r14+1284h], eax
test    bl, bl
jz      loc_1801ACF2A
test    sil, sil
jnz     loc_1801ACF2A
movzx   eax, byte ptr [r14+1268h]
nop
test    al, al
jz      loc_1801ACF01
movsd   xmm0, cs:dbl_180439B88
jmp     loc_1801ACF09
mov     sil, 1
mov     dword ptr [r14+128Ch], 0
cmp     byte ptr [r14+1294h], 0
jz      short loc_1801ACE14
mov     eax, [r14+0BF0Ch]
nop
xchg    eax, [r14+0D424h]
mov     eax, [r14+0BF08h]
nop
xchg    eax, [r14+0D428h]
mov     edi, 1
mov     ecx, edi
lock xadd [r14+0D42Ch], ecx
mov     eax, [r14+0D424h]
nop
mov     [rbp+0A50h+var_998], eax
mov     eax, [r14+0D428h]
nop
mov     [rbp+0A50h+var_994], eax
lea     eax, [rcx+1]
mov     [rbp+0A50h+var_990], eax
mov     word ptr [r14+0CCA0h], 101h
test    r12b, r12b
jz      short loc_1801ACEF4
lea     rcx, [r14+0CE88h]; void *
lea     rdx, [rbp+0A50h+Src]; Src
mov     r8d, 578h; Size
call    memcpy
mov     byte ptr [r14+1294h], 0
jmp     loc_1801ACE19
movsd   xmm0, cs:qword_180449C90
mulsd   xmm0, qword ptr [r14+0E348h]
cvttsd2si eax, xmm0
cmp     eax, 1
cmovg   edi, eax
mov     [r14+1290h], edi
mov     [r14+128Ch], edi
cmp     dword ptr [r14+128Ch], 0
jle     short loc_1801ACF46
movzx   eax, byte ptr [r14+1268h]
nop
test    al, al
jz      short loc_1801ACF46
mov     r12b, 1
jmp     short loc_1801ACF49
xor     r12b, r12b
mov     edx, [r14+128Ch]
mov     eax, edx
test    edx, edx
jle     loc_1801AD1B3
mov     byte ptr [r14+1294h], 1
xor     esi, esi
cmp     [r15+4], esi
jle     loc_1801AD1B3
xor     edi, edi
movsd   xmm13, qword ptr cs:xmmword_18042F5A0
movsd   xmm14, cs:qword_180439B90
movss   xmm15, cs:dword_18042DD94
movss   xmm11, cs:dword_180449CA4
movss   xmm12, cs:flt_180439BA4
nop     dword ptr [rax]
mov     eax, edx
test    edx, edx
jle     loc_1801AD1B3
imul    ebx, [r14+1288h], 19660Dh
add     ebx, 3C6EF35Fh
mov     [r14+1288h], ebx
mov     ecx, [r14+1290h]
mov     eax, ecx
sub     eax, edx
movd    xmm0, eax
cvtdq2pd xmm0, xmm0
movd    xmm1, ecx
cvtdq2pd xmm1, xmm1
divsd   xmm0, xmm1
mulsd   xmm0, xmm14; X
call    sin
xorps   xmm1, xmm1
cvtsd2ss xmm1, xmm0
shr     ebx, 8
mov     eax, ebx
xorps   xmm10, xmm10
cvtsi2ss xmm10, rax
mulss   xmm10, xmm15
subss   xmm10, xmm9
movaps  xmm0, xmm1
mulss   xmm0, cs:dword_180449C70
mulss   xmm0, xmm1
mulss   xmm10, xmm0
movzx   eax, byte ptr [r14+1268h]
nop
test    al, al
jz      loc_1801AD150
movsd   xmm0, cs:qword_180449CC0
divsd   xmm0, qword ptr [r14+0E348h]; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
xorps   xmm0, xmm13
xorps   xmm6, xmm6
cvtsd2ss xmm6, xmm0
movsd   xmm0, cs:qword_180449CC8
divsd   xmm0, qword ptr [r14+0E348h]; X
call    cs:expm1; api-ms-win-crt-math-l1-1-0
xorps   xmm0, xmm13
xorps   xmm2, xmm2
cvtsd2ss xmm2, xmm0
movss   xmm1, dword ptr [r14+1278h]
movaps  xmm0, xmm10
subss   xmm0, xmm1
mulss   xmm0, xmm6
addss   xmm0, xmm1
movss   dword ptr [r14+1278h], xmm0
movss   xmm1, dword ptr [r14+127Ch]
movaps  xmm0, xmm10
subss   xmm0, xmm1
mulss   xmm0, xmm2
addss   xmm0, xmm1
movss   dword ptr [r14+127Ch], xmm0
mov     eax, [r14+126Ch]
nop
movd    xmm7, eax
divss   xmm7, xmm11
mov     eax, [r14+1270h]
nop
movd    xmm1, eax
divss   xmm1, xmm11; Y
mov     ebx, [r14+1274h]
nop
movss   xmm9, dword ptr [r14+127Ch]
movss   xmm6, dword ptr [r14+1278h]
movaps  xmm0, xmm12; X
call    powf
movaps  xmm8, xmm0
movaps  xmm2, xmm9
subss   xmm2, xmm6
mulss   xmm8, xmm2
movaps  xmm1, xmm7; Y
movaps  xmm0, xmm12; X
call    powf
mulss   xmm0, xmm6
addss   xmm8, xmm0
movd    xmm1, ebx
divss   xmm1, xmm11; Y
movaps  xmm0, xmm12; X
call    powf
subss   xmm10, xmm9
mulss   xmm0, xmm10
movaps  xmm10, xmm8
addss   xmm10, xmm0
movss   xmm9, cs:dword_18042DDB4
mov     rax, [r15+10h]
mov     rcx, [rax]
movaps  xmm0, xmm10
addss   xmm0, dword ptr [rcx+rdi]
movss   dword ptr [rcx+rdi], xmm0
mov     byte ptr [r15+120h], 0
cmp     dword ptr [r14+108h], 1
jle     short loc_1801AD193
mov     rax, [r15+10h]
mov     rcx, [rax+8]
addss   xmm10, dword ptr [rcx+rdi]
movss   dword ptr [rcx+rdi], xmm10
mov     byte ptr [r15+120h], 0
dec     dword ptr [r14+128Ch]
mov     eax, [r14+128Ch]
inc     esi
add     rdi, 4
mov     edx, eax
cmp     esi, [r15+4]
jl      loc_1801ACFA0
test    r12b, r12b
jz      short loc_1801AD1F5
mov     [rbp+0A50h+var_A3C], 0
mov     [rbp+0A50h+var_A34], 0BF800000h
mov     [rbp+0A50h+var_A30], 0
mov     [rbp+0A50h+var_A3F], 0
mov     [rbp+0A50h+var_A5C], 3F800000h
mov     [rbp+0A50h+Src], 0
mov     [rbp+0A50h+var_A54], 0
mov     [rbp+0A50h+var_A4C], 0
mov     [rbp+0A50h+var_A48], 0
mov     [rbp+0A50h+var_A49], 0
test    eax, eax
setnle  al
xchg    al, [r14+1264h]
cmp     dword ptr [r14+108h], 1
setz    al
mov     byte ptr [r15+120h], 0
mov     rdx, [r15+10h]
lea     rcx, [r14+12D8h]; int
lea     r8, [rbp+0A50h+Src]
mov     [rsp+0B50h+var_B28], r8; Src
mov     [rsp+0B50h+var_B30], al; char
mov     r9d, [r15+4]; int
mov     r8, [rdx+8]; int
mov     rdx, [rdx]; int
call    sub_180403C10
movd    xmm0, dword ptr [r15+4]
cvtdq2pd xmm0, xmm0
divsd   xmm0, qword ptr [r14+0E348h]
addsd   xmm0, qword ptr [r14+0E340h]
movsd   qword ptr [r14+0E340h], xmm0
nop
movsd   qword ptr [r14+0E350h], xmm0
lea     rcx, [rsp+0B50h+var_AE8]
call    sub_1800525C0
nop
lea     rcx, [rsp+0B50h+var_B0F]
call    sub_180401710
mov     rcx, [rbp+0A50h+var_E0]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+0B50h+var_30]
mov     rbx, [r11+50h]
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
pop     r13
pop     r12
pop     rdi
pop     rsi
pop     rbp
retn
