; spherical_to_cartesian
; addr 0x1801a8b30 - 0x1801a8c61  (305 bytes)
; 由 IDA 9.4 导出

mov     [rsp+arg_8], rbx
push    rdi
sub     rsp, 60h
movss   xmm0, dword ptr [rdx]; X
mov     rbx, rdx
movaps  [rsp+68h+var_18], xmm6
mov     rdi, rcx
movss   xmm6, cs:dword_180449CDC
movss   [rsp+68h+var_30], xmm0
mov     [rsp+68h+arg_0], 42480000h
mov     [rsp+68h+var_48], 0C2480000h
call    _fdclass
test    ax, ax
mov     [rsp+68h+var_40], 0C2480000h
lea     rcx, [rsp+68h+var_48]
lea     r8, [rsp+68h+var_30]
cmovg   r8, rcx
lea     rax, [rsp+68h+arg_0]
lea     rcx, [rsp+68h+var_48]
movss   xmm0, dword ptr [r8]
comiss  xmm6, xmm0
cmovbe  rcx, r8
comiss  xmm0, cs:dword_180449CAC
movss   xmm0, dword ptr [rbx+4]; X
movss   [rsp+68h+var_28], xmm0
cmovbe  rax, rcx
mov     eax, [rax]
mov     [rdi], eax
mov     [rsp+68h+arg_0], 42480000h
call    _fdclass
test    ax, ax
mov     [rsp+68h+var_38], 0C2480000h
lea     rcx, [rsp+68h+var_40]
lea     rdx, [rsp+68h+var_28]
cmovg   rdx, rcx
lea     rax, [rsp+68h+arg_0]
lea     rcx, [rsp+68h+var_40]
movss   xmm0, dword ptr [rdx]
comiss  xmm6, xmm0
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_180449CAC
movss   xmm0, dword ptr [rbx+8]; X
movss   [rsp+68h+var_20], xmm0
cmovbe  rax, rcx
mov     eax, [rax]
mov     [rdi+4], eax
mov     [rsp+68h+arg_0], 42480000h
call    _fdclass
mov     rbx, [rsp+68h+arg_8]
lea     rcx, [rsp+68h+var_38]
test    ax, ax
lea     rdx, [rsp+68h+var_20]
lea     rax, [rsp+68h+arg_0]
cmovg   rdx, rcx
lea     rcx, [rsp+68h+var_38]
movss   xmm0, dword ptr [rdx]
comiss  xmm6, xmm0
movaps  xmm6, [rsp+68h+var_18]
cmovbe  rcx, rdx
comiss  xmm0, cs:dword_180449CAC
cmovbe  rax, rcx
mov     eax, [rax]
mov     [rdi+8], eax
mov     rax, rdi
add     rsp, 60h
pop     rdi
retn
