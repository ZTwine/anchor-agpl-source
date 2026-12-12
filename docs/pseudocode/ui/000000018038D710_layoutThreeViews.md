# `layoutThreeViews`

- **地址**：`0x18038d710`
- **大小**：447 字节
- **模块**：ui

**地址**：`0x18038d710`  
**范围**：`0x18038d710` – `0x18038d8cf`（447 字节）  
**伪代码行数**：77  
**模块**：`ui`  
**说明**：排版三个 SpatialView（主/Top/Side）


---

## 伪代码（Hex-Rays）

```c
__int64 *__fastcall sub_18038D710(__int64 a1)
{
  int v2; // r8d
  int v3; // ecx
  float v4; // xmm0_4
  int v5; // edx
  int v6; // ebx
  int v7; // ecx
  int v8; // edx
  __int64 *result; // rax
  __int64 v10; // rcx
  __int64 *v11; // rbx
  __int128 v12; // [rsp+30h] [rbp-40h] BYREF
  __int128 v13; // [rsp+40h] [rbp-30h] BYREF
  _QWORD v14[3]; // [rsp+50h] [rbp-20h] BYREF
  __int64 v15; // [rsp+68h] [rbp-8h] BYREF

  sub_180173210(a1, a2: &v12);
  if ( SDWORD2(v12) < 336 || (v2 = 160, SHIDWORD(v12) < 160) )
  {
    v14[0] = a1 + 408;
    v11 = v14;
    v14[1] = a1 + 3752;
    v14[2] = a1 + 7096;
    do
    {
      sub_18018D9D0(a1: *v11, a2: 0, a3: 0, a4: 0, a5: 0);
      result = &v15;
      ++v11;
    }
    while ( v11 != &v15 );
  }
  else
  {
    v3 = 160;
    if ( DWORD2(v12) - 180 > 160 )
      v3 = DWORD2(v12) - 180;
    v4 = (float)(DWORD2(v12) - 12);
    v5 = (int)(float)(v4 * 0.69999999);
    if ( v5 >= 160 )
    {
      v2 = (int)(float)(v4 * 0.69999999);
      if ( v3 < v5 )
        v2 = v3;
    }
    v6 = 12;
    LODWORD(v13) = v12;
    if ( SDWORD2(v12) < v2 )
      v2 = DWORD2(v12);
    *((_QWORD *)&v13 + 1) = __PAIR64__(HIDWORD(v12), v2);
    v7 = 12;
    if ( DWORD2(v12) - v2 < 12 )
      v7 = DWORD2(v12) - v2;
    DWORD2(v12) = DWORD2(v12) - v2 - v7;
    LODWORD(v12) = v12 + v7 + v2;
    DWORD1(v13) = DWORD1(v12);
    sub_18018DBD0(a1: a1 + 408, a2: &v13);
    DWORD1(v13) = DWORD1(v12);
    v8 = (HIDWORD(v12) - 12) / 2;
    if ( SHIDWORD(v12) < v8 )
      v8 = HIDWORD(v12);
    HIDWORD(v13) = v8;
    if ( HIDWORD(v12) - v8 < 12 )
      v6 = HIDWORD(v12) - v8;
    HIDWORD(v12) = HIDWORD(v12) - v8 - v6;
    DWORD1(v12) += v6 + v8;
    LODWORD(v13) = v12;
    DWORD2(v13) = DWORD2(v12);
    sub_18018DBD0(a1: a1 + 3752, a2: &v13);
    v13 = v12;
    result = (__int64 *)sub_18018DBD0(a1: a1 + 7096, a2: &v13);
    v10 = *(_QWORD *)(a1 + 48);
    if ( v10 != 0 )
      return (__int64 *)sub_18018ABE0(a1: v10);
  }
  return result;
}
```
