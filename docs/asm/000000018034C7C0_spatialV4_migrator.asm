; spatialV4_migrator
; addr 0x18034c7c0 - 0x18034d066  (2214 bytes)
; IDA 9.4 导出

mov     rax, rsp
mov     [rax+18h], rbx
mov     [rax+20h], rsi
push    rbp
push    rdi
push    r12
push    r14
push    r15
lea     rbp, [rax-8A8h]
sub     rsp, 980h
movaps  xmmword ptr [rax-38h], xmm6
movaps  xmmword ptr [rax-48h], xmm7
movaps  xmmword ptr [rax-58h], xmm8
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+8A0h+var_60], rax
mov     r12, rdx
mov     r15, rcx
xor     edi, edi
mov     [rsp+9A0h+var_980], edi
nop
mov     [rcx+0E360h], dil
lea     rdx, aMotionPath; "MOTION_PATH"
lea     rcx, [rsp+9A0h+var_948]
call    sub_18002FF20
nop
lea     r8, [rsp+9A0h+var_948]
lea     rdx, [rsp+9A0h+var_940]
mov     rcx, r12
call    sub_180143790
nop
lea     rcx, [rsp+9A0h+var_948]
call    sub_180032FC0
nop
xor     edx, edx; Val
mov     r8d, 400h; Size
lea     rcx, [rbp+8A0h+var_880]; void *
call    memset
mov     esi, 40h ; '@'
mov     ecx, esi
lea     rax, [rbp+8A0h+var_878]
nop
mov     [rax-8], rdi
mov     [rax], rdi
lea     rax, [rax+10h]
sub     rcx, 1
jnz     short loc_18034C860
mov     [rbp+8A0h+var_480], edi
mov     [rbp+8A0h+var_47C], cl
xor     edx, edx
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_1800324D0
nop
lea     rdx, aSchema; "schema"
lea     rcx, [rsp+9A0h+var_980]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8F0]
lea     r8, [rsp+9A0h+var_980]
lea     rdx, [rbp+8A0h+var_900]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E70
mov     rcx, rax
call    sub_180034400
mov     ebx, eax
lea     rcx, [rbp+8A0h+var_900]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_980]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_180033B40
cmp     [rsp+9A0h+var_940], 0
jz      loc_18034CAE4
lea     eax, [rbx-1]
cmp     eax, 1
ja      loc_18034CAE4
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E00
cmp     eax, 40h ; '@'
jg      loc_18034CAE4
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E00
mov     [rbp+8A0h+var_480], eax
mov     r14d, edi
test    eax, eax
jle     loc_18034CAEC
lea     rbx, [rbp+8A0h+var_87C]
mov     r8d, r14d
lea     rdx, [rbp+8A0h+var_920]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143730
nop
xor     edx, edx
lea     rcx, [rbp+8A0h+var_8C0]
call    sub_1800324D0
nop
lea     rdx, asc_18043E1F4; "x"
lea     rcx, [rsp+9A0h+var_970]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8C0]
lea     r8, [rsp+9A0h+var_970]
lea     rdx, [rbp+8A0h+var_8E0]
lea     rcx, [rbp+8A0h+var_920]
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm8, xmm0
xor     edx, edx
lea     rcx, [rbp+8A0h+var_8D0]
call    sub_1800324D0
nop
lea     rdx, aY_1; "y"
lea     rcx, [rsp+9A0h+var_960]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8D0]
lea     r8, [rsp+9A0h+var_960]
lea     rdx, [rbp+8A0h+var_8A0]
lea     rcx, [rbp+8A0h+var_920]
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm7, xmm0
xor     edx, edx
lea     rcx, [rbp+8A0h+var_890]
call    sub_1800324D0
nop
lea     rdx, aZ_0; "z"
lea     rcx, [rsp+9A0h+var_968]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_890]
lea     r8, [rsp+9A0h+var_968]
lea     rdx, [rbp+8A0h+var_8B0]
lea     rcx, [rbp+8A0h+var_920]
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm6, xmm0
xor     edx, edx
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_1800324D0
nop
lea     rdx, aTime; "time"
lea     rcx, [rsp+9A0h+var_980]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8F0]
lea     r8, [rsp+9A0h+var_980]
lea     rdx, [rbp+8A0h+var_900]
lea     rcx, [rbp+8A0h+var_920]
call    sub_180143E70
mov     rcx, rax
call    sub_180034420
movss   dword ptr [rbx-4], xmm8
movss   dword ptr [rbx], xmm7
movss   dword ptr [rbx+4], xmm6
movss   dword ptr [rbx+8], xmm0
lea     rcx, [rbp+8A0h+var_900]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_980]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8B0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_968]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_890]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8A0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_960]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8D0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8E0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_970]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8C0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_920]
call    sub_1801420C0
inc     r14d
lea     rbx, [rbx+10h]
mov     eax, [rbp+8A0h+var_480]
cmp     r14d, eax
jl      loc_18034C924
jmp     short loc_18034CAEA
mov     eax, [rbp+8A0h+var_480]
test    eax, eax
jz      loc_18034CBA8
lea     rcx, [rbp+8A0h+var_880]
call    sub_180407140
test    al, al
jnz     loc_18034CBA8
xor     edx, edx; Val
mov     r8d, 400h; Size
lea     rcx, [rbp+8A0h+var_470]; void *
call    memset
lea     rax, [rbp+8A0h+var_468]
xchg    ax, ax
mov     [rax-8], rdi
mov     [rax], rdi
lea     rax, [rax+10h]
sub     rsi, 1
jnz     short loc_18034CB20
mov     [rbp+8A0h+var_70], edi
mov     [rbp+8A0h+var_6C], sil
lea     rcx, [rbp+8A0h+var_880]
lea     rax, [rbp+8A0h+var_470]
mov     edx, 8
xchg    ax, ax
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
jnz     short loc_18034CB50
mov     rax, [rax]
mov     [rcx], rax
mov     qword ptr [rsp+9A0h+var_980], r12
lea     rdx, aAzimuth; "azimuth"
lea     rcx, [rsp+9A0h+var_980]
call    sub_18034C020
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm0
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_1800324F0
nop
lea     rdx, aManualazimuth; "manualAzimuth"
lea     rcx, [rsp+9A0h+var_968]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8F0]
lea     r8, [rsp+9A0h+var_968]
lea     rdx, [rbp+8A0h+var_8B0]
mov     rcx, r12
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm7, xmm0
lea     rdx, aElevation; "elevation"
lea     rcx, [rsp+9A0h+var_980]
call    sub_18034C020
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm0
lea     rcx, [rbp+8A0h+var_8D0]
call    sub_1800324F0
nop
lea     rdx, aManualelevatio; "manualElevation"
lea     rcx, [rsp+9A0h+var_960]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8D0]
lea     r8, [rsp+9A0h+var_960]
lea     rdx, [rbp+8A0h+var_8A0]
mov     rcx, r12
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm6, xmm0
lea     rdx, aSourcedistance; "sourceDistance"
lea     rcx, [rsp+9A0h+var_980]
call    sub_18034C020
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm0
lea     rcx, [rbp+8A0h+var_8C0]
call    sub_1800324F0
nop
lea     rdx, aManualdistance; "manualDistance"
lea     rcx, [rsp+9A0h+var_970]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8C0]
lea     r8, [rsp+9A0h+var_970]
lea     rdx, [rbp+8A0h+var_8E0]
mov     rcx, r12
call    sub_180143E70
movss   [rsp+9A0h+var_980], xmm7
movss   [rsp+9A0h+var_97C], xmm6
mov     rcx, rax
call    sub_180034420
movss   [rsp+9A0h+var_978], xmm0
movss   xmm2, cs:dword_180449CAC
lea     rdx, [rsp+9A0h+var_980]
lea     rcx, [rbp+8A0h+var_890]
call    sub_1801A8C70
movsd   xmm6, qword ptr [rax]
mov     ebx, [rax+8]
lea     rcx, [rbp+8A0h+var_8E0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_970]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8C0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8A0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_960]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8D0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8B0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_968]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
lea     rcx, [rbp+8A0h+var_900]
call    sub_1800324F0
nop
lea     rdx, aOriginx; "originX"
lea     rcx, [rsp+9A0h+var_968]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_900]
lea     r8, [rsp+9A0h+var_968]
lea     rdx, [rbp+8A0h+var_8B0]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm7, xmm0
movaps  xmm1, xmm6
shufps  xmm1, xmm1, 55h ; 'U'
movsd   [rbp+8A0h+var_890], xmm6
cvtss2sd xmm1, xmm1
lea     rcx, [rbp+8A0h+var_8D0]
call    sub_1800324F0
nop
lea     rdx, aOriginy; "originY"
lea     rcx, [rsp+9A0h+var_960]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8D0]
lea     r8, [rsp+9A0h+var_960]
lea     rdx, [rbp+8A0h+var_8A0]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E70
nop
mov     rcx, rax
call    sub_180034420
movaps  xmm6, xmm0
movd    xmm1, ebx
cvtps2pd xmm1, xmm1
lea     rcx, [rbp+8A0h+var_8C0]
call    sub_1800324F0
nop
lea     rdx, aOriginz; "originZ"
lea     rcx, [rsp+9A0h+var_970]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_8C0]
lea     r8, [rsp+9A0h+var_970]
lea     rdx, [rbp+8A0h+var_8E0]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E70
movss   [rsp+9A0h+var_980], xmm7
movss   [rsp+9A0h+var_97C], xmm6
mov     rcx, rax
call    sub_180034420
movss   [rsp+9A0h+var_978], xmm0
lea     rdx, [rsp+9A0h+var_980]
lea     rcx, [rbp+8A0h+var_8F0]
call    sub_1801A8B30
movsd   xmm6, qword ptr [rax]
mov     ebx, [rax+8]
lea     rcx, [rbp+8A0h+var_8E0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_970]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8C0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8A0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_960]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_8D0]
call    sub_180033B40
nop
lea     rcx, [rbp+8A0h+var_8B0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_968]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_900]
call    sub_180033B40
movd    eax, xmm6
xchg    eax, [r15+0DEE8h]
movaps  xmm0, xmm6
shufps  xmm0, xmm0, 55h ; 'U'
movsd   qword ptr [rbp+8A0h+var_8F0], xmm6
movd    eax, xmm0
xchg    eax, [r15+0DEECh]
mov     eax, ebx
xchg    eax, [r15+0DEF0h]
mov     eax, 1
xchg    al, [r15+0DEF8h]
xor     edx, edx
lea     rcx, [rbp+8A0h+var_900]
call    sub_1800324D0
nop
lea     rdx, aGainreference; "gainReference"
lea     rcx, [rsp+9A0h+var_970]
call    sub_18002FF20
nop
lea     r9, [rbp+8A0h+var_900]
lea     r8, [rsp+9A0h+var_970]
lea     rdx, [rbp+8A0h+var_8E0]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E70
mov     [rsp+9A0h+var_980], 42AD3852h
xorps   xmm6, xmm6
mov     [rsp+9A0h+var_958], 0
mov     rcx, rax
call    sub_180034420
movss   dword ptr [rsp+9A0h+var_950], xmm0
call    _fdclass
lea     rdx, [rsp+9A0h+var_950]
lea     rcx, [rsp+9A0h+var_958]
test    ax, ax
cmovg   rdx, rcx
movss   xmm0, dword ptr [rdx]
lea     rcx, [rsp+9A0h+var_958]
comiss  xmm6, xmm0
cmovbe  rcx, rdx
lea     rax, [rsp+9A0h+var_980]
comiss  xmm0, cs:dword_180449CB4
cmovbe  rax, rcx
mov     eax, [rax]
xchg    eax, [r15+0DEF4h]
lea     rcx, [rbp+8A0h+var_8E0]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_970]
call    sub_180032FC0
nop
lea     rcx, [rbp+8A0h+var_900]
call    sub_180033B40
lea     rdx, [rbp+8A0h+var_880]
mov     rcx, r15
call    sub_18034D400
cmp     [rbp+8A0h+var_480], 2
jl      short loc_18034CFE2
mov     dl, 1
lea     rcx, [rbp+8A0h+var_900]
call    sub_180032590
nop
or      edi, 1
mov     [rsp+9A0h+var_980], edi
lea     rdx, aFixedorigin; "fixedOrigin"
lea     rcx, [rsp+9A0h+var_970]
call    sub_18002FF20
nop
or      edi, 2
mov     [rsp+9A0h+var_980], edi
lea     r9, [rbp+8A0h+var_900]
lea     r8, [rsp+9A0h+var_970]
lea     rdx, [rbp+8A0h+var_8E0]
lea     rcx, [rsp+9A0h+var_940]
call    sub_180143E70
or      edi, 4
mov     rcx, rax
call    sub_180034460
test    al, al
jz      short loc_18034CFE2
mov     al, 1
jmp     short loc_18034CFE4
xor     al, al
xchg    al, [r15+0DEF8h]
test    dil, 4
jz      short loc_18034CFFE
and     edi, 0FFFFFFFBh
lea     rcx, [rbp+8A0h+var_8E0]
call    sub_180033B40
nop
test    dil, 2
jz      short loc_18034D012
and     edi, 0FFFFFFFDh
lea     rcx, [rsp+9A0h+var_970]
call    sub_180032FC0
nop
test    dil, 1
jz      short loc_18034D022
lea     rcx, [rbp+8A0h+var_900]
call    sub_180033B40
nop
lea     rcx, [rsp+9A0h+var_940]
call    sub_1801420C0
mov     rcx, [rbp+8A0h+var_60]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+9A0h+var_20]
mov     rbx, [r11+40h]
mov     rsi, [r11+48h]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm8, xmmword ptr [r11-30h]
mov     rsp, r11
pop     r15
pop     r14
pop     r12
pop     rdi
pop     rbp
retn
