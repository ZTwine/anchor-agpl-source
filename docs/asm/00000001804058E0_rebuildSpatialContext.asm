; rebuildSpatialContext
; addr 0x1804058e0 - 0x180405972  (146 bytes)
; IDA 9.4 导出

lock inc dword ptr [rcx+1758h]
xor     edx, edx
mov     [rcx+1764h], edx
mov     eax, edx
mov     [rcx+1768h], rdx
xchg    eax, [rcx+175Ch]
mov     eax, edx
xchg    eax, [rcx+1760h]
mov     [rcx+1764h], edx
mov     dword ptr [rcx+1780h], 7F7FFFFFh
mov     dword ptr [rcx+1778h], 7F7FFFFFh
mov     dword ptr [rcx+1770h], 7F7FFFFFh
mov     dword ptr [rcx+1784h], 0FF7FFFFFh
mov     dword ptr [rcx+177Ch], 0FF7FFFFFh
mov     dword ptr [rcx+1774h], 0FF7FFFFFh
mov     [rcx+17A0h], rdx
mov     [rcx+1798h], rdx
mov     [rcx+1790h], rdx
mov     [rcx+1788h], edx
mov     [rcx+17A8h], rdx
lock inc dword ptr [rcx+1758h]
retn
