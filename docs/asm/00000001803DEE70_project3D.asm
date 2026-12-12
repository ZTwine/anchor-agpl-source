; project3D
; addr 0x1803dee70 - 0x1803df0d4  (612 bytes)
; 由 IDA 9.4 导出

mov     [rsp+arg_0], rbx
push    rdi
sub     rsp, 60h
mov     eax, [rcx+4]
mov     rdi, rdx
mov     rbx, rcx
cmp     eax, 1
jnz     loc_1803DEF12
mov     r9d, [rcx+1Ch]
xorps   xmm4, xmm4
mov     r10d, [rcx+20h]
xorps   xmm1, xmm1
movss   xmm3, cs:dword_18042DDB0
xorps   xmm2, xmm2
mov     eax, r9d
cmp     r10d, r9d
cvtsi2ss xmm1, r9d
cmovl   eax, r10d
cvtsi2ss xmm4, eax
mov     rax, rdx
cvtsi2ss xmm2, r10d
mulss   xmm4, xmm3
mulss   xmm1, xmm3
mulss   xmm4, dword ptr [rcx+30h]
addss   xmm1, dword ptr [rcx+38h]
mulss   xmm2, xmm3
divss   xmm4, dword ptr [rcx+8]
addss   xmm2, dword ptr [rcx+3Ch]
maxss   xmm4, cs:dword_1804422E4
movaps  xmm0, xmm4
mulss   xmm4, dword ptr [r8+8]
mulss   xmm0, dword ptr [r8]
addss   xmm2, xmm4
addss   xmm1, xmm0
movss   dword ptr [rdx+4], xmm2
movss   dword ptr [rdx], xmm1
mov     rbx, [rsp+68h+arg_0]
add     rsp, 60h
pop     rdi
retn
cmp     eax, 2
jnz     loc_1803DEFA4
mov     ecx, [rcx+1Ch]
xorps   xmm4, xmm4
mov     edx, [rbx+20h]
xorps   xmm1, xmm1
movss   xmm3, cs:dword_18042DDB0
mov     eax, ecx
xorps   xmm2, xmm2
cmp     edx, ecx
cvtsi2ss xmm1, ecx
cmovl   eax, edx
cvtsi2ss xmm4, eax
mov     rax, rdi
cvtsi2ss xmm2, edx
mulss   xmm4, xmm3
mulss   xmm1, xmm3
mulss   xmm4, dword ptr [rbx+30h]
addss   xmm1, dword ptr [rbx+38h]
mulss   xmm2, xmm3
divss   xmm4, dword ptr [rbx+8]
addss   xmm2, dword ptr [rbx+3Ch]
maxss   xmm4, cs:dword_1804422E4
movaps  xmm0, xmm4
mulss   xmm0, dword ptr [r8+8]
addss   xmm1, xmm0
movss   xmm0, dword ptr [r8+4]
subss   xmm0, dword ptr [rbx+44h]
movss   dword ptr [rdi], xmm1
mulss   xmm0, xmm4
subss   xmm2, xmm0
movss   dword ptr [rdi+4], xmm2
mov     rbx, [rsp+68h+arg_0]
add     rsp, 60h
pop     rdi
retn
movsd   xmm1, qword ptr [rcx+40h]
movsd   xmm3, qword ptr [r8]
movaps  xmm0, xmm1
movss   xmm2, dword ptr [r8+8]
subss   xmm3, xmm1
movss   xmm1, dword ptr [rcx+10h]
subss   xmm2, dword ptr [rcx+48h]
movss   xmm5, dword ptr [r8+4]
movaps  [rsp+68h+var_18], xmm6
movss   xmm6, dword ptr [rcx+18h]
shufps  xmm0, xmm0, 55h ; 'U'
subss   xmm5, xmm0
movaps  [rsp+68h+var_28], xmm7
movss   xmm7, dword ptr [rcx+0Ch]
movaps  xmm0, xmm1
movaps  xmm4, xmm7
mulss   xmm0, xmm3
mulss   xmm4, xmm2
movaps  [rsp+68h+var_38], xmm8
mulss   xmm1, xmm2
addss   xmm4, xmm0
mulss   xmm7, xmm3
subss   xmm7, xmm1
movss   xmm1, dword ptr [rcx+14h]
movaps  xmm0, xmm4
movaps  xmm8, xmm1
mulss   xmm0, xmm6
xorps   xmm6, cs:xmmword_180439CB0
mulss   xmm8, xmm5
mulss   xmm6, xmm5
mulss   xmm4, xmm1
subss   xmm8, xmm0
movss   xmm0, cs:flt_180496C78; X
subss   xmm6, xmm4
call    tanf
cmp     byte ptr [rbx], 0
addss   xmm0, xmm0
xorps   xmm3, xmm3
cvtsi2ss xmm3, dword ptr [rbx+20h]
movaps  xmm4, xmm3
divss   xmm4, xmm0
movss   xmm0, dword ptr [rbx+2Ch]
mulss   xmm4, dword ptr [rbx+30h]
jnz     short loc_1803DF06B
addss   xmm0, xmm6
maxss   xmm0, cs:dword_180439B54
mulss   xmm3, cs:dword_18042DDB0
xorps   xmm1, xmm1
mov     rax, rdi
cvtsi2ss xmm1, dword ptr [rbx+1Ch]
addss   xmm3, dword ptr [rbx+3Ch]
mulss   xmm1, cs:dword_18042DDB0
movaps  xmm6, [rsp+68h+var_18]
divss   xmm4, xmm0
addss   xmm1, dword ptr [rbx+38h]
mov     rbx, [rsp+68h+arg_0]
movaps  xmm0, xmm4
mulss   xmm0, xmm7
movaps  xmm7, [rsp+68h+var_28]
mulss   xmm4, xmm8
movaps  xmm8, [rsp+68h+var_38]
addss   xmm1, xmm0
subss   xmm3, xmm4
movss   dword ptr [rdi], xmm1
movss   dword ptr [rdi+4], xmm3
add     rsp, 60h
pop     rdi
retn
