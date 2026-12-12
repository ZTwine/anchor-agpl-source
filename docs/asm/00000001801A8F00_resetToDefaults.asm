; resetToDefaults
; addr 0x1801a8f00 - 0x1801a9338  (1080 bytes)
; IDA 9.4 导出

mov     [rsp+arg_8], rbx
push    rbp
push    rsi
push    rdi
sub     rsp, 50h
movaps  [rsp+68h+var_28], xmm7
movaps  [rsp+68h+var_38], xmm8
movaps  [rsp+68h+var_48], xmm9
mov     edi, r8d
mov     rbx, rcx
mov     [rsp+68h+arg_0], rcx
add     rcx, 0CCA8h; lpCriticalSection
call    EnterCriticalSection
mov     edx, [rbx+0CCD8h]
lea     eax, [rdx+1]
mov     [rbx+0CCD8h], eax
test    edx, edx
jnz     short loc_1801A8F4E
lock inc dword ptr [rbx+0CE80h]
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aControlsource; "controlSource"
mov     rcx, rbx
call    sub_1801AD550
lea     r9, aChoosescene; "chooseScene"
xorps   xmm2, xmm2
lea     rdx, aMotionpaused; "motionPaused"
mov     rcx, rbx
call    sub_1801AD550
xor     ebp, ebp
mov     eax, ebp
xchg    al, [rbx+0E360h]
mov     ecx, 1
mov     eax, ecx
xchg    al, [rbx+0D45Bh]
xchg    cl, [rbx+0D45Ch]
mov     eax, ebp
xchg    al, [rbx+0D45Dh]
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aInnovationfami; "innovationFamily"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aSpatialextensi; "spatialExtension"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aScene; "scene"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aRecipe; "recipe"
mov     rcx, rbx
call    sub_1801AD550
movd    xmm2, edi
cvtdq2ps xmm2, xmm2
xor     r9d, r9d
lea     rdx, aMode; "mode"
mov     rcx, rbx
call    sub_1801AD550
cmp     edi, 5
jnz     short loc_1801A901D
movss   xmm2, cs:flt_180439BA0
jmp     short loc_1801A9020
xorps   xmm2, xmm2
lea     r9, aChoosescene; "chooseScene"
lea     rdx, aMotion; "motion"
mov     rcx, rbx
call    sub_1801AD550
lea     r9, aChoosescene; "chooseScene"
xorps   xmm2, xmm2
lea     rdx, aPathmode; "pathMode"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movss   xmm7, cs:dword_18042DDB4
movaps  xmm2, xmm7
lea     rdx, aSourcemode; "sourceMode"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aExtent; "extent"
mov     rcx, rbx
call    sub_1801AD550
test    edi, edi
jz      short loc_1801A9092
lea     eax, [rdi-3]
cmp     eax, 1
jbe     short loc_1801A9092
xorps   xmm2, xmm2
jmp     short loc_1801A9095
movaps  xmm2, xmm7
xor     r9d, r9d
lea     rdx, aEnvironment; "environment"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aMotionloop; "motionLoop"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aSync; "sync"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aHeading; "heading"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aReverse; "reverse"
mov     rcx, rbx
call    sub_1801AD550
cmp     edi, 5
jnz     short loc_1801A910A
movss   xmm2, cs:dword_1804423AC
jmp     short loc_1801A9112
movss   xmm2, cs:dword_1804423BC
xor     r9d, r9d
lea     rdx, aDuration; "duration"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movaps  xmm2, xmm7
lea     rdx, aClosest; "closest"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aOrbitcenter; "orbitCenter"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aOrbitstart; "orbitStart"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aOrbittilt; "orbitTilt"
mov     rcx, rbx
call    sub_1801AD550
movss   xmm8, cs:dword_180439BB8
xorps   xmm9, xmm9
cmp     edi, 1
jz      short loc_1801A91BB
cmp     edi, 2
jnz     short loc_1801A9195
movaps  xmm8, xmm7
jmp     short loc_1801A91BB
cmp     edi, 3
jnz     short loc_1801A91A0
xorps   xmm8, xmm8
jmp     short loc_1801A91BE
movaps  xmm0, xmm8
xorps   xmm8, xmm8
cmp     edi, 4
jnz     short loc_1801A91B3
movaps  xmm9, xmm7
jmp     short loc_1801A91BB
movaps  xmm7, xmm0
cmp     edi, 5
jnz     short loc_1801A91BE
xorps   xmm7, xmm7
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aStartx; "startX"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movss   xmm2, cs:dword_180442314
lea     rdx, aStarty; "startY"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movss   xmm2, cs:dword_180449CD0
lea     rdx, aStartz; "startZ"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
xorps   xmm2, xmm2
lea     rdx, aEndx; "endX"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movss   xmm2, cs:dword_180442314
lea     rdx, aEndy; "endY"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movss   xmm2, cs:dword_180449CA4
lea     rdx, aEndz; "endZ"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movaps  xmm2, xmm8
lea     rdx, aPosx; "posX"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movaps  xmm2, xmm9
lea     rdx, aPosy; "posY"
mov     rcx, rbx
call    sub_1801AD550
xor     r9d, r9d
movaps  xmm2, xmm7
lea     rdx, aPosz; "posZ"
mov     rcx, rbx
call    sub_1801AD550
lea     rcx, [rbx+0CCA8h]; lpCriticalSection
call    EnterCriticalSection
mov     ecx, [rbx+0CCD8h]
lea     eax, [rcx+1]
mov     [rbx+0CCD8h], eax
test    ecx, ecx
jnz     short loc_1801A92B7
lock inc dword ptr [rbx+0CE80h]
mov     rax, [rbx+0D438h]
nop
xchg    rax, [rbx+0D430h]
mov     eax, ebp
xchg    eax, [rbx+0D424h]
xchg    ebp, [rbx+0D428h]
lock inc dword ptr [rbx+0D42Ch]
lock inc dword ptr [rbx+0D44Ch]
sub     dword ptr [rbx+0CCD8h], 1
jnz     short loc_1801A92F2
lock inc dword ptr [rbx+0CE80h]
lea     rcx, [rbx+0CCA8h]; lpCriticalSection
call    LeaveCriticalSection
nop
sub     dword ptr [rbx+0CCD8h], 1
jnz     short loc_1801A930F
lock inc dword ptr [rbx+0CE80h]
lea     rcx, [rbx+0CCA8h]; lpCriticalSection
mov     rbx, [rsp+68h+arg_8]
movaps  xmm7, [rsp+68h+var_28]
movaps  xmm8, [rsp+68h+var_38]
movaps  xmm9, [rsp+68h+var_48]
add     rsp, 50h
pop     rdi
pop     rsi
pop     rbp
jmp     LeaveCriticalSection
