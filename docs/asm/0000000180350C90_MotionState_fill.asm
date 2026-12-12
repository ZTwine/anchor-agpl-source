; MotionState_fill
; addr 0x180350c90 - 0x180351264  (1492 bytes)
; 由 IDA 9.4 导出

mov     rax, rsp
mov     [rax+18h], rbx
mov     [rax+20h], rbp
push    rsi
push    rdi
push    r14
sub     rsp, 470h
movaps  xmmword ptr [rax-28h], xmm6
movaps  xmmword ptr [rax-38h], xmm7
movaps  xmmword ptr [rax-48h], xmm8
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rsp+488h+var_58], rax
movzx   ebp, r8b
mov     rbx, rdx
mov     rsi, rcx
xor     r14d, r14d
mov     [rdx], r14d
mov     dword ptr [rdx+4], 4
mov     [rdx+8], r14w
mov     [rdx+0Ah], r14b
mov     [rdx+0Ch], r14
mov     [rdx+14h], r14d
mov     dword ptr [rdx+18h], 3F800000h
mov     dword ptr [rdx+1Ch], 41000000h
mov     qword ptr [rdx+20h], 40400000h
mov     [rdx+28h], r14d
mov     qword ptr [rdx+2Ch], 3F800000h
mov     dword ptr [rdx+34h], 3E99999Ah
mov     dword ptr [rdx+38h], 0C1A00000h
mov     [rdx+3Ch], r14d
mov     dword ptr [rdx+40h], 3E99999Ah
mov     dword ptr [rdx+44h], 41A00000h
mov     [rdx+48h], r14b
mov     [rdx+4Ch], r14
mov     [rdx+54h], r14b
mov     [rdx+58h], r14
mov     [rdx+60h], r14
mov     dword ptr [rdx+68h], 0BF800000h
mov     [rdx+6Ch], r14
mov     [rdx+74h], r14d
mov     dword ptr [rdx+78h], 3F800000h
mov     dword ptr [rdx+7Ch], 40A00000h
mov     dword ptr [rdx+80h], 3F800000h
mov     dword ptr [rdx+84h], 42B40000h
mov     dword ptr [rdx+88h], 40000000h
mov     [rdx+90h], r14
mov     [rdx+98h], r14
mov     [rdx+0A0h], r14d
lea     rdi, [rdx+0A4h]
xor     edx, edx; Val
mov     r8d, 400h; Size
mov     rcx, rdi; void *
call    memset
mov     ecx, 40h ; '@'
lea     rax, [rbx+0ACh]
nop     word ptr [rax+rax+00000000h]
mov     [rax-8], r14
mov     [rax], r14
lea     rax, [rax+10h]
sub     rcx, 1
jnz     short loc_180350DC0
mov     [rbx+4A4h], r14d
mov     [rbx+4A8h], cl
lea     rdx, aMotionsync; "motionSync"
mov     rcx, rsi
call    sub_1801AB980
movss   xmm8, cs:dword_18042DDB0
comiss  xmm0, xmm8
setnbe  al
mov     [rbx+9], al
lea     rdx, aMotionsync; "motionSync"
mov     rcx, rsi
call    sub_1801AB980
cvttss2si eax, xmm0
inc     eax
mov     [rbx+4], eax
mov     eax, [rsi+0D404h]
nop
mov     ecx, [rsi+0D408h]
nop
mov     edx, [rsi+0D40Ch]
nop
mov     [rbx+0Ch], eax
mov     [rbx+10h], ecx
mov     [rbx+14h], edx
mov     eax, [rsi+0D41Ch]
nop
mov     [rbx+18h], eax
lea     rdx, aMotion; "motion"
mov     rcx, rsi
call    sub_1801AB980
cvttss2si eax, xmm0
mov     [rbx], eax
lea     rdx, aDuration; "duration"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+1Ch], xmm0
lea     rdx, aMotionloop; "motionLoop"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm0, xmm8
setnbe  al
mov     [rbx+8], al
lea     rdx, aReverse; "reverse"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm0, xmm8
setnbe  al
mov     [rbx+0Ah], al
lea     rdx, aRadius; "radius"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+20h], xmm0
lea     rdx, aMotionheight; "motionHeight"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+24h], xmm0
lea     rdx, aHeading; "heading"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+28h], xmm0
lea     rdx, aClosest; "closest"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+2Ch], xmm0
lea     rdx, aStartx; "startX"
mov     rcx, rsi
call    sub_1801AB980
movaps  xmm7, xmm0
lea     rdx, aStarty; "startY"
mov     rcx, rsi
call    sub_1801AB980
movaps  xmm6, xmm0
lea     rdx, aStartz; "startZ"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+30h], xmm7
movss   dword ptr [rbx+34h], xmm6
movss   dword ptr [rbx+38h], xmm0
lea     rdx, aEndx; "endX"
mov     rcx, rsi
call    sub_1801AB980
movaps  xmm7, xmm0
lea     rdx, aEndy; "endY"
mov     rcx, rsi
call    sub_1801AB980
movaps  xmm6, xmm0
lea     rdx, aEndz; "endZ"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+3Ch], xmm7
movss   dword ptr [rbx+40h], xmm6
movss   dword ptr [rbx+44h], xmm0
movzx   eax, byte ptr [rsi+0D45Ch]
nop
test    al, al
jz      short loc_180350F94
lea     rdx, aOrbitcenter; "orbitCenter"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm8, xmm0
jbe     short loc_180350F94
mov     al, 1
jmp     short loc_180350F96
xor     al, al
mov     [rbx+48h], al
lea     rdx, aOrbitstart; "orbitStart"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+4Ch], xmm0
lea     rdx, aOrbittilt; "orbitTilt"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+50h], xmm0
lea     rdx, [rsp+488h+var_468]
mov     rcx, rsi
call    sub_18034C610
mov     ecx, 8
nop     dword ptr [rax+00h]
nop     word ptr [rax+rax+00000000h]
movups  xmm0, xmmword ptr [rax]
movups  xmmword ptr [rdi], xmm0
movups  xmm1, xmmword ptr [rax+10h]
movups  xmmword ptr [rdi+10h], xmm1
movups  xmm0, xmmword ptr [rax+20h]
movups  xmmword ptr [rdi+20h], xmm0
movups  xmm1, xmmword ptr [rax+30h]
movups  xmmword ptr [rdi+30h], xmm1
movups  xmm0, xmmword ptr [rax+40h]
movups  xmmword ptr [rdi+40h], xmm0
movups  xmm1, xmmword ptr [rax+50h]
movups  xmmword ptr [rdi+50h], xmm1
movups  xmm0, xmmword ptr [rax+60h]
movups  xmmword ptr [rdi+60h], xmm0
lea     rdi, [rdi+80h]
movups  xmm1, xmmword ptr [rax+70h]
movups  xmmword ptr [rdi-10h], xmm1
lea     rax, [rax+80h]
sub     rcx, 1
jnz     short loc_180350FE0
mov     rax, [rax]
mov     [rdi], rax
lea     rdx, aPathsmooth; "pathSmooth"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm0, xmm8
setnbe  al
mov     [rbx+4A8h], al
lea     rdx, aPathmode; "pathMode"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm0, xmm8
jbe     short loc_180351078
cmp     dword ptr [rbx+4A4h], 2
jl      short loc_180351078
mov     dword ptr [rbx], 5
lea     rdx, aMotionmodel; "motionModel"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm0, xmm8
setnbe  al
mov     [rbx+54h], al
mov     eax, [rsi+0D440h]
nop
mov     ecx, [rsi+0D444h]
nop
mov     edx, [rsi+0D448h]
nop
mov     [rbx+60h], eax
mov     [rbx+64h], ecx
mov     [rbx+68h], edx
lea     rdx, aCenterx; "centerX"
mov     rcx, rsi
call    sub_1801AB980
movaps  xmm7, xmm0
lea     rdx, aCentery; "centerY"
mov     rcx, rsi
call    sub_1801AB980
movaps  xmm6, xmm0
lea     rdx, aCenterz; "centerZ"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+6Ch], xmm7
movss   dword ptr [rbx+70h], xmm6
movss   dword ptr [rbx+74h], xmm0
mov     eax, [rsi+0D424h]
nop
mov     [rbx+98h], eax
mov     eax, [rsi+0D42Ch]
nop
mov     [rbx+0A0h], eax
movzx   eax, byte ptr [rsi+0CBD8h]
nop
test    al, al
jz      short loc_18035111F
mov     eax, [rsi+0BF08h]
jmp     short loc_180351125
mov     eax, [rsi+0D428h]
nop
mov     [rbx+9Ch], eax
mov     rax, [rsi+0D430h]
nop
mov     [rbx+90h], rax
lea     rdx, aMotionplayback; "motionPlayback"
mov     rcx, rsi
call    sub_1801AB980
cvttss2si eax, xmm0
mov     [rbx+58h], eax
lea     rdx, aMotioneasing; "motionEasing"
mov     rcx, rsi
call    sub_1801AB980
cvttss2si eax, xmm0
mov     [rbx+5Ch], eax
lea     rdx, aRadiusend; "radiusEnd"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+78h], xmm0
lea     rdx, aHeightend; "heightEnd"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+7Ch], xmm0
lea     rdx, aTurns; "turns"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+80h], xmm0
lea     rdx, aSweepend; "sweepEnd"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+84h], xmm0
lea     rdx, aFigurewidth; "figureWidth"
mov     rcx, rsi
call    sub_1801AB980
movss   dword ptr [rbx+88h], xmm0
lea     rdx, aMotionshape; "motionShape"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm0, xmm8
jbe     short loc_180351201
lea     rdx, aMotionshape; "motionShape"
mov     rcx, rsi
call    sub_1801AB980
cvttss2si eax, xmm0
add     eax, 5
mov     [rbx], eax
movzx   edx, byte ptr [rsi+0E360h]
nop
test    dl, dl
jnz     short loc_180351227
test    bpl, bpl
jz      short loc_18035122A
lea     rdx, aMotionenabled; "motionEnabled"
mov     rcx, rsi
call    sub_1801AB980
comiss  xmm8, xmm0
jbe     short loc_18035122A
mov     [rbx], r14d
mov     rax, rbx
mov     rcx, [rsp+488h+var_58]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+488h+var_18]
mov     rbx, [r11+30h]
mov     rbp, [r11+38h]
movaps  xmm6, xmmword ptr [r11-10h]
movaps  xmm7, xmmword ptr [r11-20h]
movaps  xmm8, xmmword ptr [r11-30h]
mov     rsp, r11
pop     r14
pop     rdi
pop     rsi
retn
