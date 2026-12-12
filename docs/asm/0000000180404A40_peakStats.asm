; peakStats
; addr 0x180404a40 - 0x180404d49  (777 bytes)
; IDA 9.4 导出

sub     rsp, 28h
mov     rdx, rcx
movaps  [rsp+28h+var_18], xmm6
movaps  xmm0, xmm1
lea     rax, [rsp+28h+var_24]
minss   xmm0, dword ptr [rcx+1770h]
movaps  xmm5, xmm2
movaps  xmm4, xmm1
movaps  xmm6, xmm3
movss   dword ptr [rcx+1770h], xmm0
movaps  xmm0, xmm1
maxss   xmm0, dword ptr [rcx+1774h]
movss   xmm1, [rsp+28h+arg_28]
cvtps2pd xmm1, xmm1
movss   dword ptr [rcx+1774h], xmm0
movaps  xmm0, xmm2
minss   xmm0, dword ptr [rcx+1778h]
movss   dword ptr [rcx+1778h], xmm0
movaps  xmm0, xmm2
maxss   xmm0, dword ptr [rcx+177Ch]
movss   xmm2, [rsp+28h+arg_20]
cvtps2pd xmm2, xmm2
movss   dword ptr [rcx+177Ch], xmm0
movaps  xmm0, xmm3
minss   xmm0, dword ptr [rcx+1780h]
movss   dword ptr [rcx+1780h], xmm0
movaps  xmm0, xmm3
maxss   xmm0, dword ptr [rcx+1784h]
movdqa  xmm3, cs:xmmword_18042DF50
andps   xmm4, xmm3
andps   xmm6, xmm3
movss   [rsp+28h+var_24], xmm4
andps   xmm5, xmm3
maxss   xmm6, xmm5
movss   dword ptr [rcx+1784h], xmm0
movaps  xmm0, xmm2
mulsd   xmm0, xmm2
addsd   xmm0, qword ptr [rcx+1790h]
movsd   qword ptr [rcx+1790h], xmm0
movaps  xmm0, xmm1
mulsd   xmm0, xmm1
mulsd   xmm1, xmm2
movss   xmm2, [rsp+28h+arg_30]
addsd   xmm0, qword ptr [rcx+1798h]
andps   xmm2, xmm3
addsd   xmm1, qword ptr [rcx+17A0h]
comiss  xmm2, xmm4
movss   [rsp+28h+var_28], xmm2
maxss   xmm2, xmm4
movsd   qword ptr [rcx+1798h], xmm0
movsd   qword ptr [rcx+17A0h], xmm1
lea     rcx, [rsp+28h+var_28]
cmovbe  rcx, rax
lea     rax, [rdx+1788h]
movss   xmm0, dword ptr [rcx]
comiss  xmm0, dword ptr [rdx+1788h]
cmova   rax, rcx
xor     r10d, r10d
comiss  xmm2, cs:dword_18042DDB4
mov     eax, [rax]
mov     [rdx+1788h], eax
mov     eax, r10d
setnb   al
add     [rdx+17A8h], eax
mov     eax, r10d
comiss  xmm6, cs:dword_18042DDB4
setnb   al
inc     dword ptr [rdx+1764h]
add     [rdx+17ACh], eax
cmp     dword ptr [rdx+1764h], 40h ; '@'
jl      loc_180404D3F
lock inc dword ptr [rdx+1758h]
movsxd  rcx, dword ptr [rdx+1768h]
movss   xmm0, dword ptr [rdx+1770h]
shl     rcx, 6
movss   dword ptr [rcx+rdx+758h], xmm0
movss   xmm1, dword ptr [rdx+1774h]
movss   dword ptr [rcx+rdx+75Ch], xmm1
movss   xmm0, dword ptr [rdx+1778h]
movss   dword ptr [rcx+rdx+760h], xmm0
movss   xmm1, dword ptr [rdx+177Ch]
movss   dword ptr [rcx+rdx+764h], xmm1
movss   xmm0, dword ptr [rdx+1780h]
movss   dword ptr [rcx+rdx+768h], xmm0
movss   xmm1, dword ptr [rdx+1784h]
movss   dword ptr [rcx+rdx+76Ch], xmm1
movsd   xmm0, qword ptr [rdx+1790h]
movsd   qword ptr [rcx+rdx+778h], xmm0
movsd   xmm1, qword ptr [rdx+1798h]
movsd   qword ptr [rcx+rdx+780h], xmm1
movsd   xmm0, qword ptr [rdx+17A0h]
movsd   qword ptr [rcx+rdx+788h], xmm0
movss   xmm1, dword ptr [rdx+1788h]
movss   dword ptr [rcx+rdx+770h], xmm1
mov     eax, [rdx+17A8h]
mov     [rcx+rdx+790h], eax
mov     eax, [rdx+17ACh]
mov     [rcx+rdx+794h], eax
mov     ecx, [rdx+1768h]
inc     ecx
and     ecx, 8000003Fh
jge     short loc_180404C9F
dec     ecx
or      ecx, 0FFFFFFC0h
inc     ecx
mov     eax, [rdx+176Ch]
mov     r9d, 40h ; '@'
inc     eax
mov     [rdx+1768h], ecx
cmp     eax, r9d
cmovg   eax, r9d
mov     [rdx+176Ch], eax
mov     [rdx+175Ch], ecx
mov     eax, [rdx+176Ch]
mov     [rdx+1760h], eax
lock inc dword ptr [rdx+1758h]
mov     [rdx+1764h], r10d
mov     dword ptr [rdx+1780h], 7F7FFFFFh
mov     dword ptr [rdx+1778h], 7F7FFFFFh
mov     dword ptr [rdx+1770h], 7F7FFFFFh
mov     dword ptr [rdx+1784h], 0FF7FFFFFh
mov     dword ptr [rdx+177Ch], 0FF7FFFFFh
mov     dword ptr [rdx+1774h], 0FF7FFFFFh
mov     [rdx+17A0h], r10
mov     [rdx+1798h], r10
mov     [rdx+1790h], r10
mov     [rdx+1788h], r10d
mov     [rdx+17A8h], r10
movaps  xmm6, [rsp+28h+var_18]
add     rsp, 28h
retn
