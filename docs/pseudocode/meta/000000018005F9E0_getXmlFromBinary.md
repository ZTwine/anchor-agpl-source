# `getXmlFromBinary`

- **地址**：`0x18005f9e0`
- **大小**：170 字节
- **模块**：meta

**地址**：`0x18005f9e0`  
**范围**：`0x18005f9e0` – `0x18005fa8a`（170 字节）  
**伪代码行数**：34  
**模块**：`meta`  
**说明**：二进制 → XML


---

## 伪代码（Hex-Rays）

```c
_QWORD *__fastcall sub_18005F9E0(_QWORD *a1, unsigned __int8 *a2, int a3)
{
  int v4; // ecx
  __int64 v5; // r8
  __int64 v6; // rax
  _QWORD *result; // rax
  char v8; // [rsp+58h] [rbp+20h] BYREF

  if ( a3 > 8
    && (*a2 | ((a2[1] | (*((unsigned __int16 *)a2 + 1) << 8)) << 8)) == 0x21324356
    && (v4 = a2[4] | ((a2[5] | (*((unsigned __int16 *)a2 + 3) << 8)) << 8)) > 0 )
  {
    v5 = (unsigned int)(a3 - 8);
    if ( v4 < (int)v5 )
      v5 = (unsigned int)v4;
    v6 = sub_18003C770(a1: &v8, a2: a2 + 8, a3: v5);
    __wind
    {
      sub_180046360(a1, a2: v6);
      sub_180032FC0(a1: &v8);
      result = a1;
    }
    __unwind
    {
      sub_180032FC0(a1: &v8);
    }
  }
  else
  {
    *a1 = 0;
    return a1;
  }
  return result;
}
```
