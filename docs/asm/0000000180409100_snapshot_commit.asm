; snapshot_commit
; addr 0x180409100 - 0x18040930a  (522 bytes)
; IDA 9.4 导出

mov     [rsp+arg_10], rbx
mov     [rsp+arg_18], rsi
push    rdi
sub     rsp, 20h
mov     rsi, rdx
mov     rbx, rcx
lock inc dword ptr [rcx+1880h]
xor     edi, edi
mov     ecx, 3F800000h
cmp     [rbx+1819h], dil
jnz     short loc_180409156
mov     byte ptr [rbx+0A1A4h], 1
mov     [rbx+0AB68h], edi
cmp     [rbx+0B9C9h], dil
jz      short loc_180409150
lock inc dword ptr [rbx+0B910h]
mov     [rbx+0B9C9h], dil
mov     [rbx+0B9B8h], ecx
mov     eax, edi
xchg    eax, [rbx+1878h]
mov     eax, 1
xchg    eax, [rbx+1884h]
mov     eax, ecx
xchg    eax, [rbx+1828h]
mov     eax, edi
xchg    eax, [rbx+18B8h]
xchg    ecx, [rbx+18A0h]
mov     eax, [rbx+0B9A4h]
mov     rcx, rbx
xchg    eax, [rbx+18A4h]
mov     eax, edi
xchg    eax, [rbx+18B4h]
mov     eax, edi
xchg    eax, [rbx+18BCh]
movzx   eax, byte ptr [rdx+24h]
xchg    al, [rbx+18C0h]
call    sub_180409310
movdqa  xmm4, cs:xmmword_18042DF50
lea     rcx, [rbx+0B0ACh]
xorps   xmm3, xmm3
mov     edx, 20h ; ' '
nop     dword ptr [rax+00h]
nop     dword ptr [rax+rax+00000000h]
movss   xmm1, dword ptr [rcx+200h]
lea     r8, [rsp+28h+arg_8]
movss   xmm0, dword ptr [rcx]
lea     rax, [rsp+28h+arg_0]
andps   xmm1, xmm4
lea     rcx, [rcx+10h]
movss   [rsp+28h+arg_0], xmm1
andps   xmm0, xmm4
comiss  xmm1, xmm0
movss   xmm1, dword ptr [rcx+1F4h]
movss   [rsp+28h+arg_8], xmm0
andps   xmm1, xmm4
movss   xmm0, dword ptr [rcx-0Ch]
cmovbe  rax, r8
andps   xmm0, xmm4
lea     r8, [rsp+28h+arg_8]
comiss  xmm1, xmm0
movss   xmm2, dword ptr [rax]
lea     rax, [rsp+28h+arg_0]
movss   [rsp+28h+arg_0], xmm1
maxss   xmm2, xmm3
movss   xmm1, dword ptr [rcx+1F8h]
cmovbe  rax, r8
movss   [rsp+28h+arg_8], xmm0
lea     r8, [rsp+28h+arg_8]
movss   xmm0, dword ptr [rcx-8]
andps   xmm1, xmm4
andps   xmm0, xmm4
movss   xmm3, dword ptr [rax]
lea     rax, [rsp+28h+arg_0]
comiss  xmm1, xmm0
movss   [rsp+28h+arg_0], xmm1
maxss   xmm3, xmm2
movss   xmm1, dword ptr [rcx+1FCh]
cmovbe  rax, r8
movss   [rsp+28h+arg_8], xmm0
movss   xmm0, dword ptr [rcx-4]
lea     r8, [rsp+28h+arg_8]
andps   xmm1, xmm4
andps   xmm0, xmm4
comiss  xmm1, xmm0
movss   xmm2, dword ptr [rax]
lea     rax, [rsp+28h+arg_0]
maxss   xmm2, xmm3
movss   [rsp+28h+arg_0], xmm1
cmovbe  rax, r8
movss   [rsp+28h+arg_8], xmm0
movss   xmm3, dword ptr [rax]
maxss   xmm3, xmm2
sub     rdx, 1
jnz     loc_1804091D0
movd    eax, xmm3
lea     rcx, [rbx+0A5F0h]; void *
mov     rdx, rsi; Src
mov     r8d, 578h; Size
xchg    eax, [rbx+181Ch]
movd    eax, xmm3
xchg    eax, [rbx+1820h]
xchg    edi, [rbx+1824h]
call    memcpy
mov     byte ptr [rbx+1819h], 1
lock inc dword ptr [rbx+1880h]
mov     rbx, [rsp+28h+arg_10]
mov     rsi, [rsp+28h+arg_18]
add     rsp, 20h
pop     rdi
retn
