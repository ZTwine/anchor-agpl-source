; softClipHelper
; addr 0x1804049a0 - 0x180404a31  (145 bytes)
; IDA 9.4 导出

sub     rsp, 58h
movaps  [rsp+58h+var_18], xmm6
movaps  xmm6, xmm0
movaps  [rsp+58h+var_38], xmm8
call    _fdclass
test    ax, ax
jle     short loc_1804049BF
xorps   xmm6, xmm6
movss   xmm8, cs:dword_180445B64
movaps  xmm0, xmm6
andps   xmm0, cs:xmmword_18042DF50
comiss  xmm8, xmm0
jb      short loc_1804049EB
movaps  xmm0, xmm6
movaps  xmm6, [rsp+58h+var_18]
movaps  xmm8, [rsp+58h+var_38]
add     rsp, 58h
retn
subss   xmm0, xmm8
movaps  [rsp+58h+var_28], xmm7
divss   xmm0, cs:dword_180439B50; X
call    tanhf
mulss   xmm0, cs:dword_180439B50
movaps  xmm7, [rsp+58h+var_28]
addss   xmm0, xmm8
movaps  xmm8, [rsp+58h+var_38]
xorps   xmm0, xmm6
andps   xmm0, cs:xmmword_18042DF50
xorps   xmm0, xmm6
movaps  xmm6, [rsp+58h+var_18]
add     rsp, 58h
retn
