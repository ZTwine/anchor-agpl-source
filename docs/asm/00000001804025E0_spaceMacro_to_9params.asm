; spaceMacro_to_9params
; addr 0x1804025e0 - 0x18040274d  (365 bytes)
; 由 IDA 9.4 导出

movss   [rsp+arg_8], xmm1
push    rbx
sub     rsp, 30h
movaps  [rsp+38h+var_18], xmm6
movaps  xmm0, xmm1; X
movaps  xmm6, xmm1
mov     rbx, rcx
call    _fdclass
movss   xmm4, cs:dword_18042DDB4
test    ax, ax
jg      short loc_180402641
lea     rax, [rsp+38h+arg_8]
mov     [rsp+38h+arg_10], 3F800000h
xorps   xmm0, xmm0
mov     [rsp+38h+arg_0], 0
comiss  xmm0, xmm6
lea     rdx, [rsp+38h+arg_0]
cmovbe  rdx, rax
lea     rax, [rsp+38h+arg_10]
comiss  xmm6, xmm4
cmovbe  rax, rdx
movss   xmm3, dword ptr [rax]
jmp     short loc_180402644
xorps   xmm3, xmm3
movaps  xmm6, [rsp+38h+var_18]
movaps  xmm1, xmm3
mulss   xmm1, cs:dword_180442320
movaps  xmm2, xmm3
mov     rax, rbx
mulss   xmm2, cs:dword_180439B60
movaps  xmm0, xmm4
subss   xmm0, xmm1
movaps  xmm1, xmm3
mulss   xmm1, cs:dword_18044DFA4
movss   dword ptr [rbx], xmm0
movaps  xmm0, xmm4
subss   xmm0, xmm2
movaps  xmm2, xmm3
mulss   xmm2, cs:dword_18048C510
addss   xmm2, cs:dword_1804423A8
movss   dword ptr [rbx+4], xmm0
movaps  xmm0, xmm4
subss   xmm0, xmm1
movaps  xmm1, xmm3
mulss   xmm1, cs:dword_180788A90
movss   dword ptr [rbx+0Ch], xmm2
addss   xmm1, cs:dword_18044DFAC
movss   dword ptr [rbx+8], xmm0
movaps  xmm0, xmm3
mulss   xmm0, cs:dword_180496DAC
movss   dword ptr [rbx+14h], xmm1
movaps  xmm1, xmm3
addss   xmm0, cs:dword_18048F480
mulss   xmm1, cs:dword_180439B54
movss   dword ptr [rbx+10h], xmm0
movaps  xmm0, xmm3
mulss   xmm0, cs:dword_180496C40
movss   dword ptr [rbx+1Ch], xmm1
movss   xmm1, cs:dword_180788A98
movss   dword ptr [rbx+18h], xmm0
movaps  xmm0, xmm3
mulss   xmm0, cs:dword_18048F420
mulss   xmm3, cs:dword_180449C80
movss   dword ptr [rbx+20h], xmm0
movss   xmm0, cs:dword_180788A9C
addss   xmm3, xmm4
divss   xmm0, xmm3
divss   xmm1, xmm3
movss   dword ptr [rbx+24h], xmm0
movss   xmm0, cs:dword_180788A94
divss   xmm0, xmm3
movss   dword ptr [rbx+28h], xmm1
movss   dword ptr [rbx+2Ch], xmm0
add     rsp, 30h
pop     rbx
retn
