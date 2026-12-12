; unproject
; addr 0x1803e5100 - 0x1803e5342  (578 bytes)
; 由 IDA 9.4 导出

mov     [rsp+arg_0], rbx
push    rdi
sub     rsp, 70h
movss   xmm0, cs:flt_180496C78; X
mov     rdi, rdx
movaps  [rsp+78h+var_18], xmm6
mov     rbx, rcx
movaps  xmm6, xmm3
mov     [rsp+78h+var_58], r8
call    tanf
cmp     byte ptr [rbx], 0
addss   xmm0, xmm0
movd    xmm3, dword ptr [rbx+20h]
movss   xmm2, dword ptr [rbx+30h]
cvtdq2ps xmm3, xmm3
movaps  xmm1, xmm3
mulss   xmm3, cs:dword_18042DDB0
divss   xmm1, xmm0
xorps   xmm0, xmm0
cvtsi2ss xmm0, dword ptr [rbx+1Ch]
mulss   xmm2, xmm1
mulss   xmm0, cs:dword_18042DDB0
jz      loc_1803E51EC
movss   xmm5, dword ptr [rsp+78h+var_58]
movaps  xmm4, xmm6
subss   xmm4, dword ptr [rbx+44h]
divss   xmm2, dword ptr [rbx+2Ch]
mulss   xmm4, dword ptr [rbx+14h]
subss   xmm5, xmm0
movss   xmm0, dword ptr [rsp+78h+var_58+4]
maxss   xmm2, cs:dword_18042DD98
subss   xmm0, xmm3
subss   xmm5, dword ptr [rbx+38h]
subss   xmm0, dword ptr [rbx+3Ch]
divss   xmm5, xmm2
xorps   xmm0, cs:xmmword_180439CB0
divss   xmm0, xmm2
movaps  xmm1, xmm5
mulss   xmm5, dword ptr [rbx+10h]
mulss   xmm1, dword ptr [rbx+0Ch]
subss   xmm4, xmm0
addss   xmm1, dword ptr [rbx+40h]
divss   xmm4, dword ptr [rbx+18h]
movaps  xmm0, xmm4
mulss   xmm4, dword ptr [rbx+0Ch]
mulss   xmm0, dword ptr [rbx+10h]
addss   xmm1, xmm0
movss   xmm0, dword ptr [rbx+48h]
subss   xmm0, xmm5
addss   xmm0, xmm4
jmp     loc_1803E531E
movss   xmm5, dword ptr [rbx+18h]
movaps  [rsp+78h+var_28], xmm7
movss   xmm7, dword ptr [rbx+2Ch]
movaps  [rsp+78h+var_38], xmm9
movaps  xmm4, xmm7
movss   xmm9, dword ptr [rsp+78h+var_58+4]
mulss   xmm4, cs:dword_180449CA4
subss   xmm9, xmm3
movaps  [rsp+78h+var_48], xmm10
movss   xmm10, dword ptr [rsp+78h+var_58]
subss   xmm10, xmm0
movaps  xmm0, xmm5
subss   xmm9, dword ptr [rbx+3Ch]
mulss   xmm0, xmm7
subss   xmm10, dword ptr [rbx+38h]
xorps   xmm9, cs:xmmword_180439CB0
divss   xmm9, xmm2
divss   xmm10, xmm2
movaps  xmm2, xmm6
movaps  xmm3, xmm9
subss   xmm2, dword ptr [rbx+44h]
mulss   xmm3, dword ptr [rbx+14h]
subss   xmm2, xmm0
xorps   xmm0, xmm0
subss   xmm3, xmm5
comiss  xmm0, xmm2
movaps  xmm1, xmm2
andps   xmm1, cs:xmmword_18042DF50
divss   xmm1, xmm4
maxss   xmm1, cs:dword_18046CD54
jbe     short loc_1803E5293
xorps   xmm1, cs:xmmword_180439CB0
minss   xmm1, xmm3
jmp     short loc_1803E5297
maxss   xmm1, xmm3
divss   xmm2, xmm1
movaps  xmm0, xmm7
mulss   xmm0, cs:dword_180439B50
comiss  xmm0, xmm2
ja      short loc_1803E52B2
movaps  xmm0, xmm4
minss   xmm0, xmm2
xorps   xmm5, cs:xmmword_180439CB0
movaps  xmm4, xmm0
movss   xmm3, dword ptr [rbx+0Ch]
movss   xmm2, dword ptr [rbx+10h]
movaps  xmm1, xmm3
mulss   xmm5, xmm9
movaps  xmm9, [rsp+78h+var_38]
mulss   xmm4, xmm10
movaps  xmm10, [rsp+78h+var_48]
mulss   xmm5, xmm0
subss   xmm0, xmm7
movaps  xmm7, [rsp+78h+var_28]
mulss   xmm1, xmm4
mulss   xmm0, dword ptr [rbx+14h]
addss   xmm1, dword ptr [rbx+40h]
subss   xmm5, xmm0
movaps  xmm0, xmm2
mulss   xmm2, xmm4
mulss   xmm0, xmm5
mulss   xmm3, xmm5
addss   xmm1, xmm0
movss   xmm0, dword ptr [rbx+48h]
subss   xmm0, xmm2
addss   xmm0, xmm3
mov     rbx, [rsp+78h+arg_0]
mov     rax, rdi
movss   dword ptr [rdi+4], xmm6
movaps  xmm6, [rsp+78h+var_18]
movss   dword ptr [rdi+8], xmm0
movss   dword ptr [rdi], xmm1
add     rsp, 70h
pop     rdi
retn
