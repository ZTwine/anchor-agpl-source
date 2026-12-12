; layoutThreeViews
; addr 0x18038d710 - 0x18038d8cf  (447 bytes)
; IDA 9.4 导出

mov     [rsp-8+arg_8], rbx
mov     [rsp-8+arg_10], rdi
push    rbp
mov     rbp, rsp
sub     rsp, 70h
mov     rax, cs:__security_cookie
xor     rax, rsp
mov     [rbp+var_8], rax
lea     rdx, [rbp+var_40]
mov     rdi, rcx
call    sub_180173210
mov     r9d, dword ptr [rbp+var_40+8]
cmp     r9d, 150h
jl      loc_18038D85E
mov     r10d, dword ptr [rbp+var_40+0Ch]
mov     r8d, 0A0h
cmp     r10d, r8d
jl      loc_18038D85E
lea     eax, [r9-0Ch]
mov     ecx, r8d
movd    xmm0, eax
lea     eax, [r9-0B4h]
cmp     eax, r8d
cvtdq2ps xmm0, xmm0
cmovg   ecx, eax
mulss   xmm0, cs:dword_180439B70
cvttss2si edx, xmm0
cmp     edx, r8d
jl      short loc_18038D795
cmp     ecx, edx
mov     r8d, edx
cmovl   r8d, ecx
mov     edx, dword ptr [rbp+var_40]
cmp     r9d, r8d
mov     ebx, 0Ch
mov     dword ptr [rbp+var_30], edx
cmovl   r8d, r9d
mov     dword ptr [rbp+var_30+0Ch], r10d
sub     r9d, r8d
mov     dword ptr [rbp+var_30+8], r8d
cmp     r9d, ebx
mov     ecx, ebx
cmovl   ecx, r9d
sub     r9d, ecx
mov     dword ptr [rbp+var_40+8], r9d
lea     eax, [rcx+r8]
add     eax, edx
lea     rcx, [rdi+198h]
mov     dword ptr [rbp+var_40], eax
lea     rdx, [rbp+var_30]
mov     eax, dword ptr [rbp+var_40+4]
mov     dword ptr [rbp+var_30+4], eax
call    sub_18018DBD0
mov     r8d, dword ptr [rbp+var_40+0Ch]
mov     ecx, dword ptr [rbp+var_40+4]
mov     dword ptr [rbp+var_30+4], ecx
lea     eax, [r8-0Ch]
cdq
sub     eax, edx
sar     eax, 1
cmp     r8d, eax
mov     edx, eax
cmovl   edx, r8d
sub     r8d, edx
mov     dword ptr [rbp+var_30+0Ch], edx
cmp     r8d, ebx
cmovl   ebx, r8d
sub     r8d, ebx
mov     dword ptr [rbp+var_40+0Ch], r8d
lea     eax, [rbx+rdx]
add     eax, ecx
lea     rdx, [rbp+var_30]
mov     dword ptr [rbp+var_40+4], eax
lea     rcx, [rdi+0EA8h]
mov     eax, dword ptr [rbp+var_40]
mov     dword ptr [rbp+var_30], eax
mov     eax, dword ptr [rbp+var_40+8]
mov     dword ptr [rbp+var_30+8], eax
call    sub_18018DBD0
movaps  xmm0, [rbp+var_40]
lea     rcx, [rdi+1BB8h]
lea     rdx, [rbp+var_30]
movdqa  [rbp+var_30], xmm0
call    sub_18018DBD0
mov     rcx, [rdi+30h]
test    rcx, rcx
jz      short loc_18038D8B1
call    sub_18018ABE0
jmp     short loc_18038D8B1
lea     rax, [rdi+198h]
mov     [rbp+var_20], rax
lea     rbx, [rbp+var_20]
lea     rax, [rdi+0EA8h]
mov     [rbp+var_18], rax
lea     rax, [rdi+1BB8h]
mov     [rbp+var_10], rax
xor     edi, edi
nop     word ptr [rax+rax+00000000h]
mov     rcx, [rbx]
xor     r9d, r9d
xor     r8d, r8d
mov     [rsp+70h+var_50], edi
xor     edx, edx
call    sub_18018D9D0
lea     rax, [rbp+var_8]
add     rbx, 8
cmp     rbx, rax
jnz     short loc_18038D890
mov     rcx, [rbp+var_8]
xor     rcx, rsp; StackCookie
call    __security_check_cookie
lea     r11, [rsp+70h+var_s0]
mov     rbx, [r11+18h]
mov     rdi, [r11+20h]
mov     rsp, r11
pop     rbp
retn
