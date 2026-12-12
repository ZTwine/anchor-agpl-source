; engineInit
; addr 0x1801a6700 - 0x1801a6de0  (1760 bytes)
; IDA 9.4 导出

mov     [rsp+arg_0], rbx
mov     [rsp+arg_8], rbp
mov     [rsp+arg_10], rsi
mov     [rsp+arg_18], rdi
push    r12
push    r14
push    r15
sub     rsp, 20h
mov     r14, rcx
call    sub_1801A6140
xor     r12d, r12d
mov     [r14+17B0h], r12
mov     [r14+17B8h], r12
mov     [r14+17C0h], r12
mov     [r14+17C8h], r12
mov     [r14+17D0h], r12
mov     [r14+17D8h], r12
mov     [r14+17E0h], r12
mov     [r14+17E8h], r12
mov     [r14+17F0h], r12
mov     [r14+17F8h], r12
mov     [r14+1800h], r12
mov     [r14+1808h], r12
mov     [r14+1810h], r12
mov     [r14+1818h], r12w
mov     [r14+181Ch], r12
mov     [r14+1824h], r12d
mov     qword ptr [r14+1828h], 3F800000h
mov     [r14+1830h], r12d
mov     dword ptr [r14+1834h], 0BF800000h
xorps   xmm0, xmm0
movups  xmmword ptr [r14+1838h], xmm0
movups  xmmword ptr [r14+1848h], xmm0
movups  xmmword ptr [r14+1858h], xmm0
xor     eax, eax
mov     [r14+1868h], rax
mov     [r14+1870h], rax
mov     [r14+1878h], r12
mov     [r14+1880h], r12
mov     [r14+1888h], r12
mov     [r14+1890h], al
mov     [r14+1894h], r12
mov     dword ptr [r14+189Ch], 0BF800000h
mov     dword ptr [r14+18A0h], 3F800000h
mov     dword ptr [r14+18A4h], 3F800000h
mov     dword ptr [r14+18A8h], 3F800000h
mov     dword ptr [r14+18ACh], 3F800000h
mov     qword ptr [r14+18B0h], 3F800000h
mov     [r14+18B8h], r12
mov     [r14+18C0h], al
mov     [r14+18C4h], r12d
lea     rdi, [r14+18C8h]
mov     [rdi], r12
mov     [rdi+8], r12
mov     dword ptr [rdi+10h], 0BF800000h
movups  xmmword ptr [rdi+14h], xmm0
movups  xmmword ptr [rdi+24h], xmm0
mov     [rdi+34h], rax
mov     [rdi+3Ch], eax
lea     rbx, [rdi+40h]
xor     edx, edx; Val
mov     r8d, 200h; Size
mov     rcx, rbx; void *
call    memset
lea     rax, [rdi+240h]
mov     [rax], rbx
mov     dword ptr [rdi+248h], 1
mov     dword ptr [rdi+24Ch], 80h
mov     [rdi+250h], rax
lea     rcx, [rdi+258h]; void *
xor     edx, edx; Val
mov     r8d, 8000h; Size
call    memset
mov     [rdi+8258h], r12
lea     rcx, [rdi+8260h]; void *
xor     edx, edx; Val
mov     r8d, 200h; Size
call    memset
lea     rcx, [rdi+8460h]; void *
xor     edx, edx; Val
mov     r8d, 200h; Size
call    memset
lea     rbx, [rdi+8660h]
xor     edx, edx; Val
mov     r8d, 200h; Size
mov     rcx, rbx; void *
call    memset
lea     rax, [rdi+8860h]
movq    xmm0, rdi
punpcklqdq xmm0, xmm0
paddq   xmm0, cs:xmmword_180449CF0
movdqu  xmmword ptr [rax], xmm0
mov     [rdi+8870h], rbx
mov     dword ptr [rdi+8878h], 1
mov     dword ptr [rdi+887Ch], 80h
mov     [rdi+8880h], rax
mov     dword ptr [rdi+8888h], 2
mov     dword ptr [rdi+888Ch], 80h
lea     rax, [rdi+8868h]
mov     [rdi+8890h], rax
mov     [r14+0A160h], r12
mov     [r14+0A168h], r12b
mov     [r14+0A170h], r12
mov     [r14+0A178h], r12
mov     [r14+0A180h], r12
mov     dword ptr [r14+0A188h], 0FFFFFFFFh
mov     [r14+0A18Ch], r12
mov     dword ptr [r14+0A194h], 0FFFFFFFFh
mov     [r14+0A198h], r12
mov     dword ptr [r14+0A1A0h], 0BF800000h
mov     [r14+0A1A4h], r12w
mov     [r14+0A1A8h], r12
mov     dword ptr [r14+0A1B0h], 0BF800000h
mov     [r14+0A1B4h], r12d
mov     [r14+0A1B8h], r12b
mov     rax, 3FF0000000000000h
mov     [r14+0A1C0h], rax
mov     [r14+0A1C8h], r12d
mov     dword ptr [r14+0A1CCh], 3F800000h
mov     [r14+0A1D0h], r12b
mov     [r14+0A1D4h], r12
lea     rcx, [r14+0A1DCh]; void *
xor     edx, edx; Val
mov     r8d, 200h; Size
call    memset
lea     rcx, [r14+0A3DCh]; void *
xor     edx, edx; Val
mov     r8d, 200h; Size
call    memset
mov     [r14+0A5DCh], r12
mov     dword ptr [r14+0A5E4h], 0FFFFFFFFh
mov     [r14+0A5E8h], r12
lea     rcx, [r14+0A5F0h]
call    sub_1801A6350
mov     [r14+0AB68h], r12d
mov     word ptr [r14+0AB6Ch], 100h
mov     [r14+0AB6Eh], r12b
mov     dword ptr [r14+0AB70h], 3F800000h
mov     dword ptr [r14+0AB74h], 3F800000h
mov     dword ptr [r14+0AB78h], 3F800000h
mov     [r14+0AB7Ch], r12b
mov     [r14+0AB80h], r12
mov     [r14+0AB88h], r12
xor     eax, eax
mov     [r14+0AB90h], ax
mov     [r14+0AB92h], al
xorps   xmm0, xmm0
movups  xmmword ptr [r14+0AB98h], xmm0
mov     [r14+0ABA8h], rax
movups  xmmword ptr [r14+0ABB0h], xmm0
mov     [r14+0ABC0h], eax
mov     [r14+0ABC4h], al
movups  xmmword ptr [r14+0ABC8h], xmm0
mov     [r14+0ABD8h], rax
movups  xmmword ptr [r14+0ABE0h], xmm0
mov     [r14+0ABF0h], rax
movups  xmmword ptr [r14+0ABF8h], xmm0
mov     [r14+0AC08h], rax
mov     [r14+0AC10h], r12d
mov     [r14+0AC18h], r12
mov     [r14+0AC20h], r12
mov     [r14+0AC28h], r12
mov     [r14+0AC30h], r12
mov     [r14+0AC38h], r12
mov     [r14+0AC40h], r12
mov     dword ptr [r14+0AC48h], 3F800000h
mov     [r14+0AC4Ch], al
mov     qword ptr [r14+0AC50h], 3F800000h
mov     [r14+0AC58h], r12d
mov     qword ptr [r14+0AC5Ch], 3A83126Fh
mov     [r14+0AC68h], r12
movups  xmmword ptr [r14+0AC70h], xmm0
mov     [r14+0AC80h], rax
mov     [r14+0AC88h], rax
mov     [r14+0AC90h], rax
mov     r15, 40E7700000000000h
mov     [r14+0AC98h], r15
mov     dword ptr [r14+0ACA0h], 3A83126Fh
mov     [r14+0ACA8h], r12d
lea     rbp, [r14+0ACACh]
xor     edx, edx; Val
mov     r8d, 200h; Size
mov     rcx, rbp; void *
call    memset
lea     rdi, [r14+0AEACh]
xor     edx, edx; Val
mov     r8d, 200h; Size
mov     rcx, rdi; void *
call    memset
lea     rsi, [r14+0B0ACh]
xor     edx, edx; Val
mov     r8d, 200h; Size
mov     rcx, rsi; void *
call    memset
lea     rbx, [r14+0B2ACh]
xor     edx, edx; Val
mov     r8d, 200h; Size
mov     rcx, rbx; void *
call    memset
lea     rcx, [r14+0B4ACh]; void *
xor     edx, edx; Val
mov     r8d, 200h; Size
call    memset
lea     rcx, [r14+0B6ACh]; void *
xor     edx, edx; Val
mov     r8d, 200h; Size
call    memset
lea     rcx, [r14+0B8B0h]
mov     [rcx], rbp
lea     rax, [r14+0B8B8h]
mov     [rax], rdi
mov     dword ptr [r14+0B8C0h], 1
mov     dword ptr [r14+0B8C4h], 80h
mov     [r14+0B8C8h], rax
lea     rax, [r14+0B8D0h]
mov     [rax], rsi
mov     [r14+0B8D8h], rbx
mov     dword ptr [r14+0B8E0h], 1
mov     dword ptr [r14+0B8E4h], 80h
mov     [r14+0B8E8h], rcx
mov     dword ptr [r14+0B8F0h], 2
mov     dword ptr [r14+0B8F4h], 80h
mov     [r14+0B8F8h], rax
mov     [r14+0B900h], r12b
mov     [r14+0B904h], r12
mov     [r14+0B90Ch], r12
xorps   xmm0, xmm0
movups  xmmword ptr [r14+0B918h], xmm0
mov     [r14+0B928h], r12
mov     qword ptr [r14+0B930h], 0Fh
mov     [r14+0B918h], r12b
mov     dword ptr [r14+0B938h], 0FFFFFFFFh
mov     [r14+0B940h], r15
mov     [r14+0B948h], r12
mov     [r14+0B950h], r12
mov     [r14+0B958h], r12
mov     [r14+0B960h], r12d
mov     dword ptr [r14+0B964h], 447A0000h
mov     dword ptr [r14+0B968h], 3F800000h
mov     dword ptr [r14+0B96Ch], 0BF800000h
mov     dword ptr [r14+0B970h], 0BF800000h
mov     dword ptr [r14+0B974h], 3F800000h
xor     eax, eax
movups  xmmword ptr [r14+0B978h], xmm0
movups  xmmword ptr [r14+0B988h], xmm0
mov     [r14+0B998h], rax
mov     [r14+0B9A0h], eax
mov     dword ptr [r14+0B9A4h], 3F800000h
mov     qword ptr [r14+0B9A8h], 3F800000h
mov     [r14+0B9B0h], r12
mov     dword ptr [r14+0B9B8h], 3F800000h
mov     qword ptr [r14+0B9BCh], 3F800000h
mov     [r14+0B9C4h], r12
mov     rax, r14
mov     rbx, [rsp+38h+arg_0]
mov     rbp, [rsp+38h+arg_8]
mov     rsi, [rsp+38h+arg_10]
mov     rdi, [rsp+38h+arg_18]
add     rsp, 20h
pop     r15
pop     r14
pop     r12
retn
