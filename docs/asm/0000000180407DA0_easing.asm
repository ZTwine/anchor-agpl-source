; easing
; addr 0x180407da0 - 0x180407e26  (134 bytes)
; 由 IDA 9.4 导出

movsd   xmm3, cs:dbl_18042DDC0
lea     rax, [rsp+arg_0]
xorps   xmm1, xmm1
movsd   [rsp+arg_0], xmm0
comisd  xmm1, xmm0
lea     rcx, [rsp+arg_10]
movsd   [rsp+arg_18], xmm3
movsd   [rsp+arg_10], xmm1
cmovbe  rcx, rax
lea     rax, [rsp+arg_18]
comisd  xmm0, xmm3
cmovbe  rax, rcx
movsd   xmm2, qword ptr [rax]
cmp     edx, 1
jnz     short loc_180407DED
mulsd   xmm2, xmm2
movaps  xmm0, xmm2
retn
cmp     edx, 2
jnz     short loc_180407E05
movaps  xmm1, xmm3
subsd   xmm1, xmm2
mulsd   xmm1, xmm1
subsd   xmm3, xmm1
movaps  xmm0, xmm3
retn
cmp     edx, 3
jnz     short loc_180407DE9
movsd   xmm0, cs:qword_180447550
movaps  xmm1, xmm2
addsd   xmm1, xmm2
mulsd   xmm2, xmm2
subsd   xmm0, xmm1
mulsd   xmm0, xmm2
retn
