; getSourcePos
; addr 0x18034c1b0 - 0x18034c215  (101 bytes)
; IDA 9.4 导出

push    rbx
sub     rsp, 40h
mov     rax, [rcx+12C0h]
mov     rbx, rdx
movss   xmm2, cs:dword_180449CAC
lea     rdx, [rsp+48h+var_28]
mov     r9d, [rax]
nop
mov     rax, [rcx+12C8h]
mov     [rsp+48h+var_28], r9d
mov     r8d, [rax]
nop
mov     rax, [rcx+12D0h]
mov     [rsp+48h+var_24], r8d
mov     ecx, [rax]
nop
mov     [rsp+48h+var_20], ecx
lea     rcx, [rsp+48h+var_18]
call    sub_1801A8C70
movsd   xmm0, qword ptr [rax]
mov     eax, [rax+8]
movsd   qword ptr [rbx], xmm0
mov     [rbx+8], eax
mov     rax, rbx
add     rsp, 40h
pop     rbx
retn
