# `copyXmlToBinary`

- **地址**：`0x18005d410`
- **大小**：215 字节
- **模块**：meta

**地址**：`0x18005d410`  
**范围**：`0x18005d410` – `0x18005d4e7`（215 字节）  
**伪代码行数**：52  
**模块**：`meta`  
**说明**：XML → 二进制（magic 0x21324356）


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_18005D410(__int64 a1, _DWORD *a2)
{
  __int64 v4; // rax
  __int64 v5; // rax
  __int64 result; // rax
  _BYTE v7[8]; // [rsp+20h] [rbp-A8h] BYREF
  _BYTE v8[8]; // [rsp+28h] [rbp-A0h] BYREF
  _BYTE v9[24]; // [rsp+30h] [rbp-98h] BYREF
  _BYTE v10[8]; // [rsp+48h] [rbp-80h] BYREF
  _BYTE v11[8]; // [rsp+50h] [rbp-78h] BYREF
  _BYTE v12[24]; // [rsp+58h] [rbp-70h] BYREF
  _BYTE v13[88]; // [rsp+70h] [rbp-58h] BYREF

  sub_180030190(a1: v13, a2, a3: 0);
  __wind
  {
    ((void (*)(void))sub_1800513A0)();
    sub_1800513A0(a1: v13, a2: 0);
    v4 = sub_1800311A0(a1: v10);
    __wind
    {
      v5 = sub_18004DA20(a1: v4, a2: v7);
      __wind
      {
        sub_180051DF0(a1, a2: v13, a3: v5);
      }
      __unwind
      {
        sub_180033520(a1: v7);
      }
      sub_180032FC0(a1: v9);
      sub_180032FC0(a1: v8);
      sub_180032FC0(a1: v7);
      sub_180032FC0(a1: v12);
      sub_180032FC0(a1: v11);
      sub_180032FC0(a1: v10);
    }
    __unwind
    {
      sub_180033520(a1: v10);
    }
    sub_180050A90();
    sub_180033230(a1: v13);
    result = *(_QWORD *)a2;
    *(_DWORD *)(*(_QWORD *)a2 + 4LL) = a2[2] - 9;
  }
  __unwind
  {
    sub_180033230(a1: v13);
  }
  return result;
}
```
