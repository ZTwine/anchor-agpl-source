# `spaceMacro_to_9params`

- **地址**：`0x1804025e0`
- **大小**：365 字节
- **模块**：dsp

**地址**：`0x1804025e0`  
**范围**：`0x1804025e0` – `0x18040274d`（365 字节）  
**伪代码行数**：42  
**模块**：`dsp`  
**说明**：空间量 → 9 个宏参数


---

## 伪代码（Hex-Rays）

```c
float *__fastcall sub_1804025E0(float *a1, float a2)
{
  float *v4; // rdx
  float *v5; // rax
  float v6; // xmm3_4
  float v8; // xmm3_4
  int v9; // [rsp+40h] [rbp+8h] BYREF
  float v10; // [rsp+48h] [rbp+10h] BYREF
  int v11; // [rsp+50h] [rbp+18h] BYREF

  v10 = a2;
  if ( fdclass(X: a2) > 0 )
  {
    v6 = 0.0;
  }
  else
  {
    v11 = 1065353216;
    v9 = 0;
    v4 = (float *)&v9;
    if ( a2 >= 0.0 )
      v4 = &v10;
    v5 = (float *)&v11;
    if ( a2 <= 1.0 )
      v5 = v4;
    v6 = *v5;
  }
  *a1 = 1.0 - (float)(v6 * 0.44999999);
  a1[1] = 1.0 - (float)(v6 * 0.25);
  a1[3] = (float)(v6 * 25.0) + 5.0;
  a1[2] = 1.0 - (float)(v6 * 0.75);
  a1[5] = (float)(v6 * 69.0) + 11.0;
  a1[4] = (float)(v6 * 48.0) + 7.0;
  a1[7] = v6 * 0.1;
  a1[6] = v6 * 0.16;
  a1[8] = v6 * 0.059999999;
  v8 = (float)(v6 * 1.5) + 1.0;
  a1[9] = 12000.0 / v8;
  a1[10] = 8000.0 / v8;
  a1[11] = 5000.0 / v8;
  return a1;
}
```
