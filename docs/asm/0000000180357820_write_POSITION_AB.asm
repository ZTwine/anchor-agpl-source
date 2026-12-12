; write_POSITION_AB
; addr 0x180357820 - 0x180357ac4  (676 bytes)
; IDA 9.4 导出

mov     [rsp-8+arg_10], rbx
push    rbp
push    rsi
push    rdi
push    r14
push    r15
lea     rbp, [rsp-20h]
sub     rsp, 120h
movaps  [rsp+140h+var_30], xmm6
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+40h+var_40], rax
mov     rdi, rdx
mov     rsi, rcx
lea     rdx, aPositionAb; "POSITION_AB"
lea     rcx, [rsp+140h+var_120]
call    sub_18002FF20
nop
lea     r8, [rsp+140h+var_120]
lea     rdx, [rbp+40h+var_B0]
mov     rcx, rdi
call    sub_180143790
nop
lea     rcx, [rsp+140h+var_120]
call    sub_180032FC0
cmp     [rbp+40h+var_B0], 0
jz      short loc_180357898
xor     r8d, r8d
lea     rdx, [rbp+40h+var_B0]
mov     rcx, rdi
call    sub_180144F10
lea     rdx, aPositionAb; "POSITION_AB"
lea     rcx, [rsp+140h+var_118]
call    sub_18002FF20
nop
lea     rdx, [rsp+140h+var_118]
lea     rcx, [rsp+140h+var_D0]
call    sub_180141C50
nop
lea     rcx, [rsp+140h+var_118]
call    sub_180032FC0
xor     r14d, r14d
lea     r15, [rsi+11D4h]
xchg    ax, ax
lea     rdx, aSlot; "SLOT"
lea     rcx, [rsp+140h+var_120]
call    sub_18002FF20
nop
lea     rdx, [rsp+140h+var_120]
lea     rcx, [rsp+140h+var_F0]
call    sub_180141C50
nop
lea     rcx, [rsp+140h+var_120]
call    sub_180032FC0
movsd   xmm6, qword ptr [r15]
mov     ebx, [r15+8]
movzx   edx, byte ptr [rsi+r14+11ECh]
lea     rcx, [rbp+40h+var_80]
call    sub_180032590
nop
lea     rdx, aValid; "valid"
lea     rcx, [rsp+140h+var_110]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+40h+var_80]
lea     rdx, [rsp+140h+var_110]
lea     rcx, [rsp+140h+var_F0]
call    sub_180145990
nop
lea     rcx, [rsp+140h+var_110]
call    sub_180032FC0
nop
lea     rcx, [rbp+40h+var_80]
call    sub_180033B40
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm6
lea     rcx, [rbp+40h+var_70]
call    sub_1800324F0
nop
lea     rdx, aAzimuth; "azimuth"
lea     rcx, [rsp+140h+var_108]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+40h+var_70]
lea     rdx, [rsp+140h+var_108]
lea     rcx, [rsp+140h+var_F0]
call    sub_180145990
nop
lea     rcx, [rsp+140h+var_108]
call    sub_180032FC0
nop
lea     rcx, [rbp+40h+var_70]
call    sub_180033B40
movaps  xmm0, xmm6
shufps  xmm0, xmm0, 55h ; 'U'
xorps   xmm1, xmm1
cvtss2sd xmm1, xmm0
lea     rcx, [rbp+40h+var_60]
call    sub_1800324F0
nop
lea     rdx, aElevation; "elevation"
lea     rcx, [rsp+140h+var_100]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+40h+var_60]
lea     rdx, [rsp+140h+var_100]
lea     rcx, [rsp+140h+var_F0]
call    sub_180145990
nop
lea     rcx, [rsp+140h+var_100]
call    sub_180032FC0
nop
lea     rcx, [rbp+40h+var_60]
call    sub_180033B40
movd    xmm0, ebx
cvtps2pd xmm1, xmm0
lea     rcx, [rbp+40h+var_50]
call    sub_1800324F0
nop
lea     rdx, aDistance; "distance"
lea     rcx, [rsp+140h+var_F8]
call    sub_18002FF20
nop
xor     r9d, r9d
lea     r8, [rbp+40h+var_50]
lea     rdx, [rsp+140h+var_F8]
lea     rcx, [rsp+140h+var_F0]
call    sub_180145990
nop
lea     rcx, [rsp+140h+var_F8]
call    sub_180032FC0
nop
lea     rcx, [rbp+40h+var_50]
call    sub_180033B40
xor     r8d, r8d
lea     rdx, [rsp+140h+var_F0]
lea     rcx, [rsp+140h+var_D0]
call    sub_180142E10
nop
lea     rcx, [rsp+140h+var_F0]
call    sub_1801420C0
inc     r14
lea     r15, [r15+0Ch]
cmp     r14, 2
jl      loc_1803578D0
xor     r8d, r8d
lea     rdx, [rsp+140h+var_D0]
mov     rcx, rdi
call    sub_180142E10
nop
lea     rcx, [rsp+140h+var_D0]
call    sub_1801420C0
nop
lea     rcx, [rbp+40h+var_B0]
call    sub_1801420C0
mov     rcx, [rbp+40h+var_40]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
mov     rbx, [rsp+140h+arg_10]
movaps  xmm6, [rsp+140h+var_30]
add     rsp, 120h
pop     r15
pop     r14
pop     rdi
pop     rsi
pop     rbp
retn
