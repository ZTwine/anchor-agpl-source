; beatsPerCycle
; addr 0x180408a30 - 0x180408b28  (248 bytes)
; 由 IDA 9.4 导出

sub     rsp, 28h
lea     r8, [rcx+4]
mov     ecx, [rcx+4]
cmp     ecx, 4
jge     short loc_180408A7D
movsd   xmm0, cs:dbl_180439B88; X
lea     rax, [rsp+28h+arg_0]
test    ecx, ecx
mov     [rsp+28h+arg_10], 3
mov     [rsp+28h+arg_0], 0
cmovns  rax, r8
movd    xmm1, dword ptr [rax]
cvtdq2pd xmm1, xmm1; Y
call    pow
mulsd   xmm0, cs:qword_180496CE0
add     rsp, 28h
retn
cmp     byte ptr [rdx+1], 0
mov     [rsp+28h+arg_8], rbx
mov     [rsp+28h+var_8], rdi
jz      loc_180408B16
mov     ebx, [rdx+18h]
test    ebx, ebx
jle     short loc_180408B16
mov     edi, [rdx+1Ch]
test    edi, edi
jle     short loc_180408B16
movsd   xmm0, cs:dbl_180439B88; X
lea     edx, [rcx-4]
test    edx, edx
mov     [rsp+28h+arg_10], edx
lea     rax, [rsp+28h+arg_10]
mov     [rsp+28h+arg_18], 3
lea     rcx, [rsp+28h+arg_0]
mov     [rsp+28h+arg_0], 0
cmovns  rcx, rax
cmp     edx, 3
lea     rax, [rsp+28h+arg_18]
cmovle  rax, rcx
movd    xmm1, dword ptr [rax]
cvtdq2pd xmm1, xmm1; Y
call    pow
movd    xmm2, ebx
mov     rbx, [rsp+28h+arg_8]
cvtdq2pd xmm2, xmm2
movd    xmm1, edi
mulsd   xmm2, cs:qword_180445B70
mov     rdi, [rsp+28h+var_8]
cvtdq2pd xmm1, xmm1
divsd   xmm2, xmm1
mulsd   xmm0, xmm2
add     rsp, 28h
retn
mov     rbx, [rsp+28h+arg_8]
xorps   xmm0, xmm0
mov     rdi, [rsp+28h+var_8]
add     rsp, 28h
retn
