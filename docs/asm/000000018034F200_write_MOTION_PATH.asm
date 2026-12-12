; write_MOTION_PATH
; addr 0x18034f200 - 0x180350085  (3717 bytes)
; IDA 9.4 导出

mov     rax, rsp
mov     [rax+18h], rbx
mov     [rax+20h], rsi
push    rbp
push    rdi
push    r13
push    r14
push    r15
lea     rbp, [rax-0D78h]
sub     rsp, 0E50h
movaps  xmmword ptr [rax-38h], xmm6
movaps  xmmword ptr [rax-48h], xmm7
movaps  xmmword ptr [rax-58h], xmm8
movaps  xmmword ptr [rax-68h], xmm9
movaps  xmmword ptr [rax-78h], xmm10
movaps  xmmword ptr [rax-88h], xmm11
movaps  xmmword ptr [rax-98h], xmm12
movaps  xmmword ptr [rax-0A8h], xmm13
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+0D70h+var_B0], rax
mov     rdi, rdx
mov     rbx, rcx
lea     rdx, aMotionPath; "MOTION_PATH"
lea     rcx, [rsp+0E70h+var_E30]
call    sub_18002FF20
nop
lea     r8, [rsp+0E70h+var_E30]
lea     rdx, [rbp+0D70h+var_D78]
mov     rcx, rdi
call    sub_180143790
nop
lea     rcx, [rsp+0E70h+var_E30]
call    sub_180032FC0
cmp     [rbp+0D70h+var_D78], 0
jz      short loc_18034F2AB
xor     r8d, r8d
lea     rdx, [rbp+0D70h+var_D78]
mov     rcx, rdi
call    sub_180144F10
lea     rdx, [rbp+0D70h+var_D50]
mov     rcx, rbx
call    sub_18034C610
movzx   eax, byte ptr [rbx+0DEF8h]
nop
test    al, al
jz      short loc_18034F2E7
mov     eax, [rbx+0DEE8h]
nop
mov     ecx, [rbx+0DEECh]
nop
mov     edx, [rbx+0DEF0h]
nop
movd    xmm0, eax
movd    xmm2, ecx
mov     eax, edx
unpcklps xmm0, xmm2
jmp     short loc_18034F33B
mov     rax, [rbx+12C0h]
mov     r8d, [rax]
nop
mov     rax, [rbx+12C8h]
mov     edx, [rax]
nop
mov     rax, [rbx+12D0h]
mov     ecx, [rax]
nop
mov     dword ptr [rbp+0D70h+var_530], r8d
mov     dword ptr [rbp+0D70h+var_530+4], edx
mov     [rbp+0D70h+var_528], ecx
movss   xmm2, cs:dword_180449CAC
lea     rdx, [rbp+0D70h+var_530]
lea     rcx, [rbp+0D70h+var_500]
call    sub_1801A8C70
movsd   xmm0, qword ptr [rax]
mov     eax, [rax+8]
movsd   [rbp+0D70h+var_530], xmm0
mov     [rbp+0D70h+var_528], eax
movzx   r15d, byte ptr [rbx+0DEF8h]
nop
mov     eax, [rbx+0DEF4h]
nop
movd    xmm12, eax
movzx   eax, byte ptr [rbx+0E360h]
nop
test    al, al
jz      loc_18034FB87
xorps   xmm0, xmm0
movdqu  xmmword ptr [rsp+0E70h+Block+8], xmm0
mov     [rsp+0E70h+var_E10], 0
lea     rsi, [rbx+0D6A8h]
mov     [rbp+0D70h+var_530], rsi
mov     rcx, rsi; lpCriticalSection
call    EnterCriticalSection
nop
lea     rcx, [rbx+0E310h]
lea     rax, [rsp+0E70h+Block+8]
mov     r13, 2AAAAAAAAAAAAAABh
cmp     rax, rcx
jz      short loc_18034F3DD
mov     r9, [rcx]
mov     rcx, [rcx+8]
sub     rcx, r9
mov     rax, r13
imul    rcx
sar     rdx, 2
mov     r8, rdx
shr     r8, 3Fh
add     r8, rdx
mov     rdx, r9
lea     rcx, [rsp+0E70h+Block+8]
call    sub_18034BEB0
mov     eax, [rbx+0E364h]
nop
mov     edx, [rbx+0E368h]
nop
mov     r8d, [rbx+0E36Ch]
nop
movd    xmm6, eax
movd    xmm7, edx
movd    xmm8, r8d
mov     rcx, rsi; lpCriticalSection
call    LeaveCriticalSection
movsd   xmm10, cs:qword_18048F6F8
movsd   [rbp+0D70h+var_DB8], xmm10
xorps   xmm9, xmm9
movsd   [rbp+0D70h+var_DC8], xmm9
mov     rax, [rbx+0E350h]
nop
movq    xmm0, rax
subsd   xmm0, qword ptr [rbx+0E338h]
movsd   [rbp+0D70h+var_DC0], xmm0
lea     rcx, [rbp+0D70h+var_DC8]
lea     rax, [rbp+0D70h+var_DC0]
comisd  xmm9, xmm0
cmovbe  rcx, rax
lea     rax, [rbp+0D70h+var_DB8]
comisd  xmm0, xmm10
cmovbe  rax, rcx
movsd   xmm2, qword ptr [rax]
mov     eax, [rbx+0E364h]
nop
mov     ecx, [rbx+0E368h]
nop
mov     r8d, [rbx+0E36Ch]
nop
mov     rdx, [rsp+0E70h+var_E18]
cmp     [rsp+0E70h+Block+8], rdx
jz      short loc_18034F4E4
movsd   xmm0, qword ptr [rdx-8]
addsd   xmm0, cs:qword_18042F4A8
comisd  xmm2, xmm0
jbe     short loc_18034F4E4
mov     dword ptr [rbp+0D70h+var_520], eax
mov     dword ptr [rbp+0D70h+var_520+4], ecx
mov     dword ptr [rbp+0D70h+var_520+8], r8d
movsd   [rbp+0D70h+var_510], xmm2
cmp     rdx, [rsp+0E70h+var_E10]
jz      short loc_18034F4D3
movups  xmm0, [rbp+0D70h+var_520]
movups  xmmword ptr [rdx], xmm0
movsd   xmm1, [rbp+0D70h+var_510]
movsd   qword ptr [rdx+10h], xmm1
add     [rsp+0E70h+var_E18], 18h
jmp     short loc_18034F4E4
lea     r8, [rbp+0D70h+var_520]
lea     rcx, [rsp+0E70h+Block+8]
call    sub_180064B60
mov     dword ptr [rsp+0E70h+Block], 0
movaps  xmm11, xmm6
unpcklps xmm11, xmm7
movsd   [rbp+0D70h+var_530], xmm11
movss   [rbp+0D70h+var_528], xmm8
lea     rax, [rsp+0E70h+Block]
mov     [rsp+0E70h+Reserved], rax
movss   xmm3, cs:dword_180439B50
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+Block+8]
lea     rcx, [rbp+0D70h+var_940]
call    sub_180406AA0
lea     rcx, [rbp+0D70h+var_4C0]
mov     esi, 8
mov     edx, esi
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
jnz     short loc_18034F540
mov     rax, [rax]
mov     [rcx], rax
lea     rcx, [rbp+0D70h+var_4C0]
call    sub_180407140
test    al, al
jz      loc_18034FB10
lea     rcx, [rbp+0D70h+var_D50]
lea     rax, [rbp+0D70h+var_4C0]
nop     word ptr [rax+rax+00000000h]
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
sub     rsi, 1
jnz     short loc_18034F5C0
mov     rax, [rax]
mov     [rcx], rax
mov     r15b, 1
mov     eax, [rbx+0E374h]
nop
movd    xmm12, eax
movaps  xmm1, xmm9
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aMotioneditx; "motionEditX"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
movaps  xmm1, xmm9
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aMotionedity; "motionEditY"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
movaps  xmm1, xmm9
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aMotioneditz; "motionEditZ"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aMotionreferenc; "motionReferenceX"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm7
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aMotionreferenc_0; "motionReferenceY"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm8
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aMotionreferenc_1; "motionReferenceZ"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
movsd   [rbp+0D70h+var_530], xmm11
movss   [rbp+0D70h+var_528], xmm8
lea     rdx, [rbp+0D70h+var_530]
lea     rcx, [rbp+0D70h+var_500]
call    sub_1801B07A0
movsd   xmm9, qword ptr [rax]
lea     rcx, aAzimuth; "azimuth"
mov     [rbp+0D70h+var_DB0], rcx
lea     rcx, aElevation; "elevation"
mov     [rbp+0D70h+var_DA8], rcx
lea     rcx, aSourcedistance; "sourceDistance"
mov     [rbp+0D70h+var_DA0], rcx
lea     rcx, aControlsource; "controlSource"
mov     [rbp+0D70h+var_D98], rcx
lea     rcx, aMotionpaused; "motionPaused"
mov     [rbp+0D70h+var_D90], rcx
lea     rcx, aPathmode; "pathMode"
mov     [rbp+0D70h+var_D88], rcx
lea     rcx, aDuration; "duration"
mov     [rbp+0D70h+var_D80], rcx
movsd   [rbp+0D70h+var_530], xmm9
movss   dword ptr [rbp+0D70h+var_520], xmm9
movss   xmm11, dword ptr [rbp+0D70h+var_530+4]
movss   dword ptr [rbp+0D70h+var_520+4], xmm11
movss   xmm13, dword ptr [rax+8]
movss   dword ptr [rbp+0D70h+var_520+8], xmm13
mov     dword ptr [rbp+0D70h+var_520+0Ch], 3F800000h
mov     dword ptr [rbp+0D70h+var_510], 3F800000h
mov     dword ptr [rbp+0D70h+var_510+4], 3F800000h
movsd   qword ptr [rbp+0D70h+var_500], xmm10
movsd   xmm1, cs:qword_18047F750
movsd   [rbp+0D70h+var_530], xmm1
mov     rax, [rsp+0E70h+var_E18]
add     rax, 0FFFFFFFFFFFFFFF8h
movsd   xmm0, qword ptr [rax]
lea     rcx, [rbp+0D70h+var_530]
comisd  xmm1, xmm0
cmovbe  rcx, rax
lea     rax, [rbp+0D70h+var_500]
comisd  xmm0, xmm10
cmovbe  rax, rcx
movsd   xmm0, qword ptr [rax]
cvtpd2ps xmm0, xmm0
movss   [rbp+0D70h+var_508], xmm0
xor     ebx, ebx
nop     dword ptr [rax+00h]
mov     rdx, [rbp+rbx*8+0D70h+var_DB0]
lea     rcx, [rbp+0D70h+var_530]
call    sub_180032530
nop
lea     rdx, aId; "id"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
lea     r9, [rbp+0D70h+var_530]
lea     r8, [rsp+0E70h+var_E40]
lea     rdx, [rbp+0D70h+var_DE8]
mov     rcx, rdi
call    sub_180143A60
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
cmp     [rbp+0D70h+var_DE8], 0
jz      short loc_18034F9F7
movss   xmm1, dword ptr [rbp+rbx*4+0D70h+var_520]
cvtps2pd xmm1, xmm1
lea     rcx, [rbp+0D70h+var_500]
call    sub_1800324F0
nop
lea     rdx, aValue; "value"
lea     rcx, [rsp+0E70h+var_E38]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_500]
lea     rdx, [rsp+0E70h+var_E38]
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E38]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_500]
call    sub_180033B40
nop
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_1801420C0
inc     rbx
cmp     rbx, 7
jl      loc_18034F940
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm9
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aManualazimuth; "manualAzimuth"
lea     rcx, [rsp+0E70h+var_E38]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E38]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E38]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm11
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aManualelevatio; "manualElevation"
lea     rcx, [rsp+0E70h+var_E38]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E38]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E38]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm13
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aManualdistance; "manualDistance"
lea     rcx, [rsp+0E70h+var_E38]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E38]
mov     rcx, rdi
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E38]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
nop
mov     r8, [rsp+0E70h+Block+8]
test    r8, r8
jz      loc_18034FBA0
mov     rcx, [rsp+0E70h+var_E10]
sub     rcx, r8
mov     rax, r13
imul    rcx
sar     rdx, 2
mov     rax, rdx
shr     rax, 3Fh
add     rdx, rax
lea     rdx, [rdx+rdx*2]
shl     rdx, 3
mov     rax, r8
cmp     rdx, 1000h
jb      short loc_18034FB7D
add     rdx, 27h ; '''
mov     r8, [r8-8]
sub     rax, r8
sub     rax, 8
cmp     rax, 1Fh
jbe     short loc_18034FB7D
mov     [rsp+0E70h+Reserved], 0; Reserved
xor     r9d, r9d; LineNo
xor     r8d, r8d; FileName
xor     edx, edx; FunctionName
xor     ecx, ecx; Expression
call    cs:_invoke_watson; api-ms-win-crt-runtime-l1-1-0
db 0CCh
mov     rcx, r8; Block
call    j_j_free_0
jmp     short loc_18034FBA0
movss   xmm8, [rbp+0D70h+var_528]
movss   xmm7, dword ptr [rbp+0D70h+var_530+4]
movss   xmm6, dword ptr [rbp+0D70h+var_530]
lea     rdx, aMotionPath; "MOTION_PATH"
lea     rcx, [rsp+0E70h+var_E38]
call    sub_18002FF20
nop
lea     rdx, [rsp+0E70h+var_E38]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180141C50
nop
lea     rcx, [rsp+0E70h+var_E38]
call    sub_180032FC0
mov     edx, 2
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324D0
nop
lea     rdx, aSchema; "schema"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
lea     rdx, aOffsetFromPath; "offset-from-path-origin"
lea     rcx, [rbp+0D70h+var_530]
call    sub_180032530
nop
lea     rdx, aCoordinatespac; "coordinateSpace"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
movzx   edx, r15b
lea     rcx, [rbp+0D70h+var_530]
call    sub_180032590
nop
lea     rdx, aFixedorigin; "fixedOrigin"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aOriginx; "originX"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm7
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aOriginy; "originY"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm8
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aOriginz; "originZ"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm12
lea     rcx, [rbp+0D70h+var_530]
call    sub_1800324F0
nop
lea     rdx, aGainreference; "gainReference"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_530]
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180033B40
mov     eax, [rbp+0D70h+var_950]
test    eax, eax
jle     loc_18035000D
lea     rbx, [rbp+0D70h+var_D50]
mov     esi, eax
xchg    ax, ax
movups  xmm6, xmmword ptr [rbx]
lea     rdx, aNode; "NODE"
lea     rcx, [rsp+0E70h+var_E40]
call    sub_18002FF20
nop
lea     rdx, [rsp+0E70h+var_E40]
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_180141C50
nop
lea     rcx, [rsp+0E70h+var_E40]
call    sub_180032FC0
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
lea     rcx, [rbp+0D70h+var_4F0]
call    sub_1800324F0
nop
lea     rdx, asc_18043E1F4; "x"
lea     rcx, [rsp+0E70h+var_E30]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_4F0]
lea     rdx, [rsp+0E70h+var_E30]
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+var_E30]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_4F0]
call    sub_180033B40
movaps  xmm0, xmm6
shufps  xmm0, xmm6, 55h ; 'U'
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm0
lea     rcx, [rbp+0D70h+var_4E0]
call    sub_1800324F0
nop
lea     rdx, aY_1; "y"
lea     rcx, [rsp+0E70h+Block]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_4E0]
lea     rdx, [rsp+0E70h+Block]
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_180145990
nop
lea     rcx, [rsp+0E70h+Block]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_4E0]
call    sub_180033B40
movaps  xmm0, xmm6
shufps  xmm0, xmm6, 0AAh
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm0
lea     rcx, [rbp+0D70h+var_4D0]
call    sub_1800324F0
nop
lea     rdx, aZ_0; "z"
lea     rcx, [rbp+0D70h+var_500]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_4D0]
lea     rdx, [rbp+0D70h+var_500]
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_180145990
nop
lea     rcx, [rbp+0D70h+var_500]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_4D0]
call    sub_180033B40
shufps  xmm6, xmm6, 0FFh
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
lea     rcx, [rbp+0D70h+var_520]
call    sub_1800324F0
nop
lea     rdx, aTime; "time"
lea     rcx, [rbp+0D70h+var_530]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+0D70h+var_520]
lea     rdx, [rbp+0D70h+var_530]
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_180145990
nop
lea     rcx, [rbp+0D70h+var_530]
call    sub_180032FC0
nop
lea     rcx, [rbp+0D70h+var_520]
call    sub_180033B40
xor     r8d, r8d
lea     rdx, [rbp+0D70h+var_DE8]
lea     rcx, [rsp+0E70h+var_E08]
call    sub_180142E10
nop
lea     rcx, [rbp+0D70h+var_DE8]
call    sub_1801420C0
lea     rbx, [rbx+10h]
sub     rsi, 1
jnz     loc_18034FE40
xor     r8d, r8d
lea     rdx, [rsp+0E70h+var_E08]
mov     rcx, rdi
call    sub_180142E10
nop
lea     rcx, [rsp+0E70h+var_E08]
call    sub_1801420C0
nop
lea     rcx, [rbp+0D70h+var_D78]
call    sub_1801420C0
mov     rcx, [rbp+0D70h+var_B0]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+0E70h+var_20]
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
mov     rsp, r11
pop     r15
pop     r14
pop     r13
pop     rdi
pop     rbp
retn
