# `MotionState_fill`

- **地址**：`0x180350c90`
- **大小**：1492 字节
- **模块**：motion

**地址**：`0x180350c90`  
**范围**：`0x180350c90` – `0x180351264`（1492 字节）  
**伪代码行数**：153  
**模块**：`motion`  
**说明**：宿主参数→MotionState


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_180350C90(__int64 a1, __int64 a2, char a3)
{
  _OWORD *v6; // rdi
  __int64 v7; // rcx
  _QWORD *v8; // rax
  int v9; // ecx
  int v10; // edx
  float v11; // xmm7_4
  float v12; // xmm6_4
  float v13; // xmm0_4
  float v14; // xmm7_4
  float v15; // xmm6_4
  float v16; // xmm0_4
  bool v17; // al
  _OWORD *v18; // rax
  __int64 i; // rcx
  int v20; // ecx
  int v21; // edx
  float v22; // xmm7_4
  float v23; // xmm6_4
  float v24; // xmm0_4
  int v25; // eax
  _BYTE v27[1040]; // [rsp+20h] [rbp-468h] BYREF

  *(_DWORD *)a2 = 0;
  *(_DWORD *)(a2 + 4) = 4;
  *(_WORD *)(a2 + 8) = 0;
  *(_BYTE *)(a2 + 10) = 0;
  *(_QWORD *)(a2 + 12) = 0;
  *(_DWORD *)(a2 + 20) = 0;
  *(_DWORD *)(a2 + 24) = 1065353216;
  *(_DWORD *)(a2 + 28) = 1090519040;
  *(_QWORD *)(a2 + 32) = 1077936128;
  *(_DWORD *)(a2 + 40) = 0;
  *(_QWORD *)(a2 + 44) = 1065353216;
  *(_DWORD *)(a2 + 52) = 1050253722;
  *(_DWORD *)(a2 + 56) = -1046478848;
  *(_DWORD *)(a2 + 60) = 0;
  *(_DWORD *)(a2 + 64) = 1050253722;
  *(_DWORD *)(a2 + 68) = 1101004800;
  *(_BYTE *)(a2 + 72) = 0;
  *(_QWORD *)(a2 + 76) = 0;
  *(_BYTE *)(a2 + 84) = 0;
  *(_QWORD *)(a2 + 88) = 0;
  *(_QWORD *)(a2 + 96) = 0;
  *(_DWORD *)(a2 + 104) = -1082130432;
  *(_QWORD *)(a2 + 108) = 0;
  *(_DWORD *)(a2 + 116) = 0;
  *(_DWORD *)(a2 + 120) = 1065353216;
  *(_DWORD *)(a2 + 124) = 1084227584;
  *(_DWORD *)(a2 + 128) = 1065353216;
  *(_DWORD *)(a2 + 132) = 1119092736;
  *(_DWORD *)(a2 + 136) = 0x40000000;
  *(_QWORD *)(a2 + 144) = 0;
  *(_QWORD *)(a2 + 152) = 0;
  *(_DWORD *)(a2 + 160) = 0;
  v6 = (_OWORD *)(a2 + 164);
  memset(a1: (void *)(a2 + 164), Val: 0, Size: 0x400u);
  v7 = 64;
  v8 = (_QWORD *)(a2 + 172);
  do
  {
    *(v8 - 1) = 0;
    *v8 = 0;
    v8 += 2;
    --v7;
  }
  while ( v7 != 0 );
  *(_DWORD *)(a2 + 1188) = 0;
  *(_BYTE *)(a2 + 1192) = 0;
  *(_BYTE *)(a2 + 9) = sub_1801AB980(a1, a2: "motionSync") > 0.5;
  *(_DWORD *)(a2 + 4) = (int)sub_1801AB980(a1, a2: "motionSync") + 1;
  v9 = *(_DWORD *)(a1 + 54280);
  v10 = *(_DWORD *)(a1 + 54284);
  *(_DWORD *)(a2 + 12) = *(_DWORD *)(a1 + 54276);
  *(_DWORD *)(a2 + 16) = v9;
  *(_DWORD *)(a2 + 20) = v10;
  *(_DWORD *)(a2 + 24) = *(_DWORD *)(a1 + 54300);
  *(_DWORD *)a2 = (int)sub_1801AB980(a1, a2: "motion");
  *(float *)(a2 + 28) = sub_1801AB980(a1, a2: "duration");
  *(_BYTE *)(a2 + 8) = sub_1801AB980(a1, a2: "motionLoop") > 0.5;
  *(_BYTE *)(a2 + 10) = sub_1801AB980(a1, a2: "reverse") > 0.5;
  *(float *)(a2 + 32) = sub_1801AB980(a1, a2: "radius");
  *(float *)(a2 + 36) = sub_1801AB980(a1, a2: "motionHeight");
  *(float *)(a2 + 40) = sub_1801AB980(a1, a2: "heading");
  *(float *)(a2 + 44) = sub_1801AB980(a1, a2: "closest");
  v11 = sub_1801AB980(a1, a2: "startX");
  v12 = sub_1801AB980(a1, a2: "startY");
  v13 = sub_1801AB980(a1, a2: "startZ");
  *(float *)(a2 + 48) = v11;
  *(float *)(a2 + 52) = v12;
  *(float *)(a2 + 56) = v13;
  v14 = sub_1801AB980(a1, a2: "endX");
  v15 = sub_1801AB980(a1, a2: "endY");
  v16 = sub_1801AB980(a1, a2: "endZ");
  *(float *)(a2 + 60) = v14;
  *(float *)(a2 + 64) = v15;
  *(float *)(a2 + 68) = v16;
  v17 = *(_BYTE *)(a1 + 54364) != 0 && sub_1801AB980(a1, a2: "orbitCenter") < 0.5;
  *(_BYTE *)(a2 + 72) = v17;
  *(float *)(a2 + 76) = sub_1801AB980(a1, a2: "orbitStart");
  *(float *)(a2 + 80) = sub_1801AB980(a1, a2: "orbitTilt");
  v18 = (_OWORD *)sub_18034C610(a1, a2: v27);
  for ( i = 8; i != 0; --i )
  {
    *v6 = *v18;
    v6[1] = v18[1];
    v6[2] = v18[2];
    v6[3] = v18[3];
    v6[4] = v18[4];
    v6[5] = v18[5];
    v6[6] = v18[6];
    v6 += 8;
    *(v6 - 1) = v18[7];
    v18 += 8;
  }
  *(_QWORD *)v6 = *(_QWORD *)v18;
  *(_BYTE *)(a2 + 1192) = sub_1801AB980(a1, a2: "pathSmooth") > 0.5;
  if ( sub_1801AB980(a1, a2: "pathMode") > 0.5 && *(int *)(a2 + 1188) >= 2 )
    *(_DWORD *)a2 = 5;
  *(_BYTE *)(a2 + 84) = sub_1801AB980(a1, a2: "motionModel") > 0.5;
  v20 = *(_DWORD *)(a1 + 54340);
  v21 = *(_DWORD *)(a1 + 54344);
  *(_DWORD *)(a2 + 96) = *(_DWORD *)(a1 + 54336);
  *(_DWORD *)(a2 + 100) = v20;
  *(_DWORD *)(a2 + 104) = v21;
  v22 = sub_1801AB980(a1, a2: "centerX");
  v23 = sub_1801AB980(a1, a2: "centerY");
  v24 = sub_1801AB980(a1, a2: "centerZ");
  *(float *)(a2 + 108) = v22;
  *(float *)(a2 + 112) = v23;
  *(float *)(a2 + 116) = v24;
  *(_DWORD *)(a2 + 152) = *(_DWORD *)(a1 + 54308);
  *(_DWORD *)(a2 + 160) = *(_DWORD *)(a1 + 54316);
  if ( *(_BYTE *)(a1 + 52184) != 0 )
    v25 = *(_DWORD *)(a1 + 48904);
  else
    v25 = *(_DWORD *)(a1 + 54312);
  *(_DWORD *)(a2 + 156) = v25;
  *(_QWORD *)(a2 + 144) = *(_QWORD *)(a1 + 54320);
  *(_DWORD *)(a2 + 88) = (int)sub_1801AB980(a1, a2: "motionPlayback");
  *(_DWORD *)(a2 + 92) = (int)sub_1801AB980(a1, a2: "motionEasing");
  *(float *)(a2 + 120) = sub_1801AB980(a1, a2: "radiusEnd");
  *(float *)(a2 + 124) = sub_1801AB980(a1, a2: "heightEnd");
  *(float *)(a2 + 128) = sub_1801AB980(a1, a2: "turns");
  *(float *)(a2 + 132) = sub_1801AB980(a1, a2: "sweepEnd");
  *(float *)(a2 + 136) = sub_1801AB980(a1, a2: "figureWidth");
  if ( sub_1801AB980(a1, a2: "motionShape") > 0.5 )
    *(_DWORD *)a2 = (int)sub_1801AB980(a1, a2: "motionShape") + 5;
  if ( *(_BYTE *)(a1 + 58208) != 0 || a3 != 0 && sub_1801AB980(a1, a2: "motionEnabled") < 0.5 )
    *(_DWORD *)a2 = 0;
  return a2;
}
```
