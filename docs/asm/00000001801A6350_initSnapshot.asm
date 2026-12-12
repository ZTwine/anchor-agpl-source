; initSnapshot
; addr 0x1801a6350 - 0x1801a65b1  (609 bytes)
; IDA 9.4 导出

mov     [rsp+arg_0], rbx
push    rdi
sub     rsp, 20h
mov     rbx, rcx
xor     edi, edi
mov     [rcx], rdi
mov     [rcx+8], rdi
mov     dword ptr [rcx+10h], 3F800000h
mov     dword ptr [rcx+14h], 3F800000h
mov     qword ptr [rcx+18h], 3F800000h
mov     dword ptr [rcx+20h], 3F800000h
mov     dword ptr [rcx+24h], 10100h
mov     [rcx+28h], di
mov     [rcx+2Ah], dil
mov     [rcx+30h], edi
mov     [rcx+34h], rdi
mov     dword ptr [rcx+3Ch], 0BF800000h
mov     [rcx+40h], edi
mov     dword ptr [rcx+44h], 4
mov     [rcx+48h], di
mov     [rcx+4Ah], dil
mov     [rcx+4Ch], rdi
mov     [rcx+54h], edi
mov     dword ptr [rcx+58h], 3F800000h
mov     dword ptr [rcx+5Ch], 41000000h
mov     qword ptr [rcx+60h], 40400000h
mov     [rcx+68h], edi
mov     qword ptr [rcx+6Ch], 3F800000h
mov     dword ptr [rcx+74h], 3E99999Ah
mov     dword ptr [rcx+78h], 0C1A00000h
mov     [rcx+7Ch], edi
mov     dword ptr [rcx+80h], 3E99999Ah
mov     dword ptr [rcx+84h], 41A00000h
mov     [rcx+88h], dil
mov     [rcx+8Ch], rdi
mov     [rcx+94h], dil
mov     [rcx+98h], rdi
mov     [rcx+0A0h], rdi
mov     dword ptr [rcx+0A8h], 0BF800000h
mov     [rcx+0ACh], rdi
mov     [rcx+0B4h], edi
mov     dword ptr [rcx+0B8h], 3F800000h
mov     dword ptr [rcx+0BCh], 40A00000h
mov     dword ptr [rcx+0C0h], 3F800000h
mov     dword ptr [rcx+0C4h], 42B40000h
mov     dword ptr [rcx+0C8h], 40000000h
mov     [rcx+0D0h], rdi
mov     [rcx+0D8h], rdi
mov     [rcx+0E0h], edi
add     rcx, 0E4h; void *
xor     edx, edx; Val
mov     r8d, 400h; Size
call    memset
mov     ecx, 40h ; '@'
lea     rax, [rbx+0ECh]
nop
mov     [rax-8], rdi
mov     [rax], rdi
lea     rax, [rax+10h]
sub     rcx, 1
jnz     short loc_1801A64A0
mov     [rbx+4E4h], edi
mov     [rbx+4E8h], cl
mov     [rbx+4F0h], edi
mov     dword ptr [rbx+4F4h], 3E99999Ah
mov     qword ptr [rbx+4F8h], 3F800000h
mov     [rbx+500h], edi
mov     dword ptr [rbx+504h], 3F800000h
mov     dword ptr [rbx+508h], 3F800000h
mov     [rbx+510h], cx
mov     [rbx+512h], cl
mov     [rbx+518h], rdi
mov     [rbx+520h], rdi
mov     dword ptr [rbx+528h], 4
mov     dword ptr [rbx+52Ch], 4
mov     [rbx+530h], cx
mov     [rbx+538h], rdi
mov     [rbx+540h], rdi
mov     [rbx+548h], edi
mov     dword ptr [rbx+54Ch], 3F000000h
mov     dword ptr [rbx+550h], 3EB33333h
mov     byte ptr [rbx+554h], 1
mov     dword ptr [rbx+558h], 3F800000h
mov     dword ptr [rbx+55Ch], 3F800000h
mov     dword ptr [rbx+560h], 3F000000h
mov     dword ptr [rbx+564h], 3ECCCCCDh
mov     dword ptr [rbx+568h], 3E4CCCCDh
mov     dword ptr [rbx+56Ch], 3D0F5C29h
mov     dword ptr [rbx+570h], 40800000h
mov     [rbx+574h], cl
mov     rax, rbx
mov     rbx, [rsp+28h+arg_0]
add     rsp, 20h
pop     rdi
retn
