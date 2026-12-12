# `getParamValue`

- **地址**：`0x1801ab980`
- **大小**：224 字节
- **模块**：meta

**地址**：`0x1801ab980`  
**范围**：`0x1801ab980` – `0x1801aba60`（224 字节）  
**伪代码行数**：30  
**模块**：`meta`  
**说明**：按名字取参数值


---

## 伪代码（Hex-Rays）

```c
double __fastcall sub_1801AB980(__int64 a1, const char *a2)
{
  double result; // xmm0_8
  unsigned int *v5; // rax
  _BYTE v6[24]; // [rsp+20h] [rbp-18h] BYREF
  __int64 v7; // [rsp+50h] [rbp+18h] BYREF

  if ( strcmp(Str1: a2, Str2: "posX") == 0 )
  {
    *(_QWORD *)&result = *(unsigned int *)sub_18034C1B0(a1, a2: v6);
  }
  else if ( strcmp(Str1: a2, Str2: "posY") == 0 )
  {
    *(_QWORD *)&result = *(unsigned int *)(sub_18034C1B0(a1, a2: v6) + 4);
  }
  else if ( strcmp(Str1: a2, Str2: "posZ") == 0 )
  {
    *(_QWORD *)&result = *(unsigned int *)(sub_18034C1B0(a1, a2: v6) + 8);
  }
  else
  {
    sub_180030EA0(a1: &v7, (__int64)a2);
    v5 = (unsigned int *)sub_1801A4D10();
    if ( v5 != nullptr )
      *(_QWORD *)&result = _mm_cvtsi32_si128(*v5).m128i_u64[0];
    else
      return 0.0;
  }
  return result;
}
```
