# `SpatialView_paint`

- **地址**：`0x1803e7710`
- **大小**：19468 字节
- **模块**：ui

**地址**：`0x1803e7710`  
**范围**：`0x1803e7710` – `0x1803ec31c`（19468 字节）  
**伪代码行数**：3175  
**模块**：`ui`  
**说明**：⭐ SpatialView::paint（19KB）


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1803E7710(__int64 a1, _QWORD **a2)
{
  _QWORD **v2; // r12
  unsigned __int64 v4; // r14
  int v5; // r15d
  __int64 v6; // rax
  int v7; // edi
  __int64 v8; // rax
  int v9; // ebx
  _OWORD *v10; // rax
  float v11; // xmm0_4
  float v12; // xmm1_4
  __int64 v13; // rax
  int *v14; // rax
  __int128 *v15; // rax
  unsigned int *v16; // rax
  int *v17; // rax
  char v18; // di
  int v19; // edx
  int v20; // r8d
  int v21; // ecx
  int v22; // eax
  float *v23; // rax
  float v24; // xmm1_4
  __int64 v25; // rax
  int *v26; // rax
  __int64 i; // rcx
  char v28; // si
  __int64 v29; // rbx
  __int64 v30; // rdi
  __m128 v31; // xmm1
  __m128 v32; // xmm1
  unsigned int *v33; // rax
  __m128 v34; // xmm0
  __m128 v35; // xmm1
  unsigned __int64 v36; // rdx
  __int64 v37; // rax
  __int64 v38; // rax
  double v39; // xmm1_8
  unsigned __int64 v40; // rcx
  double v41; // xmm0_8
  double v42; // xmm0_8
  unsigned __int64 v43; // rax
  unsigned __int64 v44; // r12
  char v45; // r14
  unsigned __int64 v46; // rsi
  __int64 v47; // rbx
  __int64 v48; // rdi
  __m128 v49; // xmm1
  __m128 v50; // xmm1
  unsigned int *v51; // rax
  __m128 v52; // xmm0
  __m128 v53; // xmm1
  unsigned __int64 v54; // rdx
  __int64 v55; // rax
  __m128i v56; // xmm2
  __int64 v57; // rax
  int v58; // eax
  int v59; // ebx
  _BYTE *v60; // rdi
  float *v61; // rsi
  int v62; // xmm8_4
  int v63; // xmm7_4
  float v64; // xmm6_4
  float *v65; // rax
  float v66; // xmm10_4
  float v67; // xmm11_4
  int v68; // eax
  int v69; // xmm6_4
  __int64 v70; // rdx
  int v71; // edx
  int v72; // r8d
  int v73; // r9d
  __int64 *v74; // rax
  int v75; // r8d
  int v76; // r9d
  __int64 v77; // rsi
  __int64 j; // rbx
  __int64 v79; // rax
  int v80; // xmm6_4
  __m128 v81; // xmm1
  int v82; // xmm7_4
  float v83; // xmm0_4
  float v84; // xmm8_4
  float v85; // xmm3_4
  float v86; // xmm0_4
  double v87; // xmm7_8
  double v88; // xmm6_8
  __m128 v89; // xmm1
  float v90; // xmm6_4
  unsigned int *v91; // rax
  int v92; // edx
  int v93; // r8d
  int v94; // r9d
  unsigned int *v95; // rax
  __m128 v96; // xmm0
  __m128 v97; // xmm1
  unsigned int *v98; // rax
  __m128 v99; // xmm0
  __m128 v100; // xmm1
  unsigned int *v101; // rax
  __m128 v102; // xmm0
  __m128 v103; // xmm1
  unsigned int *v104; // rax
  __m128 v105; // xmm0
  __m128 v106; // xmm1
  unsigned int *v107; // rax
  int v108; // xmm6_4
  float v109; // xmm0_4
  __int64 v110; // rbx
  __int64 v111; // rax
  __m128i si128; // xmm6
  double v113; // xmm0_8
  float v114; // xmm0_4
  float v115; // xmm2_4
  int v116; // r8d
  int v117; // r9d
  float v118; // xmm7_4
  float v119; // xmm8_4
  float v120; // xmm11_4
  float v121; // xmm10_4
  int *v122; // rbx
  float v123; // xmm6_4
  float v124; // xmm2_4
  float v125; // xmm5_4
  float v126; // xmm3_4
  float v127; // xmm6_4
  float v128; // xmm10_4
  unsigned __int64 *v129; // rax
  __m128 v130; // xmm1
  float *v131; // rax
  float v132; // xmm7_4
  float v133; // xmm6_4
  __int64 v134; // rax
  unsigned int *v135; // rax
  int v136; // edx
  int v137; // r8d
  int v138; // r9d
  int v139; // edx
  int v140; // r8d
  int v141; // r9d
  __int64 v142; // rax
  __int64 v143; // rax
  float v144; // xmm6_4
  float v145; // xmm7_4
  const char *v146; // rdx
  int v147; // eax
  float v148; // xmm3_4
  float v149; // xmm5_4
  __int64 v150; // rax
  int v151; // edx
  int v152; // r8d
  int v153; // r9d
  float v154; // xmm5_4
  float v155; // xmm2_4
  float v156; // xmm4_4
  float v157; // xmm5_4
  char v158; // di
  float v159; // xmm1_4
  float v160; // xmm5_4
  float v161; // xmm5_4
  float v162; // xmm0_4
  float v163; // xmm2_4
  _QWORD *v164; // rcx
  unsigned int *v165; // rax
  int v166; // edx
  int v167; // r8d
  int v168; // r9d
  int v169; // eax
  float v170; // xmm6_4
  float v171; // xmm8_4
  double v172; // xmm6_8
  bool v173; // cc
  bool v174; // al
  float v175; // xmm11_4
  float v176; // xmm4_4
  float v177; // xmm12_4
  float v178; // xmm5_4
  float v179; // xmm13_4
  float v180; // xmm2_4
  float v181; // xmm14_4
  float *v182; // r10
  float v183; // xmm0_4
  float v184; // xmm5_4
  float v185; // xmm4_4
  float v186; // xmm1_4
  float v187; // xmm2_4
  float v188; // xmm3_4
  float v189; // xmm6_4
  char v190; // r8
  __m128 *v191; // rdx
  __m128 *k; // rax
  __m128 v193; // xmm1
  float v194; // xmm2_4
  float v195; // xmm3_4
  float v196; // xmm1_4
  float *v197; // rax
  __int64 m; // r9
  float v199; // xmm2_4
  float v200; // xmm1_4
  __int64 v201; // rdx
  unsigned int *v202; // rax
  __int64 v203; // rax
  __int64 v204; // rax
  __int64 v205; // rdx
  float v206; // xmm6_4
  float v207; // xmm7_4
  float v208; // xmm8_4
  float v209; // xmm10_4
  float v210; // xmm2_4
  __int64 v211; // rbx
  __int64 v212; // rax
  __int64 v213; // rax
  __int64 v214; // rax
  int v215; // edi
  int v216; // ebx
  int v217; // eax
  _OWORD *v218; // rdx
  unsigned __int8 v219; // si
  __int64 v220; // rax
  __int128 v221; // xmm2
  __int64 v222; // rax
  __int64 v223; // rax
  int v224; // eax
  float v225; // xmm2_4
  float v226; // xmm6_4
  float v227; // xmm13_4
  float v228; // xmm7_4
  __m128 **v229; // rsi
  __int64 v230; // r14
  unsigned __int64 *v231; // r15
  __m128 v232; // xmm1
  float *v233; // rax
  float v234; // xmm1_4
  float v235; // xmm0_4
  float v236; // xmm5_4
  float v237; // xmm3_4
  float v238; // xmm4_4
  float v239; // xmm1_4
  float v240; // xmm2_4
  char v241; // dl
  __m128 *v242; // r8
  __m128 *n; // rax
  __m128 v244; // xmm1
  float v245; // xmm4_4
  float v246; // xmm2_4
  float v247; // xmm3_4
  bool v248; // cl
  _BYTE *v249; // r8
  float *v250; // rax
  __int64 ii; // r9
  float v252; // xmm2_4
  float v253; // xmm1_4
  bool v254; // cl
  int *v255; // rdx
  int v256; // eax
  int v257; // edi
  int v258; // ebx
  int v259; // eax
  __int128 v260; // xmm6
  _OWORD *v261; // rdx
  void *v262; // rcx
  int v263; // r15d
  int v264; // r12d
  int v265; // r10d
  __int64 v266; // rbx
  _QWORD *ThreadLocalStoragePointer; // rdi
  __int64 v268; // rsi
  __m128 **v269; // r14
  float v270; // xmm13_4
  float v271; // xmm14_4
  float v272; // xmm15_4
  _QWORD **v273; // r15
  int v274; // eax
  float v275; // xmm8_4
  float v276; // xmm6_4
  float v277; // xmm7_4
  void *v278; // rdx
  __int64 v279; // r9
  int v280; // ebx
  double *v281; // rdx
  int v282; // r15d
  const char *v283; // rdx
  float v284; // xmm6_4
  float v285; // xmm7_4
  const char *v286; // rdx
  __int64 v287; // r9
  int v288; // ebx
  double *v289; // rdx
  int v290; // r15d
  void *v291; // rdx
  float v292; // xmm7_4
  float v293; // xmm6_4
  void *v294; // rdx
  int v295; // ebx
  double *v296; // rdx
  int v297; // r15d
  void *v298; // rdx
  float v299; // xmm6_4
  const char *v300; // rdx
  double *v301; // rdx
  const char *v302; // rdx
  float v303; // xmm0_4
  float v304; // xmm3_4
  float v305; // xmm11_4
  float v306; // xmm12_4
  float *v307; // r9
  float jj; // xmm5_4
  float v309; // xmm6_4
  float v310; // xmm5_4
  float v311; // xmm1_4
  float v312; // xmm2_4
  float v313; // xmm3_4
  float v314; // xmm4_4
  char v315; // dl
  __m128 *v316; // r8
  __m128 *kk; // rcx
  float v318; // xmm3_4
  float v319; // xmm4_4
  float v320; // xmm2_4
  float v321; // xmm1_4
  bool v322; // al
  __int64 v323; // rax
  __int64 mm; // r8
  float v325; // xmm2_4
  float v326; // xmm1_4
  bool v327; // cl
  __int128 v328; // xmm6
  __int64 v329; // rdx
  unsigned int *v330; // rax
  __int64 v331; // rdx
  float v332; // xmm7_4
  __int64 v333; // rax
  int v334; // edi
  int v335; // ebx
  int v336; // eax
  _OWORD *v337; // rdx
  unsigned __int64 *v338; // rax
  __m128 v339; // xmm1
  float *v340; // rax
  float v341; // xmm6_4
  float v342; // xmm7_4
  int v343; // ecx
  int v344; // edx
  float *v345; // rax
  __int64 v346; // xmm5_8
  float v347; // xmm3_4
  float v348; // xmm0_4
  float v349; // xmm1_4
  float v350; // xmm4_4
  int v351; // edx
  int v352; // r8d
  int v353; // r9d
  int v354; // xmm0_4
  unsigned int *v355; // rax
  _QWORD **v356; // rsi
  __int64 v357; // rax
  int v358; // eax
  int v359; // edx
  int v360; // r8d
  int v361; // r9d
  int v362; // edx
  int v363; // r8d
  int v364; // r9d
  __int64 v365; // rax
  __int64 v366; // rbx
  __int64 v367; // rax
  __int64 v368; // rax
  __int64 v369; // rax
  __int64 v370; // rax
  void (__fastcall ***v371)(_QWORD, __int64); // rcx
  int v372; // eax
  void *v373; // rbx
  void *v374; // rdi
  const char *v375; // rdx
  int v376; // r14d
  _QWORD *v377; // rax
  int v378; // r15d
  const char *v379; // rdx
  int *v380; // rdx
  int v381; // r15d
  const char *v382; // rdx
  int v383; // eax
  double *v384; // rdx
  int v385; // edi
  int v386; // ebx
  int v387; // eax
  int v388; // ecx
  __int64 v389; // rax
  __int64 v390; // rax
  __int64 v391; // rax
  __int64 v392; // rdx
  __int64 v393; // rax
  int v394; // ebx
  const char *v395; // rdx
  __int64 v396; // rax
  __int64 v397; // rbx
  void *v398; // rdx
  int v399; // r14d
  __int64 v400; // rax
  void *v401; // rdx
  int v402; // r14d
  double *v403; // rax
  int v404; // r15d
  int v405; // eax
  void *v406; // rdx
  _QWORD *v407; // rax
  int v408; // r15d
  void *v409; // rdx
  int *v410; // rdx
  void *v411; // rdx
  int v412; // r15d
  char v413; // cl
  void *v414; // rdx
  int v415; // ebx
  int v416; // edi
  void *v417; // rdx
  float *v418; // rax
  int v419; // r15d
  void *v420; // rdx
  float *v421; // rdx
  int v422; // r15d
  void *v423; // rdx
  float v424; // xmm7_4
  float v425; // xmm6_4
  int v426; // ebx
  int v427; // eax
  float *v428; // rcx
  int v429; // edi
  void *v430; // rdx
  int v431; // r14d
  float *v432; // rax
  int v433; // r15d
  void *v434; // rdx
  int v435; // edx
  __int64 v436; // rax
  __int64 result; // rax
  __int64 v438; // rax
  __int64 v439; // rbx
  void (__fastcall ***v440)(_QWORD, __int64); // rcx
  __int16 v441; // [rsp+58h] [rbp-B0h]
  char v442; // [rsp+58h] [rbp-B0h]
  __int16 v443; // [rsp+58h] [rbp-B0h]
  __int16 v444; // [rsp+58h] [rbp-B0h]
  int v445; // [rsp+58h] [rbp-B0h]
  int v446; // [rsp+58h] [rbp-B0h]
  char v447; // [rsp+5Ch] [rbp-ACh]
  unsigned __int8 v448; // [rsp+5Dh] [rbp-ABh]
  _BYTE v449[12]; // [rsp+68h] [rbp-A0h] BYREF
  double v450; // [rsp+78h] [rbp-90h] BYREF
  int v451[4]; // [rsp+80h] [rbp-88h] BYREF
  __int64 v452; // [rsp+90h] [rbp-78h] BYREF
  float v453; // [rsp+98h] [rbp-70h]
  int v454; // [rsp+A0h] [rbp-68h]
  int v455[2]; // [rsp+A8h] [rbp-60h] BYREF
  float v456; // [rsp+B0h] [rbp-58h]
  int v457; // [rsp+B8h] [rbp-50h] BYREF
  _QWORD **v458; // [rsp+C0h] [rbp-48h] BYREF
  __int64 v459; // [rsp+C8h] [rbp-40h] BYREF
  float v460; // [rsp+D0h] [rbp-38h]
  float v461; // [rsp+D8h] [rbp-30h] BYREF
  float v462; // [rsp+DCh] [rbp-2Ch]
  float v463; // [rsp+E0h] [rbp-28h]
  float v464; // [rsp+E4h] [rbp-24h]
  __int64 v465; // [rsp+E8h] [rbp-20h] BYREF
  float v466; // [rsp+F0h] [rbp-18h] BYREF
  float v467[4]; // [rsp+F8h] [rbp-10h] BYREF
  float v468[4]; // [rsp+108h] [rbp+0h] BYREF
  __int128 v469; // [rsp+118h] [rbp+10h] BYREF
  double v470; // [rsp+128h] [rbp+20h] BYREF
  int v471; // [rsp+130h] [rbp+28h]
  int v472; // [rsp+138h] [rbp+30h] BYREF
  __int64 v473; // [rsp+140h] [rbp+38h] BYREF
  float v474; // [rsp+148h] [rbp+40h] BYREF
  float v475[6]; // [rsp+150h] [rbp+48h] BYREF
  void *Block[2]; // [rsp+168h] [rbp+60h] BYREF
  __int64 v477; // [rsp+178h] [rbp+70h]
  _QWORD **v478; // [rsp+180h] [rbp+78h]
  __int128 v479; // [rsp+188h] [rbp+80h]
  __int128 v480; // [rsp+198h] [rbp+90h]
  int v481; // [rsp+1A8h] [rbp+A0h]
  int v482[4]; // [rsp+1B8h] [rbp+B0h] BYREF
  __int128 v483; // [rsp+1C8h] [rbp+C0h] BYREF
  __int128 v484; // [rsp+1D8h] [rbp+D0h]
  __int128 v485; // [rsp+1E8h] [rbp+E0h]
  int v486; // [rsp+1F8h] [rbp+F0h]
  float v487; // [rsp+21Ch] [rbp+114h]
  int v488; // [rsp+220h] [rbp+118h]
  _DWORD v489[2]; // [rsp+238h] [rbp+130h] BYREF
  char v490[8]; // [rsp+240h] [rbp+138h] BYREF
  _BYTE v491[16]; // [rsp+248h] [rbp+140h] BYREF
  __int64 v492; // [rsp+258h] [rbp+150h] BYREF
  _QWORD **v493; // [rsp+260h] [rbp+158h] BYREF
  __int128 v494; // [rsp+268h] [rbp+160h] BYREF
  __int64 *v495; // [rsp+278h] [rbp+170h]
  float *v496; // [rsp+280h] [rbp+178h]
  __int64 *v497; // [rsp+288h] [rbp+180h] BYREF
  float *v498; // [rsp+290h] [rbp+188h]
  __m128i *v499; // [rsp+298h] [rbp+190h]
  _BYTE v500[56]; // [rsp+2A0h] [rbp+198h] BYREF
  char v501[8]; // [rsp+2D8h] [rbp+1D0h] BYREF
  int v502[4]; // [rsp+2E0h] [rbp+1D8h] BYREF
  __int128 v503; // [rsp+2F0h] [rbp+1E8h]
  __int128 v504; // [rsp+300h] [rbp+1F8h]
  __int128 v505; // [rsp+310h] [rbp+208h]
  int v506; // [rsp+320h] [rbp+218h]
  __int128 v507; // [rsp+328h] [rbp+220h] BYREF
  _QWORD v508[8]; // [rsp+338h] [rbp+230h] BYREF
  __m128i v509[2]; // [rsp+378h] [rbp+270h] BYREF
  __int64 v510; // [rsp+3A0h] [rbp+298h] BYREF
  int v511[4]; // [rsp+3A8h] [rbp+2A0h] BYREF
  float v512[8]; // [rsp+3B8h] [rbp+2B0h] BYREF
  float v513; // [rsp+3D8h] [rbp+2D0h] BYREF
  float v514; // [rsp+3DCh] [rbp+2D4h]
  float v515; // [rsp+3E0h] [rbp+2D8h]
  float v516; // [rsp+3E4h] [rbp+2DCh]
  __m128i v517; // [rsp+3E8h] [rbp+2E0h] BYREF
  float v518; // [rsp+3F8h] [rbp+2F0h]
  int v519; // [rsp+3FCh] [rbp+2F4h]
  float v520; // [rsp+400h] [rbp+2F8h]
  int v521; // [rsp+404h] [rbp+2FCh]
  int v522; // [rsp+408h] [rbp+300h]
  int v523; // [rsp+40Ch] [rbp+304h]
  float v524; // [rsp+410h] [rbp+308h]
  int v525; // [rsp+414h] [rbp+30Ch]
  float v526; // [rsp+418h] [rbp+310h]
  int v527; // [rsp+41Ch] [rbp+314h]
  float v528; // [rsp+420h] [rbp+318h]
  int v529; // [rsp+424h] [rbp+31Ch]
  _QWORD v530[8]; // [rsp+428h] [rbp+320h] BYREF
  int v531; // [rsp+468h] [rbp+360h] BYREF
  float v532[127]; // [rsp+46Ch] [rbp+364h] BYREF
  _BYTE v533[1024]; // [rsp+668h] [rbp+560h] BYREF
  int v534; // [rsp+A68h] [rbp+960h]
  float v535; // [rsp+B18h] [rbp+A10h]
  float v536; // [rsp+B1Ch] [rbp+A14h] BYREF
  float v537; // [rsp+B20h] [rbp+A18h]
  float v538; // [rsp+B24h] [rbp+A1Ch]
  float v539; // [rsp+B28h] [rbp+A20h]
  float v540; // [rsp+B2Ch] [rbp+A24h]
  float v541; // [rsp+B30h] [rbp+A28h]
  float v542; // [rsp+B34h] [rbp+A2Ch]
  float v543; // [rsp+B38h] [rbp+A30h]
  float v544; // [rsp+B3Ch] [rbp+A34h]
  float v545; // [rsp+B40h] [rbp+A38h]
  float v546; // [rsp+B44h] [rbp+A3Ch]
  _QWORD v547[22]; // [rsp+B48h] [rbp+A40h] BYREF

  v2 = a2;
  v458 = a2;
  v4 = 0;
  v5 = 0;
  v454 = 0;
  v441 = 0;
  v472 = 0;
  v467[0] = 0.0;
  if ( ((__int64 (*)(void))sub_180174E10)() != 0 )
  {
    v6 = sub_180174E10(a1);
    v7 = (*(__int64 (__fastcall **)(__int64))(*(_QWORD *)v6 + 296LL))(a1: v6);
  }
  else
  {
    v7 = -1;
  }
  sub_1800324D0(a1: v512, a2: 4294967294LL);
  __wind
  {
    sub_18002FF20(a1: v451, a2: "listenerPeerBackend");
    __wind
    {
      v8 = sub_180040DD0(a1: a1 + 136, a2: &v513, a3: v451, a4: v512);
      v9 = sub_180034400(a1: v8);
      sub_180033B40(a1: &v513);
    }
    __unwind
    {
      sub_180032FC0(a1: v451);
    }
    sub_180032FC0(a1: v451);
    sub_180033B40(a1: v512);
    if ( v9 != v7 )
      *(_BYTE *)(a1 + 1102) = 1;
  }
  __unwind
  {
    sub_180033B40(a1: v512);
  }
  ++*(_DWORD *)(a1 + 1136);
  sub_1800A7710(a1: &v510, a2: v2);
  v10 = (_OWORD *)sub_180173210(a1, a2: &v513);
  __wind
  {
    *(_OWORD *)v512 = *v10;
    sub_18012E850(a1: v2, a2: v512);
    v11 = (*(float (__fastcall **)(_QWORD *))(*v2[1] + 32LL))(a1: v2[1]);
    if ( v11 >= 1.0 )
      v12 = fminf(2.0, v11);
    else
      v12 = 1.0;
    if ( fabs(v12 - *(float *)(a1 + 928)) > 0.001 )
    {
      *(float *)(a1 + 928) = v12;
      *(_BYTE *)(a1 + 1102) = 1;
    }
    sub_1803EF0F0(a1);
    if ( *(_BYTE *)(a1 + 1102) != 0 || (unsigned __int8)sub_180041C90(a1: a1 + 920) == 0 )
      sub_1803EC4D0(a1);
    sub_180136270(a1: v2);
    v13 = sub_18038F370(a1: v502, a2: a1);
    *(_OWORD *)v482 = *(_OWORD *)v13;
    v483 = *(_OWORD *)(v13 + 16);
    v484 = *(_OWORD *)(v13 + 32);
    v485 = *(_OWORD *)(v13 + 48);
    v486 = *(_DWORD *)(v13 + 64);
    sub_1800DED40(a1: v2, a2: (unsigned int)v482[0]);
    sub_180136270(a1: v2);
    v14 = (int *)sub_180173210(a1, a2: &v513);
    v512[0] = (float)*v14;
    v512[1] = (float)v14[1];
    v512[2] = (float)v14[2];
    v512[3] = (float)v14[3];
    sub_1800DC560(a1: (_DWORD)v2, a2: a1 + 920, a3: (unsigned int)v512, a4: 64, a5: 0);
    sub_180136270(a1: v2);
    v15 = (__int128 *)sub_18038F370(a1: v482, a2: a1);
    v507 = *v15;
    qmemcpy(v508, v15 + 1, 52);
    v16 = (unsigned int *)sub_18013E680(a1: (char *)&v507 + 12, a2: &v474);
    sub_180134C60(a1: v2, a2: *v16);
    v17 = (int *)sub_180173210(a1, a2: &v513);
    v512[0] = (float)*v17 - -0.5;
    v512[1] = (float)v17[1] - -0.5;
    v512[2] = fmaxf((float)v17[2] - 1.0, 0.0);
    v512[3] = fmaxf((float)v17[3] - 1.0, 0.0);
    sub_1800DCD90(a1: v2, a2: v512);
    v448 = *(_BYTE *)(*(_QWORD *)(a1 + 528) + 54362LL);
    v18 = sub_1803E5F00(a1: *(_QWORD *)(a1 + 528));
    v447 = v18;
    v19 = *(_DWORD *)(a1 + 64) - 24;
    v20 = *(_DWORD *)(a1 + 68) - 76;
    v461 = 12.0;
    v462 = 39.0;
    v21 = 1;
    if ( v19 > 1 )
      v21 = v19;
    v463 = (float)v21;
    v22 = 24;
    if ( v20 > 24 )
      v22 = v20;
    v464 = (float)v22;
    LODWORD(v469) = fmaxf((float)v21 - 24.0, 0.0);
    v466 = fmaxf((float)v22 - 16.0, 0.0);
    sub_1803E34F0(a1, a2: &v452);
    *(_QWORD *)v511 = v452;
    *(float *)&v511[2] = v453;
    v23 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v468, a3: v511);
    v24 = v23[1] + 39.0;
    *(float *)&v465 = *v23 + 12.0;
    *((float *)&v465 + 1) = v24;
    sub_1803F0CC0(a1, a2: &v473);
    memset(v511, 0, 12);
    v474 = *(float *)(sub_1803DEE70(a1: a1 + 716, a2: v468, a3: v511) + 4) + 39.0;
    v25 = *(_QWORD *)(a1 + 976);
    if ( v25 != *(_QWORD *)(a1 + 984) )
      *(_QWORD *)(a1 + 984) = v25;
    __wind
    {
      v26 = &v531;
      for ( i = 64; i != 0; --i )
      {
        *(_QWORD *)v26 = 0;
        v26 += 2;
      }
    }
    __unwind
    {
      __std_terminate();
    }
    memset(v530, 0, sizeof(v530));
    v457 = 0;
    sub_1800A7710(a1: v468, a2: v2);
    __wind
    {
      *(double *)v455 = v461 + 6.755399441055744e15;
      v470 = v462 + 6.755399441055744e15;
      *(double *)v451 = v463 + 6.755399441055744e15;
      v450 = v464 + 6.755399441055744e15;
      v512[0] = *(float *)v455;
      v512[1] = *(float *)&v470;
      v512[2] = *(float *)v451;
      v512[3] = *(float *)&v450;
      sub_18012E850(a1: v2, a2: v512);
      if ( v18 != 0 && *(_QWORD *)(a1 + 952) != *(_QWORD *)(a1 + 960) )
      {
        sub_1800A4210(a1: v482);
        __wind
        {
          v28 = 0;
          v29 = *(_QWORD *)(a1 + 952);
          if ( (*(_QWORD *)(a1 + 960) - v29) / 12 != 0 )
          {
            v30 = 0;
            do
            {
              v31 = (__m128)*(unsigned __int64 *)(v30 + v29);
              *(_DWORD *)v449 = *(_QWORD *)(v30 + v29);
              *(double *)v455 = *(double *)v31.m128_u64;
              *(_DWORD *)&v449[4] = _mm_shuffle_ps(v31, v31, 85).m128_u32[0];
              *(_DWORD *)&v449[8] = *(_DWORD *)(v30 + v29 + 8);
              if ( sub_1803D8C90(a1: a1 + 716, a2: v449) > 0.2 )
              {
                v32 = (__m128)*(unsigned __int64 *)(v30 + v29);
                LODWORD(v459) = *(_QWORD *)(v30 + v29);
                *(double *)v455 = *(double *)v32.m128_u64;
                HIDWORD(v459) = _mm_shuffle_ps(v32, v32, 85).m128_u32[0];
                v460 = *(float *)(v30 + v29 + 8);
                v33 = (unsigned int *)sub_1803DEE70(a1: a1 + 716, a2: v511, a3: &v459);
                v34 = (__m128)*v33;
                v34.m128_f32[0] = v34.m128_f32[0] + 12.0;
                v35 = (__m128)v33[1];
                v35.m128_f32[0] = v35.m128_f32[0] + 39.0;
                v36 = _mm_unpacklo_ps(v34, v35).m128_u64[0];
                if ( v28 != 0 )
                  sub_18011FDE0(a1: v482, a2: v36);
                else
                  sub_180139C30(a1: v482, a2: v36);
                v28 = 1;
              }
              else
              {
                v28 = 0;
              }
              ++v4;
              v30 += 12;
              v29 = *(_QWORD *)(a1 + 952);
            }
            while ( v4 < (*(_QWORD *)(a1 + 960) - v29) / 12 );
            v2 = v458;
          }
          v37 = sub_18038F370(a1: Block, a2: a1);
          *(_OWORD *)v502 = *(_OWORD *)v37;
          v503 = *(_OWORD *)(v37 + 16);
          v504 = *(_OWORD *)(v37 + 32);
          v505 = *(_OWORD *)(v37 + 48);
          v506 = *(_DWORD *)(v37 + 64);
          sub_180134C60(a1: v2, a2: DWORD2(v503));
          *(__m128i *)Block = _mm_load_si128((const __m128i *)&xmmword_180442450);
          v477 = 1065353216;
          v38 = sub_1800A4230(a1: v512);
          sub_18013A900(a1: v2, a2: v482, a3: v38, a4: Block);
          if ( *(int *)sub_180350C90(a1: *(_QWORD *)(a1 + 528), a2: (__int64)v533, a3: 1) > 0 )
          {
            sub_1800A4210(a1: v502);
            __wind
            {
              if ( *(_BYTE *)(a1 + 2213) != 0 )
                v39 = *(double *)(a1 + 2224);
              else
                v39 = *(float *)(*(_QWORD *)(a1 + 528) + 52188LL);
              v40 = ((__int64)((unsigned __int128)((__int64)(*(_QWORD *)(a1 + 960) - *(_QWORD *)(a1 + 952))
                                                 * (__int128)0x2AAAAAAAAAAAAAABLL) >> 64) >> 1)
                  + ((unsigned __int64)((unsigned __int128)((__int64)(*(_QWORD *)(a1 + 960) - *(_QWORD *)(a1 + 952))
                                                          * (__int128)0x2AAAAAAAAAAAAAABLL) >> 64) >> 63)
                  - 1;
              if ( (v40 & 0x8000000000000000uLL) != 0LL )
                v41 = (double)(int)(v40 & 1 | (v40 >> 1)) + (double)(int)(v40 & 1 | (v40 >> 1));
              else
                v41 = (double)(int)v40;
              v42 = v41 * v39;
              v43 = 0;
              if ( v42 >= 9.223372036854776e18 )
              {
                v42 = v42 - 9.223372036854776e18;
                if ( v42 < 9.223372036854776e18 )
                  v43 = 0x8000000000000000uLL;
              }
              v44 = v43 + (unsigned int)(int)v42;
              v45 = 0;
              v46 = 0;
              v47 = 0;
              do
              {
                v48 = *(_QWORD *)(a1 + 952);
                if ( v46 >= (*(_QWORD *)(a1 + 960) - v48) / 12 )
                  break;
                v49 = (__m128)*(unsigned __int64 *)(v47 + v48);
                *(_DWORD *)v449 = *(_QWORD *)(v47 + v48);
                *(double *)v455 = *(double *)v49.m128_u64;
                *(_DWORD *)&v449[4] = _mm_shuffle_ps(v49, v49, 85).m128_u32[0];
                *(_DWORD *)&v449[8] = *(_DWORD *)(v47 + v48 + 8);
                if ( sub_1803D8C90(a1: a1 + 716, a2: v449) > 0.2 )
                {
                  v50 = (__m128)*(unsigned __int64 *)(v47 + v48);
                  LODWORD(v459) = *(_QWORD *)(v47 + v48);
                  *(double *)v455 = *(double *)v50.m128_u64;
                  HIDWORD(v459) = _mm_shuffle_ps(v50, v50, 85).m128_u32[0];
                  v460 = *(float *)(v47 + v48 + 8);
                  v51 = (unsigned int *)sub_1803DEE70(a1: a1 + 716, a2: v511, a3: &v459);
                  v52 = (__m128)*v51;
                  v52.m128_f32[0] = v52.m128_f32[0] + 12.0;
                  v53 = (__m128)v51[1];
                  v53.m128_f32[0] = v53.m128_f32[0] + 39.0;
                  v54 = _mm_unpacklo_ps(v52, v53).m128_u64[0];
                  if ( v45 != 0 )
                    sub_18011FDE0(a1: v502, a2: v54);
                  else
                    sub_180139C30(a1: v502, a2: v54);
                  v45 = 1;
                }
                else
                {
                  v45 = 0;
                }
                ++v46;
                v47 += 12;
              }
              while ( v46 <= v44 );
              v55 = sub_18038F370(a1: &v492, a2: a1);
              *(_OWORD *)Block = *(_OWORD *)v55;
              v56 = *(__m128i *)(v55 + 16);
              v479 = *(_OWORD *)(v55 + 32);
              v480 = *(_OWORD *)(v55 + 48);
              v481 = *(_DWORD *)(v55 + 64);
              v2 = v458;
              sub_180134C60(a1: v458, a2: HIDWORD(_mm_srli_si128(v56, 8).m128i_u64[0]));
              *(__m128i *)Block = _mm_load_si128((const __m128i *)&xmmword_180442450);
              v477 = 1065353216;
              v57 = sub_1800A4230(a1: v512);
              sub_18013A900(a1: v2, a2: v502, a3: v57, a4: Block);
            }
            __unwind
            {
              sub_18001A270(a1: v502);
            }
            sub_18001A270(a1: v502);
          }
          sub_18001A270(a1: v482);
          v5 = v454;
          v18 = v447;
        }
        __unwind
        {
          sub_18001A270(a1: v482);
        }
      }
      *(_QWORD *)v511 = v452;
      *(float *)&v511[2] = v453;
      if ( sub_1803F1F60(a1, a2: v511) > 0.2
        && *(float *)&v465 >= v461
        && *((float *)&v465 + 1) >= v462
        && (float)(v463 + v461) > *(float *)&v465
        && (float)(v464 + v462) > *((float *)&v465 + 1) )
      {
        Block[0] = (void *)a1;
        Block[1] = &v461;
        v477 = (__int64)&v465;
        v478 = v2;
        *(_QWORD *)&v479 = &v507;
        v58 = *(_DWORD *)(a1 + 868);
        if ( v58 != 0 )
        {
          if ( v58 == 1 )
          {
            v511[0] = v452;
            *(_QWORD *)&v511[1] = 0;
          }
          else
          {
            v511[0] = 0;
            v511[1] = HIDWORD(v452);
            v511[2] = 0;
          }
          sub_1803E25D0(a1: Block, a2: v511);
          *(_QWORD *)v511 = 0;
          *(float *)&v511[2] = v453;
          sub_1803E25D0(a1: Block, a2: v511);
        }
      }
      if ( v18 != 0
        && *(_BYTE *)(a1 + 1100) != 0
        && *(_DWORD *)sub_180350C90(a1: *(_QWORD *)(a1 + 528), a2: (__int64)v533, a3: 0) == 5 )
      {
        sub_18034C610(a1: *(_QWORD *)(a1 + 528), a2: v533);
        v457 = v534;
        v59 = 0;
        if ( v534 > 0 )
        {
          v60 = v530;
          v61 = (float *)&v531;
          do
          {
            sub_180351BD0(a1: *(_QWORD *)(a1 + 528), a2: v449, a3: (unsigned int)v59);
            v62 = *(_DWORD *)v449;
            v459 = *(_QWORD *)v449;
            v63 = *(_DWORD *)&v449[4];
            v64 = *(float *)&v449[8];
            v460 = *(float *)&v449[8];
            v65 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v511, a3: &v459);
            v66 = v65[1] + 39.0;
            v67 = *v65 + 12.0;
            *v61 = v67;
            v61[1] = v66;
            v455[0] = v62;
            v455[1] = v63;
            v456 = v64;
            if ( sub_1803D8C90(a1: a1 + 716, a2: v455) <= 0.2
              || v67 < v461
              || v66 < v462
              || (float)(v463 + v461) <= v67
              || (float)(v464 + v462) <= v66 )
            {
              *v60 = 0;
              goto LABEL_89;
            }
            *v60 = 1;
            v68 = *(_DWORD *)(a1 + 3320);
            if ( v59 == v68 || v457 <= 16 )
            {
              v69 = 1092616192;
              if ( v59 == v68 )
              {
                v70 = HIDWORD(v508[1]);
                goto LABEL_85;
              }
            }
            else
            {
              v69 = 1084227584;
            }
            v70 = *(unsigned int *)sub_18013E680(a1: (char *)v508 + 4, a2: &v450);
LABEL_85:
            sub_180134C60(a1: v2, a2: v70);
            sub_1800E2990(a1: (_DWORD)v2, a2: v71, a3: v72, a4: v73, a5: v69, a6: 1077936128);
LABEL_89:
            ++v59;
            v61 += 2;
            ++v60;
          }
          while ( v59 < v457 );
        }
      }
      if ( *(_DWORD *)(a1 + 868) == 0
        && *(_DWORD *)(a1 + 2208) != 0
        && *(double *)(a1 + 2200) > 0.0
        && *(_BYTE *)(*(_QWORD *)(a1 + 528) + 3269LL) != 0 )
      {
        v74 = (__int64 *)sub_1803F1520(a1: *(unsigned int *)(a1 + 2208));
        v77 = v74[1];
        for ( j = *v74; j != v77; j += 16 )
        {
          v79 = sub_1803F13A0(
                  a1: (unsigned int)v455,
                  a2: j,
                  a3: v75,
                  a4: v76,
                  a5: *(_DWORD *)(a1 + 880),
                  a6: *(_DWORD *)(a1 + 884));
          v81 = (__m128)*(unsigned __int64 *)(a1 + 2184);
          v459 = *(_QWORD *)v79;
          v80 = v459;
          v82 = HIDWORD(v459);
          v83 = _mm_shuffle_ps(v81, v81, 85).m128_f32[0];
          v470 = *(double *)v81.m128_u64;
          v84 = *(float *)(v79 + 8);
          v85 = (float)((float)((float)(*((float *)&v459 + 1) - v83) * (float)(*((float *)&v459 + 1) - v83))
                      + (float)((float)(*(float *)&v459 - v81.m128_f32[0]) * (float)(*(float *)&v459 - v81.m128_f32[0])))
              + (float)((float)(v84 - *(float *)(a1 + 2192)) * (float)(v84 - *(float *)(a1 + 2192)));
          if ( v85 < 0.0 )
            v86 = sqrtf(X: v85);
          else
            v86 = fsqrt(v85);
          if ( v86 < 0.001 )
          {
            v511[0] = v80;
            v511[1] = v82;
            *(float *)&v511[2] = v84;
            if ( sub_1803D8C90(a1: a1 + 716, a2: v511) > 0.2 )
            {
              *(_DWORD *)v449 = v80;
              *(_QWORD *)&v449[4] = __PAIR64__(LODWORD(v84), v82);
              ((void (__fastcall *)(_DWORD, _DWORD, _DWORD, _DWORD, _DWORD, __int64, char, _DWORD))sub_1803ED990)(
                a1: (_DWORD)v2,
                a2: a1 + 716,
                a3: 12.0,
                a4: (unsigned int)v449,
                a5: 1040858481,
                a6: (__int64)&v507,
                a7: 1,
                a8: 1065353216);
            }
          }
        }
      }
      v87 = *(double *)(a1 + 2200);
      v88 = ((double (*)(void))sub_18003E870)() - v87;
      if ( *(_DWORD *)(a1 + 2208) != 0 && v87 > 0.0 && *(_BYTE *)(*(_QWORD *)(a1 + 528) + 3269LL) != 0 && v88 < 150.0 )
      {
        v89 = (__m128)*(unsigned __int64 *)(a1 + 2184);
        *(_DWORD *)v449 = *(_QWORD *)(a1 + 2184);
        *(_QWORD *)v511 = v89.m128_u64[0];
        *(_DWORD *)&v449[4] = _mm_shuffle_ps(v89, v89, 85).m128_u32[0];
        *(_DWORD *)&v449[8] = *(_DWORD *)(a1 + 2192);
        sub_1803DEE70(a1: a1 + 716, a2: v511, a3: v449);
        v90 = v88 / 150.0;
        v91 = (unsigned int *)sub_18013E680(a1: &v508[1], a2: &v450);
        sub_180134C60(a1: v2, a2: *v91);
        sub_1800D95C0(a1: (_DWORD)v2, a2: v92, a3: v93, a4: v94, a5: (float)(v90 * 20.0) + 16.0, a6: 1069547520);
        sub_18018ABE0(a1);
      }
      if ( *(_DWORD *)(a1 + 868) == 0 )
      {
        sub_1800A4210(a1: Block);
        __wind
        {
          *(float *)v511 = -*(float *)(a1 + 872);
          v511[1] = 0;
          *(float *)&v511[2] = -*(float *)(a1 + 876);
          v95 = (unsigned int *)sub_1803DEE70(a1: a1 + 716, a2: v451, a3: v511);
          v96 = (__m128)*v95;
          v96.m128_f32[0] = v96.m128_f32[0] + 12.0;
          v97 = (__m128)v95[1];
          v97.m128_f32[0] = v97.m128_f32[0] + 39.0;
          sub_180139C30(a1: Block, a2: _mm_unpacklo_ps(v96, v97).m128_u64[0]);
          v511[0] = *(_DWORD *)(a1 + 872);
          *(float *)&v511[2] = -*(float *)(a1 + 876);
          v98 = (unsigned int *)sub_1803DEE70(a1: a1 + 716, a2: v451, a3: v511);
          v99 = (__m128)*v98;
          v99.m128_f32[0] = v99.m128_f32[0] + 12.0;
          v100 = (__m128)v98[1];
          v100.m128_f32[0] = v100.m128_f32[0] + 39.0;
          sub_18011FDE0(a1: Block, a2: _mm_unpacklo_ps(v99, v100).m128_u64[0]);
          v511[0] = *(_DWORD *)(a1 + 872);
          v511[2] = *(_DWORD *)(a1 + 876);
          v101 = (unsigned int *)sub_1803DEE70(a1: a1 + 716, a2: v451, a3: v511);
          v102 = (__m128)*v101;
          v102.m128_f32[0] = v102.m128_f32[0] + 12.0;
          v103 = (__m128)v101[1];
          v103.m128_f32[0] = v103.m128_f32[0] + 39.0;
          sub_18011FDE0(a1: Block, a2: _mm_unpacklo_ps(v102, v103).m128_u64[0]);
          *(float *)v511 = -*(float *)(a1 + 872);
          v511[2] = *(_DWORD *)(a1 + 876);
          v104 = (unsigned int *)sub_1803DEE70(a1: a1 + 716, a2: v451, a3: v511);
          v105 = (__m128)*v104;
          v105.m128_f32[0] = v105.m128_f32[0] + 12.0;
          v106 = (__m128)v104[1];
          v106.m128_f32[0] = v106.m128_f32[0] + 39.0;
          sub_18011FDE0(a1: Block, a2: _mm_unpacklo_ps(v105, v106).m128_u64[0]);
          sub_1800CC5D0(a1: Block);
          v107 = (unsigned int *)sub_18013E680(a1: &dword_1836D6734, a2: &v450);
          sub_180134C60(a1: v2, a2: *v107);
          sub_1800E1160(a1: v2, a2: Block);
          v108 = *(_DWORD *)(a1 + 2260);
          v109 = sub_1803F1190(a1);
          *(_QWORD *)v511 = v452;
          *(float *)&v511[2] = v453;
          ((void (__fastcall *)(_DWORD, _DWORD, _DWORD, _DWORD, _DWORD, __int64, _DWORD))sub_1803DF1E0)(
            a1: (_DWORD)v2,
            a2: a1 + 716,
            a3: 12.0,
            a4: (unsigned int)v511,
            a5: LODWORD(v109),
            a6: (__int64)&v507,
            a7: v108);
        }
        __unwind
        {
          sub_18001A270(a1: Block);
        }
        sub_18001A270(a1: Block);
      }
      if ( *(_BYTE *)(a1 + 1095) == 0 )
      {
        v110 = *(_QWORD *)(a1 + 528);
        sub_180032590(a1: v512, a2: 0);
        __wind
        {
          sub_18002FF20(a1: v451, a2: "reducedMotion");
          __wind
          {
            v111 = sub_180143E70(a1: v110 + 408, a2: v511, a3: v451, a4: v512);
            v5 = 7;
            v454 = 7;
            v441 = 7;
            if ( (unsigned __int8)sub_180034460(a1: v111) == 0 )
              ((void (*)(void))sub_18003E870)();
          }
          __unwind
          {
            sub_180032FC0(a1: v451);
          }
        }
        __unwind
        {
          sub_180033B40(a1: v512);
        }
      }
      if ( (v5 & 4) != 0 )
      {
        v5 &= ~4u;
        v454 = v5;
        v441 = v5;
        sub_180033B40(a1: v511);
      }
      if ( (v5 & 2) != 0 )
      {
        v5 &= ~2u;
        v454 = v5;
        v441 = v5;
        sub_180032FC0(a1: v451);
      }
      if ( (v5 & 1) != 0 )
      {
        v5 &= ~1u;
        v454 = v5;
        v441 = v5;
        sub_180033B40(a1: v512);
      }
      si128 = _mm_load_si128((const __m128i *)&xmmword_18049B590);
      *(__m128i *)Block = si128;
      v477 = 0x3F8000003F800000LL;
      *(_QWORD *)v511 = v452;
      *(float *)&v511[2] = v453;
      ((void (__fastcall *)(_DWORD, _DWORD, _DWORD, _DWORD, __int64, __int64, _DWORD, char))sub_1803DE700)(
        a1: (_DWORD)v2,
        a2: a1 + 716,
        a3: 12.0,
        a4: (unsigned int)v511,
        a5: (__int64)Block,
        a6: (__int64)&v507,
        a7: 0,
        a8: *(_BYTE *)(a1 + 1061));
      ((void (*)(void))sub_18003E870)();
      if ( *(_BYTE *)(a1 + 1095) != 0 || *(int *)(a1 + 1068) > 0 || *(_BYTE *)(a1 + 520) != 0 )
      {
        v115 = 0.30000001;
      }
      else
      {
        v114 = (*(double *)(a1 + 512) - v113) / 400.0;
        if ( v114 >= 0.0 )
          v115 = fminf(1.0, v114) * 0.30000001;
        else
          v115 = 0.0 * 0.30000001;
      }
      *(__m128i *)Block = si128;
      v477 = 0x3F8000003F800000LL;
      *(_QWORD *)v511 = v452;
      *(float *)&v511[2] = v453;
      ((void (__fastcall *)(_DWORD, _DWORD, _DWORD, _DWORD, __int64, __int64, _DWORD))sub_1803D7CC0)(
        a1: (_DWORD)v2,
        a2: a1 + 716,
        a3: 12.0,
        a4: (unsigned int)v511,
        a5: (__int64)Block,
        a6: (__int64)&v507,
        a7: LODWORD(v115));
      *(_QWORD *)v511 = v452;
      *(float *)&v511[2] = v453;
      qmemcpy(
        v509,
        (const void *)sub_1803E5810(
                        a1: (int)v512,
                        a2: (int)v511,
                        a3: v116,
                        a4: v117,
                        X: *(float *)(a1 + 880),
                        a6: *(float *)(a1 + 884)),
        20);
      if ( _mm_cvtsi128_si32(v509[0]) == 2 )
      {
        v118 = *(float *)(a1 + 872);
        v119 = *(float *)(a1 + 876);
        v120 = *(float *)(a1 + 880);
        v121 = -*(float *)(a1 + 884);
        Block[0] = (void *)a1;
        Block[1] = v2;
        v477 = (__int64)&v507;
        v489[0] = -1;
        v489[1] = 1;
        v122 = v489;
        do
        {
          v123 = (float)*v122;
          if ( (float)(v123 * *(float *)&v452) > v118 )
          {
            *(float *)v511 = (float)*v122;
            *(_QWORD *)&v511[1] = 0;
            *(float *)v449 = v123 * v118;
            *(_QWORD *)&v449[4] = 0;
            *(float *)v482 = v123 * v118;
            *(float *)&v482[1] = v121;
            *(float *)&v482[2] = -v119;
            *(float *)&v482[3] = v123 * v118;
            *(float *)&v483 = v120;
            *((float *)&v483 + 1) = -v119;
            *((float *)&v483 + 2) = v123 * v118;
            *((float *)&v483 + 3) = v120;
            *(float *)&v484 = v119;
            *((float *)&v484 + 1) = v123 * v118;
            *((_QWORD *)&v484 + 1) = __PAIR64__(LODWORD(v119), LODWORD(v121));
            sub_1803E20C0(a1: Block, a2: v482, a3: v449, a4: v511);
          }
          if ( (float)(v123 * v453) > v119 )
          {
            v459 = 0;
            v460 = v123;
            *(double *)v455 = 0.0;
            v456 = v123 * v119;
            *(float *)v482 = -v118;
            *(float *)&v482[1] = v121;
            *(float *)&v482[2] = v123 * v119;
            *(float *)&v482[3] = v118;
            *(float *)&v483 = v121;
            *((float *)&v483 + 1) = v123 * v119;
            *((_QWORD *)&v483 + 1) = __PAIR64__(LODWORD(v120), LODWORD(v118));
            *(float *)&v484 = v123 * v119;
            *((float *)&v484 + 1) = -v118;
            *((float *)&v484 + 2) = v120;
            *((float *)&v484 + 3) = v123 * v119;
            sub_1803E20C0(a1: Block, a2: v482, a3: v455, a4: &v459);
          }
          ++v122;
        }
        while ( v122 != (int *)v490 );
        if ( *((float *)&v452 + 1) > v120 )
        {
          v511[0] = 0;
          *(_QWORD *)&v511[1] = 1065353216;
          *(_DWORD *)v449 = 0;
          *(_QWORD *)&v449[4] = LODWORD(v120);
          *(float *)v482 = -v118;
          *(float *)&v482[1] = v120;
          *(float *)&v482[2] = -v119;
          *(float *)&v482[3] = v118;
          *(float *)&v483 = v120;
          *((float *)&v483 + 1) = -v119;
          *((_QWORD *)&v483 + 1) = __PAIR64__(LODWORD(v120), LODWORD(v118));
          *(float *)&v484 = v119;
          *((float *)&v484 + 1) = -v118;
          *((_QWORD *)&v484 + 1) = __PAIR64__(LODWORD(v119), LODWORD(v120));
          sub_1803E20C0(a1: Block, a2: v482, a3: v449, a4: v511);
        }
        if ( v121 > *((float *)&v452 + 1) )
        {
          v511[0] = 0;
          v511[1] = -1082130432;
          v511[2] = 0;
          *(_DWORD *)v449 = 0;
          *(_QWORD *)&v449[4] = LODWORD(v121);
          *(float *)v482 = -v118;
          *(float *)&v482[1] = v121;
          *(float *)&v482[2] = -v119;
          *(float *)&v482[3] = v118;
          *(float *)&v483 = v121;
          *((float *)&v483 + 1) = -v119;
          *((_QWORD *)&v483 + 1) = __PAIR64__(LODWORD(v121), LODWORD(v118));
          *(float *)&v484 = v119;
          *((float *)&v484 + 1) = -v118;
          *((_QWORD *)&v484 + 1) = __PAIR64__(LODWORD(v119), LODWORD(v121));
          sub_1803E20C0(a1: Block, a2: v482, a3: v449, a4: v511);
        }
      }
      if ( *(_DWORD *)(a1 + 720) != 0
        || (v124 = -*(float *)(a1 + 740),
            v125 = *((float *)&v452 + 1)
                 - _mm_shuffle_ps((__m128)*(unsigned __int64 *)(a1 + 780), (__m128)*(unsigned __int64 *)(a1 + 780), 85).m128_f32[0],
            v126 = (float)(v453 - *(float *)(a1 + 788)) * *(float *)(a1 + 728),
            *(_QWORD *)v511 = *(_QWORD *)(a1 + 780),
            (float)((float)((float)(v124 * v125)
                          - (float)((float)(v126
                                          + (float)((float)(*(float *)&v452 - *(float *)v511) * *(float *)(a1 + 732)))
                                  * *(float *)(a1 + 736)))
                  + *(float *)(a1 + 760)) > 0.2) )
      {
        v127 = *(float *)&v465;
        if ( *(float *)&v465 >= 24.0 && *((float *)&v465 + 1) >= 47.0 )
        {
          v128 = v466;
          if ( (float)(*(float *)&v469 + 24.0) > *(float *)&v465
            && (float)(v466 + 47.0) > *((float *)&v465 + 1)
            && hypotf(X: *(float *)&v465 - *(float *)&v473, Y: *((float *)&v465 + 1) - *((float *)&v473 + 1)) > 1.0 )
          {
            v150 = sub_18038F370(a1: &v492, a2: a1);
            *(_OWORD *)v482 = *(_OWORD *)v150;
            v483 = *(_OWORD *)(v150 + 16);
            v484 = *(_OWORD *)(v150 + 32);
            v485 = *(_OWORD *)(v150 + 48);
            v486 = *(_DWORD *)(v150 + 64);
            sub_180134C60(a1: v2, a2: DWORD2(v483));
            *(_QWORD *)v512 = v465;
            *(_QWORD *)&v512[2] = v473;
            sub_1800DC8A0(a1: v2, a2: v512);
            sub_1800E01B0(a1: (_DWORD)v2, a2: v151, a3: v152, a4: v153, a5: 1086324736);
            v127 = *(float *)&v465;
          }
LABEL_142:
          if ( v447 != 0 )
          {
            if ( *(int *)sub_180350C90(a1: *(_QWORD *)(a1 + 528), a2: (__int64)v533, a3: 1) > 0 )
            {
              v129 = (unsigned __int64 *)sub_18034C1B0(a1: *(_QWORD *)(a1 + 528), a2: &v459);
              v130 = (__m128)*v129;
              *(_DWORD *)v449 = *v129;
              *(_QWORD *)v511 = v130.m128_u64[0];
              *(_DWORD *)&v449[4] = _mm_shuffle_ps(v130, v130, 85).m128_u32[0];
              *(_DWORD *)&v449[8] = *((_DWORD *)v129 + 2);
              v131 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v511, a3: v449);
              v132 = v131[1] + 39.0;
              v133 = *v131 + 12.0;
              v134 = sub_18038F370(a1: &v492, a2: a1);
              *(_OWORD *)v482 = *(_OWORD *)v134;
              v483 = *(_OWORD *)(v134 + 16);
              v484 = *(_OWORD *)(v134 + 32);
              v485 = *(_OWORD *)(v134 + 48);
              v486 = *(_DWORD *)(v134 + 64);
              v135 = (unsigned int *)sub_18013E680(a1: (char *)&v483 + 4, a2: &v450);
              sub_180134C60(a1: v2, a2: *v135);
              sub_1800DC840(a1: (_DWORD)v2, a2: v136, a3: v137, a4: v138, a5: LODWORD(v132), a6: 1065353216);
              sub_1800DC840(a1: (_DWORD)v2, a2: v139, a3: v140, a4: v141, a5: v132 + 4.0, a6: 1065353216);
              v142 = sub_18036F610(a1: &v492);
              v143 = sub_1800A0930(a1: v455, a2: v142);
              __eh34_enter_wind_state(4, 10);
              sub_1801355B0(a1: v2, a2: v143);
              if ( __eh34_unwind(10) )
              {
unwind_state_10:
                sub_18001A9C0(a1: v455);
                __eh34_continue_unwinding(10, 4);
              }
              __eh34_exit_wind_state(10, 4);
              sub_18001A9C0(a1: v455);
              v144 = v133 + 7.0;
              v145 = v132 + 2.0;
              v146 = (const char *)&unk_18049AEBC;
              if ( *(_BYTE *)(*(_QWORD *)(a1 + 528) + 54362LL) != 0 )
                v146 = "Base";
              v147 = sub_18003C770(a1: v455, a2: v146, a3: 0xFFFFFFFFLL);
              __wind
              {
                v512[0] = v144;
                v512[1] = v145;
                v512[2] = 48.0;
                v512[3] = 18.0;
                sub_1803D7C30(a1: (_DWORD)v2, a2: v147, a3: (unsigned int)v512, a4: 1, a5: 1);
              }
              __unwind
              {
                sub_180032FC0(a1: v455);
              }
              sub_180032FC0(a1: v455);
            }
            v127 = *(float *)&v465;
          }
          if ( *(_DWORD *)(a1 + 868) != 0 )
            goto LABEL_166;
          if ( *(_DWORD *)(a1 + 720) != 0 )
          {
            v148 = 10.0;
            v149 = 10.0;
          }
          else
          {
            v154 = (float)(*((float *)&v452 + 1)
                         - _mm_shuffle_ps(
                             (__m128)*(unsigned __int64 *)(a1 + 780),
                             (__m128)*(unsigned __int64 *)(a1 + 780),
                             85).m128_f32[0])
                 * (float)-*(float *)(a1 + 740);
            v155 = (float)(v453 - *(float *)(a1 + 788)) * *(float *)(a1 + 728);
            *(_QWORD *)v511 = *(_QWORD *)(a1 + 780);
            v149 = (float)(v154
                         - (float)((float)(v155
                                         + (float)((float)(*(float *)&v452 - *(float *)v511) * *(float *)(a1 + 732)))
                                 * *(float *)(a1 + 736)))
                 + *(float *)(a1 + 760);
            v148 = (float)((float)((float)-*(float *)(a1 + 740)
                                 * (float)(0.0
                                         - _mm_shuffle_ps(
                                             (__m128)*(unsigned __int64 *)v511,
                                             (__m128)*(unsigned __int64 *)v511,
                                             85).m128_f32[0]))
                         - (float)((float)((float)((float)(0.0 - *(float *)(a1 + 788)) * *(float *)(a1 + 728))
                                         + (float)((float)(0.0 - *(float *)v511) * *(float *)(a1 + 732)))
                                 * *(float *)(a1 + 736)))
                 + *(float *)(a1 + 760);
          }
          if ( v149 <= (float)(v148 + 0.050000001)
            || (v156 = *(float *)(a1 + 908) - -4.0, v157 = *(float *)(a1 + 904) - -4.0, v127 < v157)
            || *((float *)&v465 + 1) < v156
            || (float)(fmaxf(*(float *)(a1 + 912) - 8.0, 0.0) + v157) <= v127
            || (float)(fmaxf(*(float *)(a1 + 916) - 8.0, 0.0) + v156) <= *((float *)&v465 + 1) )
          {
LABEL_166:
            v158 = 0;
          }
          else
          {
            v158 = 1;
          }
          v467[0] = sub_1803F1190(a1);
          v492 = a1;
          v493 = v2;
          *(_QWORD *)&v494 = &v507;
          *((_QWORD *)&v494 + 1) = &v473;
          v495 = &v452;
          v496 = &v461;
          v497 = &v465;
          v498 = v467;
          v499 = v509;
          *(_QWORD *)v512 = a1;
          *(_QWORD *)&v512[2] = v2;
          if ( *(_DWORD *)(a1 + 868) == 0 )
          {
            if ( *(_DWORD *)(a1 + 720) != 0 )
            {
              v159 = 10.0;
              v160 = 10.0;
            }
            else
            {
              v161 = -*(float *)(a1 + 740);
              v162 = _mm_shuffle_ps(
                       (__m128)*(unsigned __int64 *)(a1 + 780),
                       (__m128)*(unsigned __int64 *)(a1 + 780),
                       85).m128_f32[0];
              v163 = (float)(0.0 - *(float *)(a1 + 788)) * *(float *)(a1 + 728);
              *(_QWORD *)v511 = *(_QWORD *)(a1 + 780);
              v160 = (float)((float)(v161 * (float)(0.0 - v162))
                           - (float)((float)(v163 + (float)((float)(0.0 - *(float *)v511) * *(float *)(a1 + 732)))
                                   * *(float *)(a1 + 736)))
                   + *(float *)(a1 + 760);
              v159 = (float)((float)((float)-*(float *)(a1 + 740)
                                   * (float)(*((float *)&v452 + 1)
                                           - _mm_shuffle_ps(
                                               (__m128)*(unsigned __int64 *)v511,
                                               (__m128)*(unsigned __int64 *)v511,
                                               85).m128_f32[0]))
                           - (float)((float)((float)((float)(v453 - *(float *)(a1 + 788)) * *(float *)(a1 + 728))
                                           + (float)((float)(*(float *)&v452 - *(float *)v511) * *(float *)(a1 + 732)))
                                   * *(float *)(a1 + 736)))
                   + *(float *)(a1 + 760);
            }
            if ( v159 > v160 )
            {
              sub_1803E2850(a1: &v492);
              sub_1803E30B0(a1: v512);
LABEL_176:
              if ( v158 != 0 )
              {
                v165 = (unsigned int *)sub_18013E680(a1: &v508[1], a2: &v450);
                sub_180134C60(a1: v2, a2: *v165);
                sub_1800A4210(a1: v502);
                __wind
                {
                  sub_1800A4210(a1: v482);
                  __wind
                  {
                    sub_1800BD8D0(
                      a1: (unsigned int)v502,
                      a2: v166,
                      a3: v167,
                      a4: v168,
                      a5: (float)(v467[0] * 2.0) + 4.0);
                    *(_QWORD *)v451 = 0x4040000040000000LL;
                    v169 = sub_1800A4230(a1: v512);
                    *(__m128i *)Block = _mm_load_si128((const __m128i *)&xmmword_180442450);
                    v477 = 1065353216;
                    sub_1800D0950(
                      a1: v169,
                      a2: (int)v482,
                      a3: (int)v502,
                      a4: (int)v451,
                      a5: 2,
                      a6: (__int64)Block,
                      a7: 1065353216,
                      X: 0.0);
                    sub_1800E1160(a1: v2, a2: v482);
                  }
                  __unwind
                  {
                    sub_18001A270(a1: v482);
                  }
                  sub_18001A270(a1: v482);
                  sub_18001A270(a1: v502);
                }
                __unwind
                {
                  sub_18001A270(a1: v502);
                }
              }
              v170 = *(float *)&v469;
              v171 = fminf(*(float *)&v469, 220.0);
              v174 = false;
              if ( *(int *)(a1 + 64) > 310 && v128 >= 52.0 )
              {
                if ( *(_BYTE *)(a1 + 1095) != 0
                  || *(_BYTE *)(a1 + 2213) != 0
                  || (v172 = *(double *)(a1 + 2232),
                      v173 = v172 <= ((double (*)(void))sub_18003E870)(),
                      v170 = *(float *)&v469,
                      !v173) )
                {
                  v174 = true;
                }
              }
              *(_OWORD *)v475 = 0;
              v175 = (float)(v467[0] * 2.0) + 12.0;
              v176 = *((float *)&v473 + 1);
              v177 = (float)(*((float *)&v473 + 1) - v467[0]) - 6.0;
              v178 = *(float *)&v473;
              v179 = (float)(*(float *)&v473 - v467[0]) - 6.0;
              v513 = v179;
              v514 = v177;
              v515 = v175;
              v516 = v175;
              if ( !v174 )
                goto LABEL_245;
              v535 = v467[0] + 10.0;
              v180 = -26.0 - (float)(v467[0] + 10.0);
              v536 = v180;
              v537 = (float)-v171 - (float)(v467[0] + 10.0);
              v538 = v180;
              v539 = v467[0] + 10.0;
              v540 = v467[0] + 10.0;
              v541 = v537;
              v542 = v467[0] + 10.0;
              v543 = (float)-v171 * 0.5;
              v544 = v180;
              v545 = v543;
              v546 = v467[0] + 10.0;
              v181 = (float)(v170 + 24.0) - v171;
              v182 = &v536;
              while ( 1 )
              {
                v183 = v178 + *(v182 - 1);
                if ( v183 >= 24.0 )
                  v184 = fminf(v181, v183);
                else
                  v184 = 24.0;
                if ( (float)(v176 + v180) >= 47.0 )
                  v185 = fminf((float)(v128 + 47.0) - 26.0, v176 + v180);
                else
                  v185 = 47.0;
                if ( (float)(v184 + v171) <= v179
                  || (float)(v185 + 26.0) <= v177
                  || (float)(v179 + v175) <= v184
                  || (float)(v177 + v175) <= v185
                  || v171 <= 0.0
                  || v175 <= 0.0 )
                {
                  v186 = fmaxf(*(float *)(a1 + 912) + 8.0, 0.0);
                  v187 = fmaxf(*(float *)(a1 + 916) + 8.0, 0.0);
                  v188 = *(float *)(a1 + 908) - 4.0;
                  v189 = *(float *)(a1 + 904) - 4.0;
                  if ( (float)(v184 + v171) <= v189
                    || (float)(v185 + 26.0) <= v188
                    || (float)(v186 + v189) <= v184
                    || (float)(v187 + v188) <= v185
                    || v171 <= 0.0
                    || v186 <= 0.0
                    || v187 <= 0.0 )
                  {
                    v190 = 0;
                    v191 = *(__m128 **)(a1 + 984);
                    for ( k = *(__m128 **)(a1 + 976); k != v191; ++k )
                    {
                      v193 = *k;
                      LOBYTE(v164) = (float)(v184 + v171) > COERCE_FLOAT(*k)
                                  && (v194 = _mm_shuffle_ps(v193, v193, 85).m128_f32[0], (float)(v185 + 26.0) > v194)
                                  && (v195 = _mm_shuffle_ps(v193, v193, 170).m128_f32[0],
                                      (float)(v193.m128_f32[0] + v195) > v184)
                                  && (v196 = _mm_shuffle_ps(v193, v193, 255).m128_f32[0], (float)(v194 + v196) > v185)
                                  && v171 > 0.0
                                  && v195 > 0.0
                                  && v196 > 0.0;
                      v190 |= (unsigned __int8)v164;
                    }
                    if ( v457 > 0 )
                    {
                      v191 = (__m128 *)v530;
                      v197 = v532;
                      for ( m = (unsigned int)v457; m != 0; --m )
                      {
                        if ( v191->m128_i8[0] != 0 )
                        {
                          v199 = *(v197 - 1) - 7.0;
                          v200 = *v197 - 7.0;
                          LOBYTE(v164) = (float)(v184 + v171) > v199
                                      && (float)(v185 + 26.0) > v200
                                      && (float)(v199 + 14.0) > v184
                                      && (float)(v200 + 14.0) > v185
                                      && v171 > 0.0;
                          v190 |= (unsigned __int8)v164;
                        }
                        v191 = (__m128 *)((char *)v191 + 1);
                        v197 += 2;
                      }
                    }
                    if ( v190 == 0 )
                      break;
                  }
                }
                v182 += 2;
                v164 = v547;
                if ( v182 - 1 == (float *)v547 )
                  goto LABEL_245;
                v180 = *v182;
                v176 = *((float *)&v473 + 1);
                v178 = *(float *)&v473;
              }
              *(_QWORD *)v475 = __PAIR64__(LODWORD(v185), LODWORD(v184));
              *(_QWORD *)&v475[2] = LODWORD(v171) | 0x41D0000000000000LL;
              if ( v171 > 0.0 )
              {
                if ( *(_BYTE *)(a1 + 1095) == 0 && *(_BYTE *)(a1 + 2213) == 0 )
                  sub_18003E870(a1: v164, a2: v191);
                v201 = *(unsigned int *)sub_18013E680(a1: (char *)&v507 + 4, a2: &v450);
                sub_180134C60(a1: v2, a2: v201);
                *(_OWORD *)v512 = *(_OWORD *)v475;
                sub_1800E29D0(a1: v2, a2: v512);
                v202 = (unsigned int *)sub_18013F450(a1: v508, a2: &v450);
                sub_180134C60(a1: v2, a2: *v202);
                v203 = sub_18036F610(a1: &v492);
                v204 = sub_1800A0930(a1: v455, a2: v203);
                __eh34_enter_wind_state(4, 10);
                sub_1801355B0(a1: v2, a2: v204);
                if ( __eh34_unwind(10) )
                  goto unwind_state_10;
                __eh34_exit_wind_state(10, 4);
                sub_18001A9C0(a1: v455);
                v206 = fmaxf(v475[2] - 20.0, 0.0);
                v207 = fmaxf(v475[3] - 4.0, 0.0);
                v208 = v475[1] - -2.0;
                v209 = v475[0] - -10.0;
                v210 = (float)((float)(*((float *)&v452 + 1) * *((float *)&v452 + 1))
                             + (float)(*(float *)&v452 * *(float *)&v452))
                     + (float)(v453 * v453);
                if ( v210 < 0.0 )
                  sqrtf(X: v210);
                v211 = sub_180030840(a1: v449, a2: v205, a3: 1, a4: 0);
                __wind
                {
                  *(_QWORD *)v511 = v452;
                  *(float *)&v511[2] = v453;
                  v219 = v448;
                  v212 = sub_1803DF6A0(a1: v455, a2: v511, a3: v448, a4: 0);
                  v213 = sub_180034690(a1: &v470, a2: v212, a3: &unk_180494434);
                  v214 = sub_1800345B0(a1: v451, a2: v213, a3: v211);
                  v215 = sub_180034690(a1: &v459, a2: v214, a3: " m");
                  __wind
                  {
                    v216 = dword_1836D6648;
                    v217 = sub_1800EB1D0(a1: v2, a2: &v450);
                    v512[0] = v209;
                    v512[1] = v208;
                    v512[2] = v206;
                    v512[3] = v207;
                    sub_18036CD10(
                      a1: (_DWORD)v2,
                      a2: v215,
                      a3: v217,
                      a4: v216,
                      a5: (__int64)v512,
                      a6: 33,
                      a7: 0,
                      a8: 1,
                      a9: 1);
                  }
                  __unwind
                  {
                    sub_180032FC0(a1: &v459);
                  }
                  sub_180032FC0(a1: &v459);
                  sub_180032FC0(a1: v449);
                }
                __unwind
                {
                  sub_180032FC0(a1: v449);
                }
                v218 = *(_OWORD **)(a1 + 984);
                if ( v218 == *(_OWORD **)(a1 + 992) )
                {
                  sub_1803E02E0(a1: a1 + 976, a2: v218, a3: v475);
                }
                else
                {
                  *v218 = *(_OWORD *)v475;
                  *(_QWORD *)(a1 + 984) += 16LL;
                }
              }
              else
              {
LABEL_245:
                *(_OWORD *)v475 = 0;
                v219 = v448;
              }
              *(_OWORD *)(a1 + 932) = *(_OWORD *)v475;
              v220 = sub_18038F370(a1: &v492, a2: a1);
              *(_OWORD *)v482 = *(_OWORD *)v220;
              v221 = *(_OWORD *)(v220 + 16);
              v484 = *(_OWORD *)(v220 + 32);
              v485 = *(_OWORD *)(v220 + 48);
              v486 = *(_DWORD *)(v220 + 64);
              sub_180134C60(a1: v2, a2: DWORD1(v221));
              v222 = sub_18036F610(a1: &v492);
              v223 = sub_1800A0930(a1: v449, a2: v222);
              __eh34_enter_wind_state(4, 16);
              sub_1801355B0(a1: v2, a2: v223);
              if ( __eh34_unwind(16) )
              {
unwind_state_16:
                sub_18001A9C0(a1: v449);
                __eh34_continue_unwinding(16, 4);
              }
              __eh34_exit_wind_state(16, 4);
              sub_18001A9C0(a1: v449);
              v224 = *(_DWORD *)(a1 + 868);
              if ( v224 != 0 )
              {
                *(_QWORD *)v482 = &v461;
                *(_QWORD *)&v482[2] = v475;
                *(_QWORD *)&v483 = a1;
                *((_QWORD *)&v483 + 1) = &v513;
                *(_QWORD *)&v484 = &v457;
                *((_QWORD *)&v484 + 1) = v530;
                *(_QWORD *)&v485 = &v531;
                *((_QWORD *)&v485 + 1) = v2;
                v276 = (float)((float)(v463 * 0.5) + v461) - 36.0;
                v277 = v462 + 2.0;
                if ( v224 == 1 )
                {
                  v278 = &unk_18049AF18;
                  if ( v219 != 0 )
                    v278 = &unk_18049AF08;
                  sub_18003C770(a1: &v450, a2: v278, a3: 0xFFFFFFFFLL);
                  v280 = 0x400000;
                  v281 = &v450;
                  __eh34_enter_wind_state(4, 19);
                  v282 = v5 | 8;
                }
                else
                {
                  v283 = (const char *)&unk_18049AF30;
                  if ( v219 != 0 )
                    v283 = "UP +Y";
                  sub_18003C770(a1: v451, a2: v283, a3: 0xFFFFFFFFLL);
                  v280 = 0x20000000;
                  v281 = (double *)v451;
                  v282 = v5 | 0x10;
                  __eh34_enter_wind_state(4, 19);
                }
                __wind
                {
                  v442 = v282;
                  v512[0] = v276;
                  v512[1] = v277;
                  v512[2] = 72.0;
                  v512[3] = 20.0;
                  LOBYTE(v279) = 1;
                  sub_1803E1A00(a1: v482, a2: v281, a3: v512, a4: v279);
                  if ( (v282 & 0x10) != 0 )
                  {
                    v282 &= ~0x10u;
                    v442 = v282;
                    sub_180032FC0(a1: v451);
                  }
                  if ( (v282 & 8) != 0 )
                  {
                    v282 &= ~8u;
                    v442 = v282;
                    sub_180032FC0(a1: &v450);
                  }
                }
                __unwind
                {
                  if ( (v442 & 0x10) != 0 )
                    sub_180032FC0(a1: v451);
                }
                if ( __eh34_unwind(19) )
                {
                  if ( (v442 & 8) != 0 )
                    sub_180032FC0(a1: &v450);
                  __eh34_continue_unwinding(19, 4);
                }
                __eh34_exit_wind_state(19, 4);
                v284 = (float)((float)(v463 * 0.5) + v461) - 36.0;
                v285 = (float)(v464 + v462) - 22.0;
                if ( *(_DWORD *)(a1 + 868) == 1 )
                {
                  v286 = (const char *)&unk_18049AF48;
                  if ( v219 != 0 )
                    v286 = "REAR +Z";
                  sub_18003C770(a1: &v450, a2: v286, a3: 0xFFFFFFFFLL);
                  v288 = v280 | 0x2000000;
                  v289 = &v450;
                  v290 = v282 | 0x20;
                  __eh34_enter_wind_state(4, 21);
                }
                else
                {
                  v291 = &unk_18049AF68;
                  if ( v219 != 0 )
                    v291 = &unk_18049AF58;
                  sub_18003C770(a1: v451, a2: v291, a3: 0xFFFFFFFFLL);
                  v288 = v280 | 0x4000000;
                  v289 = (double *)v451;
                  __eh34_enter_wind_state(4, 21);
                  __wind
                  {
                    v290 = v282 | 0x40;
                  }
                  __unwind
                  {
                    if ( (v442 & 0x40) != 0 )
                      sub_180032FC0(a1: v451);
                  }
                }
                v443 = v290;
                v512[0] = v284;
                v512[1] = v285;
                v512[2] = 72.0;
                v512[3] = 20.0;
                LOBYTE(v287) = 1;
                sub_1803E1A00(a1: v482, a2: v289, a3: v512, a4: v287);
                if ( (v290 & 0x40) != 0 )
                {
                  v290 &= ~0x40u;
                  v443 = v290;
                  sub_180032FC0(a1: v451);
                }
                if ( (v290 & 0x20) != 0 )
                {
                  v290 &= ~0x20u;
                  v443 = v290;
                  sub_180032FC0(a1: &v450);
                }
                if ( __eh34_unwind(21) )
                {
                  if ( (v443 & 0x20) != 0 )
                    sub_180032FC0(a1: &v450);
                  __eh34_continue_unwinding(21, 4);
                }
                __eh34_exit_wind_state(21, 4);
                v292 = v474 + 22.0;
                v293 = v461 + 2.0;
                if ( *(_DWORD *)(a1 + 868) == 1 )
                {
                  v294 = &unk_18049AF88;
                  if ( v219 != 0 )
                    v294 = &unk_18049AF78;
                  sub_18003C770(a1: &v450, a2: v294, a3: 0xFFFFFFFFLL);
                  v295 = v288 | 0x1000000;
                  v296 = &v450;
                  v297 = v290 | 0x80;
                  __eh34_enter_wind_state(4, 23);
                }
                else
                {
                  v298 = &unk_18049AF98;
                  if ( v219 != 0 )
                    v298 = &unk_18049AF08;
                  sub_18003C770(a1: v451, a2: v298, a3: 0xFFFFFFFFLL);
                  v295 = v288 | 0x8000000;
                  v296 = (double *)v451;
                  __eh34_enter_wind_state(4, 23);
                  __wind
                  {
                    v297 = v290 | 0x100;
                  }
                  __unwind
                  {
                    if ( (v443 & 0x100) != 0 )
                      sub_180032FC0(a1: v451);
                  }
                }
                v444 = v297;
                v512[0] = v293;
                v512[1] = v292;
                v512[2] = 72.0;
                v512[3] = 20.0;
                sub_1803E1A00(a1: v482, a2: v296, a3: v512, a4: 0);
                if ( (v297 & 0x100) != 0 )
                {
                  v297 &= ~0x100u;
                  v444 = v297;
                  sub_180032FC0(a1: v451);
                }
                if ( (v297 & 0x80u) != 0 )
                {
                  v297 &= ~0x80u;
                  v444 = v297;
                  sub_180032FC0(a1: &v450);
                }
                if ( __eh34_unwind(23) )
                {
                  if ( (v444 & 0x80) != 0 )
                    sub_180032FC0(a1: &v450);
                  __eh34_continue_unwinding(23, 4);
                }
                __eh34_exit_wind_state(23, 4);
                v299 = (float)(v463 + v461) - 74.0;
                if ( *(_DWORD *)(a1 + 868) == 1 )
                {
                  v300 = (const char *)&unk_18049AFB4;
                  if ( v219 != 0 )
                    v300 = "RIGHT +X";
                  sub_18003C770(a1: &v450, a2: v300, a3: 0xFFFFFFFFLL);
                  v472 = v295 | 0x800000;
                  v301 = &v450;
                  v263 = v297 | 0x200;
                  __eh34_enter_wind_state(4, 25);
                }
                else
                {
                  v302 = (const char *)&unk_18049AFBC;
                  if ( v219 != 0 )
                    v302 = "REAR +Z";
                  sub_18003C770(a1: v451, a2: v302, a3: 0xFFFFFFFFLL);
                  v472 = v295 | 0x10000000;
                  v301 = (double *)v451;
                  __eh34_enter_wind_state(4, 25);
                  __wind
                  {
                    v263 = v297 | 0x400;
                  }
                  __unwind
                  {
                    if ( (v444 & 0x400) != 0 )
                      sub_180032FC0(a1: v451);
                  }
                }
                v441 = v263;
                v454 = v263;
                v512[0] = v299;
                v512[1] = v292;
                v512[2] = 72.0;
                v512[3] = 20.0;
                sub_1803E1A00(a1: v482, a2: v301, a3: v512, a4: 0);
                if ( (v263 & 0x400) != 0 )
                {
                  v263 &= ~0x400u;
                  v454 = v263;
                  v441 = v263;
                  sub_180032FC0(a1: v451);
                }
                if ( (v263 & 0x200) != 0 )
                {
                  v263 &= ~0x200u;
                  v454 = v263;
                  v441 = v263;
                  sub_180032FC0(a1: &v450);
                }
                if ( __eh34_unwind(25) )
                {
                  if ( (v441 & 0x200) != 0 )
                    sub_180032FC0(a1: &v450);
                  __eh34_continue_unwinding(25, 4);
                }
                __eh34_exit_wind_state(25, 4);
              }
              else
              {
                v492 = 0;
                v225 = *(float *)(a1 + 876);
                *(float *)&v493 = -v225;
                HIDWORD(v493) = *(_DWORD *)(a1 + 872);
                v494 = 0;
                *(float *)&v495 = v225;
                *((float *)&v495 + 1) = -*((float *)&v493 + 1);
                v496 = nullptr;
                LODWORD(v497) = 0;
                HIDWORD(v497) = *(_DWORD *)(a1 + 880);
                v498 = nullptr;
                *(float *)&v499 = -*(float *)(a1 + 884);
                HIDWORD(v499) = 0;
                *(_QWORD *)v482 = &unk_18049AEC4;
                *(_QWORD *)&v482[2] = &unk_18049AEC8;
                *(_QWORD *)&v483 = &unk_18049AECC;
                *((_QWORD *)&v483 + 1) = &unk_18049AED0;
                *(_QWORD *)&v484 = &unk_18049AED4;
                *((_QWORD *)&v484 + 1) = &unk_18049AED8;
                *(_QWORD *)v502 = "FRONT";
                *(_QWORD *)&v502[2] = "RIGHT";
                *(_QWORD *)&v503 = "REAR";
                *((_QWORD *)&v503 + 1) = "LEFT";
                *(_QWORD *)&v504 = "UP";
                *((_QWORD *)&v504 + 1) = "DOWN";
                *(_OWORD *)Block = 0;
                v477 = 0;
                v226 = 24.0;
                v227 = (float)(*(float *)&v469 + 24.0) - 50.0;
                v228 = (float)(v466 + 47.0) - 20.0;
                v466 = v228;
                v229 = (__m128 **)(a1 + 976);
                v230 = 0;
                v231 = (unsigned __int64 *)&v492;
                do
                {
                  v232 = (__m128)*v231;
                  LODWORD(v470) = *v231;
                  *(double *)v455 = *(double *)v232.m128_u64;
                  HIDWORD(v470) = _mm_shuffle_ps(v232, v232, 85).m128_u32[0];
                  v471 = *((_DWORD *)v231 + 2);
                  v233 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v511, a3: &v470);
                  v234 = (float)(*v233 + 12.0) - 25.0;
                  if ( v234 >= 24.0 )
                    v226 = fminf(v227, v234);
                  v235 = (float)(v233[1] + 39.0) - 10.0;
                  if ( v235 >= 47.0 )
                    v236 = fminf(v228, v235);
                  else
                    v236 = 47.0;
                  *(_QWORD *)v451 = __PAIR64__(LODWORD(v236), LODWORD(v226));
                  *(_QWORD *)&v451[2] = 0x41A0000042480000LL;
                  v241 = true;
                  if ( (float)(v226 + 50.0) <= v475[0]
                    || (float)(v236 + 20.0) <= v475[1]
                    || (float)(v475[0] + v475[2]) <= v226
                    || (float)(v475[1] + v475[3]) <= v236
                    || v475[2] <= 0.0
                    || v475[3] <= 0.0 )
                  {
                    v237 = fmaxf(*(float *)(a1 + 912) + 6.0, 0.0);
                    v238 = fmaxf(*(float *)(a1 + 916) + 6.0, 0.0);
                    v239 = *(float *)(a1 + 908) - 3.0;
                    v240 = *(float *)(a1 + 904) - 3.0;
                    if ( ((float)(v226 + 50.0) <= v240
                       || (float)(v236 + 20.0) <= v239
                       || (float)(v240 + v237) <= v226
                       || (float)(v239 + v238) <= v236
                       || v237 <= 0.0
                       || v238 <= 0.0)
                      && ((float)(v226 + 50.0) <= v513
                       || (float)(v236 + 20.0) <= v514
                       || (float)(v513 + v515) <= v226
                       || (float)(v514 + v516) <= v236
                       || v515 <= 0.0
                       || v516 <= 0.0) )
                    {
                      v241 = false;
                    }
                  }
                  v242 = *(__m128 **)(a1 + 984);
                  for ( n = *v229; n != v242; ++n )
                  {
                    v244 = *n;
                    v245 = _mm_shuffle_ps(*n, *n, 170).m128_f32[0];
                    v248 = false;
                    if ( (float)(COERCE_FLOAT(*n) + v245) > v226 )
                    {
                      v246 = _mm_shuffle_ps(v244, v244, 85).m128_f32[0];
                      v247 = _mm_shuffle_ps(v244, v244, 255).m128_f32[0];
                      if ( (float)(v246 + v247) > v236
                        && (float)(v226 + 50.0) > v244.m128_f32[0]
                        && (float)(v236 + 20.0) > v246
                        && v245 > 0.0
                        && v247 > 0.0 )
                      {
                        v248 = true;
                      }
                    }
                    v241 |= v248;
                  }
                  if ( v457 > 0 )
                  {
                    v249 = v530;
                    v250 = v532;
                    for ( ii = (unsigned int)v457; ii != 0; --ii )
                    {
                      if ( *v249 != 0 )
                      {
                        v252 = *(v250 - 1) - 8.0;
                        v253 = *v250 - 8.0;
                        v254 = (float)(v226 + 50.0) > v252
                            && (float)(v236 + 20.0) > v253
                            && (float)(v252 + 16.0) > v226
                            && (float)(v253 + 16.0) > v236;
                        v241 |= v254;
                      }
                      ++v249;
                      v250 += 2;
                    }
                  }
                  if ( v241 == 0 )
                  {
                    v255 = v482;
                    if ( v448 != 0 )
                      v255 = v502;
                    __wind
                    {
                      v256 = sub_18003C770(a1: &v459, a2: *(_QWORD *)&v255[v230], a3: 0xFFFFFFFFLL);
                      __wind
                      {
                        v257 = v256;
                        v258 = dword_1836D6648;
                        v259 = sub_1800EB1D0(a1: v458, a2: v449);
                        v260 = *(_OWORD *)v451;
                        *(_OWORD *)v512 = *(_OWORD *)v451;
                        sub_18036CD10(
                          a1: (_DWORD)v458,
                          a2: v257,
                          a3: v259,
                          a4: v258,
                          a5: (__int64)v512,
                          a6: 36,
                          a7: 0,
                          a8: 1,
                          a9: 1);
                      }
                      __unwind
                      {
                        sub_180032FC0(a1: &v459);
                      }
                      sub_180032FC0(a1: &v459);
                      if ( Block[1] == (void *)v477 )
                      {
                        sub_1803E02E0(a1: Block, a2: Block[1], a3: v451);
                        v260 = *(_OWORD *)v451;
                      }
                      else
                      {
                        *(_OWORD *)Block[1] = v260;
                        Block[1] = (char *)Block[1] + 16;
                      }
                      v261 = *(_OWORD **)(a1 + 984);
                      if ( v261 == *(_OWORD **)(a1 + 992) )
                      {
                        sub_1803E02E0(a1: a1 + 976, a2: v261, a3: v451);
                      }
                      else
                      {
                        *v261 = v260;
                        *(_QWORD *)(a1 + 984) += 16LL;
                      }
                    }
                    __unwind
                    {
                      sub_1800565C0(a1: Block);
                    }
                  }
                  v231 = (unsigned __int64 *)((char *)v231 + 12);
                  v230 += 2;
                  v226 = 24.0;
                  v228 = v466;
                }
                while ( v230 < 12 );
                v262 = Block[0];
                if ( Block[0] != nullptr )
                {
                  if ( ((v477 - (unsigned __int64)Block[0]) & 0xFFFFFFFFFFFFFFF0uLL) >= 0x1000 )
                  {
                    v262 = *((void **)Block[0] - 1);
                    if ( (unsigned __int64)((char *)Block[0] - (char *)v262 - 8) > 0x1F )
                      invoke_watson(
                        Expression: nullptr,
                        FunctionName: nullptr,
                        FileName: nullptr,
                        LineNo: 0,
                        Reserved: 0);
                  }
                  j_j_free_0(Block: v262);
                }
                v263 = v454;
              }
              if ( v447 != 0
                && *(_BYTE *)(a1 + 1100) != 0
                && *(_DWORD *)sub_180350C90(a1: *(_QWORD *)(a1 + 528), a2: (__int64)v533, a3: 0) == 5 )
              {
                v264 = 0;
                v265 = v457;
                if ( v457 > 0 )
                {
                  v266 = (unsigned int)TlsIndex;
                  ThreadLocalStoragePointer = NtCurrentTeb()->ThreadLocalStoragePointer;
                  v268 = 0;
                  v269 = (__m128 **)(a1 + 976);
                  v270 = v516;
                  v271 = v515;
                  v272 = v514;
                  v273 = v458;
                  while ( 1 )
                  {
                    if ( *((_BYTE *)v530 + v268) == 0 )
                      goto LABEL_428;
                    v274 = *(_DWORD *)(a1 + 3320);
                    if ( v264 == v274 )
                      goto LABEL_321;
                    if ( *(int *)(a1 + 64) < 380 || v265 > 12 )
                      goto LABEL_428;
                    if ( v264 == v274 )
LABEL_321:
                      v275 = 26.0;
                    else
                      v275 = 22.0;
                    v517 = _mm_load_si128((const __m128i *)&xmmword_18049B5A0);
                    v518 = (float)-v275 - 12.0;
                    v519 = -1044381696;
                    v520 = v518;
                    v521 = 1092616192;
                    v522 = 1104150528;
                    v523 = -1044381696;
                    v524 = (float)-v275 - 26.0;
                    v525 = -1044381696;
                    v526 = (float)-v275 * 0.5;
                    v527 = -1036517376;
                    v528 = v526;
                    v529 = 1105199104;
                    v512[2] = v275;
                    v512[3] = 18.0;
                    v303 = v463 - 4.0;
                    *(float *)&v469 = v463 - 4.0;
                    v304 = v464 - 4.0;
                    v466 = v464 - 4.0;
                    v305 = v462 - -2.0;
                    v306 = v461 - -2.0;
                    v307 = (float *)&v517.m128i_i32[1];
                    for ( jj = -24.0; ; jj = *v307 )
                    {
                      v309 = v532[2 * v268 - 1] + *(v307 - 1);
                      v512[0] = v309;
                      v310 = jj + v532[2 * v268];
                      v512[1] = v310;
                      if ( v309 >= v306 && v310 >= v305 )
                        break;
LABEL_413:
                      v307 += 2;
                      if ( v307 - 1 == (float *)v530 )
                        goto LABEL_428;
                    }
                    if ( (float)(fmaxf(v303, 0.0) + v306) < (float)(v309 + v275)
                      || (float)(fmaxf(v304, 0.0) + v305) < (float)(v310 + 18.0)
                      || (float)(v309 + v275) > v513
                      && (float)(v310 + 18.0) > v272
                      && (float)(v513 + v271) > v309
                      && (float)(v272 + v270) > v310
                      && v275 > 0.0
                      && v271 > 0.0
                      && v270 > 0.0 )
                    {
                      goto LABEL_412;
                    }
                    v311 = fmaxf(*(float *)(a1 + 912) + 6.0, 0.0);
                    v312 = fmaxf(*(float *)(a1 + 916) + 6.0, 0.0);
                    v313 = *(float *)(a1 + 908) - 3.0;
                    v314 = *(float *)(a1 + 904) - 3.0;
                    if ( (float)(v309 + v275) > v314
                      && (float)(v310 + 18.0) > v313
                      && (float)(v311 + v314) > v309
                      && (float)(v312 + v313) > v310
                      && v275 > 0.0
                      && v311 > 0.0
                      && v312 > 0.0 )
                    {
                      break;
                    }
                    v315 = 0;
                    v316 = *(__m128 **)(a1 + 984);
                    for ( kk = *v269; kk != v316; ++kk )
                    {
                      v318 = fmaxf(_mm_shuffle_ps(*kk, *kk, 170).m128_f32[0] + 4.0, 0.0);
                      v319 = fmaxf(_mm_shuffle_ps(*kk, *kk, 255).m128_f32[0] + 4.0, 0.0);
                      v320 = _mm_shuffle_ps(*kk, *kk, 85).m128_f32[0] - 2.0;
                      v321 = COERCE_FLOAT(*kk) - 2.0;
                      v322 = (float)(v309 + v275) > v321
                          && (float)(v310 + 18.0) > v320
                          && (float)(v321 + v318) > v309
                          && (float)(v320 + v319) > v310
                          && v275 > 0.0
                          && v318 > 0.0
                          && v319 > 0.0;
                      v315 |= v322;
                    }
                    v323 = 0;
                    if ( v265 > 0 )
                    {
                      for ( mm = (unsigned int)v265; mm != 0; --mm )
                      {
                        if ( v323 != v268 && *((_BYTE *)v530 + v323) != 0 )
                        {
                          v325 = v532[2 * v323 - 1] - 7.0;
                          v326 = v532[2 * v323] - 7.0;
                          v327 = (float)(v309 + v275) > v325
                              && (float)(v310 + 18.0) > v326
                              && (float)(v325 + 14.0) > v309
                              && (float)(v326 + 14.0) > v310
                              && v275 > 0.0;
                          v315 |= v327;
                        }
                        ++v323;
                      }
                    }
                    if ( v315 != 0 )
                      break;
                    v328 = *(_OWORD *)v512;
                    if ( v264 == *(_DWORD *)(a1 + 3320) )
                    {
                      v329 = *(unsigned int *)sub_18013E680(a1: (char *)&v507 + 4, a2: &v450);
                      sub_180134C60(a1: v273, a2: v329);
                      v469 = v328;
                      sub_1800E29D0(a1: v273, a2: &v469);
                      v330 = (unsigned int *)sub_18013E680(a1: &v508[1], a2: &v474);
                      sub_180134C60(a1: v273, a2: *v330);
                      v469 = v328;
                      sub_1800DCD90(a1: v273, a2: &v469);
                    }
                    v331 = HIDWORD(v508[0]);
                    if ( v264 == *(_DWORD *)(a1 + 3320) )
                      v331 = LODWORD(v508[0]);
                    sub_180134C60(a1: v273, a2: v331);
                    if ( v264 == *(_DWORD *)(a1 + 3320) )
                      v332 = 14.0;
                    else
                      v332 = 12.0;
                    if ( dword_1836D4040 > *(_DWORD *)(ThreadLocalStoragePointer[v266] + 4628LL) )
                    {
                      __wind
                      {
                        sub_18040B2D4(a1: &dword_1836D4040);
                        if ( dword_1836D4040 == -1 )
                        {
                          v438 = sub_18036F610(a1: &v492);
                          __wind
                          {
                            v439 = v438;
                            sub_1800308A0(a1: v455, a2: "tnum");
                            __wind
                            {
                              LODWORD(v470) = *(_DWORD *)sub_1800E7B20(a1: v451, a2: v455);
                              HIDWORD(v470) = 1;
                              sub_18013EB30(a1: v439, a2: &qword_1836D3FC0, a3: *(_QWORD *)&v470);
                              v472 |= 4u;
                            }
                            __unwind
                            {
                              sub_180032FC0(a1: v455);
                            }
                            sub_180032FC0(a1: v455);
                            sub_18001AF70(a1: v500);
                            sub_18001AF70(a1: &v497);
                            sub_180032CE0(a1: (char *)&v494 + 8);
                            v440 = (void (__fastcall ***)(_QWORD, __int64))v494;
                            if ( (_QWORD)v494 != 0
                              && _InterlockedExchangeAdd((volatile signed __int32 *)(v494 + 8), 0xFFFFFFFF) == 1 )
                            {
                              (**v440)(a1: v440, a2: 1);
                            }
                          }
                          __unwind
                          {
                            sub_1800AD520(a1: &v492);
                          }
                          sub_180032FC0(a1: &v493);
                          sub_180032FC0(a1: &v492);
                          atexit(a1: sub_180422D50);
                          sub_18040B268(a1: &dword_1836D4040);
                        }
                      }
                      __unwind
                      {
                        sub_18040B22C(a1: &dword_1836D4040);
                      }
                    }
                    sub_1800A0B50(a1: v482, a2: &qword_1836D3FC0);
                    v487 = roundf(X: v332);
                    v488 = -1082130432;
                    v472 |= 0xAu;
                    v333 = sub_1800A0930(a1: v449, a2: v482);
                    __eh34_enter_wind_state(4, 16);
                    sub_1801355B0(a1: v273, a2: v333);
                    if ( __eh34_unwind(16) )
                      goto unwind_state_16;
                    __eh34_exit_wind_state(16, 4);
                    sub_18001A9C0(a1: v449);
                    v334 = sub_1800307D0(a1: v511, a2: (unsigned int)(v264 + 1));
                    __wind
                    {
                      v335 = dword_1836D6648;
                      v336 = sub_1800EB1D0(a1: v273, a2: &v459);
                      v469 = v328;
                      sub_18036CD10(
                        a1: (_DWORD)v273,
                        a2: v334,
                        a3: v336,
                        a4: v335,
                        a5: (__int64)&v469,
                        a6: 36,
                        a7: 0,
                        a8: 1,
                        a9: 1);
                    }
                    __unwind
                    {
                      sub_180032FC0(a1: v511);
                    }
                    sub_180032FC0(a1: v511);
                    v337 = *(_OWORD **)(a1 + 984);
                    if ( v337 == *(_OWORD **)(a1 + 992) )
                    {
                      sub_1803E02E0(a1: a1 + 976, a2: v337, a3: v512);
                    }
                    else
                    {
                      *v337 = v328;
                      *(_QWORD *)(a1 + 984) += 16LL;
                    }
                    ThreadLocalStoragePointer = NtCurrentTeb()->ThreadLocalStoragePointer;
                    v266 = (unsigned int)TlsIndex;
                    v272 = v514;
                    v271 = v515;
                    v270 = v516;
                    v265 = v457;
LABEL_428:
                    ++v264;
                    ++v268;
                    if ( v264 >= v265 )
                    {
                      v263 = v454;
                      goto LABEL_721;
                    }
                  }
                  v304 = v466;
LABEL_412:
                  v303 = *(float *)&v469;
                  goto LABEL_413;
                }
              }
              goto LABEL_721;
            }
            if ( (unsigned __int8)sub_180041C90(a1: a1 + 896) != 0 )
            {
              sub_180136270(a1: v2);
              *(_OWORD *)v512 = *(_OWORD *)(a1 + 904);
              sub_1800DC560(a1: (_DWORD)v2, a2: a1 + 896, a3: (unsigned int)v512, a4: 64, a5: 0);
            }
          }
          sub_1803E2850(a1: &v492);
          goto LABEL_176;
        }
      }
      else
      {
        v127 = *(float *)&v465;
      }
      v128 = v466;
      goto LABEL_142;
    }
    __unwind
    {
      sub_1800AE330(a1: v468);
    }
LABEL_721:
    sub_1800AE330(a1: v468);
    if ( v447 == 0 )
      goto LABEL_450;
    v338 = (unsigned __int64 *)sub_1803EC3B0(a1, a2: v449);
    v339 = (__m128)*v338;
    v511[0] = *v338;
    *(_QWORD *)v468 = v339.m128_u64[0];
    v511[1] = _mm_shuffle_ps(v339, v339, 85).m128_u32[0];
    v511[2] = *((_DWORD *)v338 + 2);
    v340 = (float *)sub_1803DEE70(a1: a1 + 716, a2: v468, a3: v511);
    v341 = v340[1] + 39.0;
    v342 = *v340 + 12.0;
    v343 = 1;
    if ( *(_DWORD *)(a1 + 64) - 24 > 1 )
      v343 = *(_DWORD *)(a1 + 64) - 24;
    v344 = 24;
    if ( *(_DWORD *)(a1 + 68) - 76 > 24 )
      v344 = *(_DWORD *)(a1 + 68) - 76;
    if ( v342 < 12.0 )
      goto LABEL_450;
    if ( v341 < 39.0 )
      goto LABEL_450;
    if ( (float)((float)v343 + 12.0) <= v342 )
      goto LABEL_450;
    if ( (float)((float)v344 + 39.0) <= v341 )
      goto LABEL_450;
    v345 = (float *)sub_1803EC3B0(a1, a2: v468);
    v346 = *(_QWORD *)v345;
    v347 = _mm_shuffle_ps((__m128)*(unsigned __int64 *)v345, (__m128)*(unsigned __int64 *)v345, 85).m128_f32[0];
    *(_QWORD *)v511 = *(_QWORD *)v345;
    if ( *(_DWORD *)(a1 + 720) != 0
      || (v348 = _mm_shuffle_ps((__m128)*(unsigned __int64 *)(a1 + 780), (__m128)*(unsigned __int64 *)(a1 + 780), 85).m128_f32[0],
          v349 = -*(float *)(a1 + 740),
          v350 = (float)(v345[2] - *(float *)(a1 + 788)) * *(float *)(a1 + 728),
          *(_QWORD *)v468 = *(_QWORD *)(a1 + 780),
          (float)((float)((float)((float)(v347 - v348) * v349)
                        - (float)((float)(v350 + (float)((float)(*(float *)&v346 - v468[0]) * *(float *)(a1 + 732)))
                                * *(float *)(a1 + 736)))
                + *(float *)(a1 + 760)) > 0.2) )
    {
      sub_1800A4210(a1: v509);
      __wind
      {
        sub_180139B70(a1: v509);
        sub_18011FD20(a1: v509);
        sub_18011FD20(a1: v509);
        sub_18011FD20(a1: v509);
        sub_1800CC5D0(a1: v509);
        if ( *(_BYTE *)(a1 + 521) != 0 )
          v354 = 1065353216;
        else
          v354 = 1057803469;
        sub_1800E75A0(a1: (unsigned int)v467, a2: v351, a3: v352, a4: v353, a5: v354);
        if ( *(_BYTE *)(a1 + 521) != 0 )
        {
          v355 = (unsigned int *)sub_18013E680(a1: v467, a2: v451);
          v356 = v458;
          sub_180134C60(a1: v458, a2: *v355);
          *(__m128i *)Block = _mm_load_si128((const __m128i *)&xmmword_180442450);
          v477 = 1065353216;
          v357 = sub_1800A4230(a1: v512);
          sub_18013A900(a1: v356, a2: v509, a3: v357, a4: Block);
        }
        else
        {
          v356 = v458;
        }
        v455[0] = 1077936128;
        v455[1] = 1077936128;
        sub_1800A4210(a1: v482);
        __wind
        {
          v358 = sub_1800A4230(a1: v512);
          *(__m128i *)Block = _mm_load_si128((const __m128i *)&xmmword_180442450);
          v477 = 1065353216;
          sub_1800D0950(
            a1: v358,
            a2: (int)v482,
            a3: (int)v509,
            a4: (int)v455,
            a5: 2,
            a6: (__int64)Block,
            a7: 1065353216,
            X: 0.0);
          sub_180134C60(a1: v356, a2: LODWORD(v467[0]));
          sub_1800E1160(a1: v356, a2: v482);
          sub_1800DC840(a1: (_DWORD)v356, a2: v359, a3: v360, a4: v361, a5: LODWORD(v341), a6: 1065353216);
          sub_1800DC840(a1: (_DWORD)v356, a2: v362, a3: v363, a4: v364, a5: v341 + 3.0, a6: 1065353216);
        }
        __unwind
        {
          sub_18001A270(a1: v482);
        }
        sub_18001A270(a1: v482);
        sub_18001A270(a1: v509);
      }
      __unwind
      {
        sub_18001A270(a1: v509);
      }
    }
    else
    {
LABEL_450:
      v356 = v458;
    }
    v365 = sub_18036F610(a1: &v492);
    __wind
    {
      v366 = v365;
      v367 = sub_1800308A0(a1: v468, a2: "Medium");
      v368 = sub_18013F7A0(a1: v366, a2: v482, a3: v367);
      v369 = sub_1800A0930(a1: v449, a2: v368);
      __wind
      {
        v370 = sub_18013E950(a1: v369, a2: v511);
        __wind
        {
          sub_1801355B0(a1: v356, a2: v370);
        }
        __unwind
        {
          sub_18001A9C0(a1: v511);
        }
        sub_18001A9C0(a1: v511);
        sub_18001A9C0(a1: v449);
        sub_18001AF70(a1: v500);
        sub_18001AF70(a1: &v497);
        sub_180032CE0(a1: (char *)&v494 + 8);
        v371 = (void (__fastcall ***)(_QWORD, __int64))v494;
        if ( (_QWORD)v494 != 0 && _InterlockedExchangeAdd((volatile signed __int32 *)(v494 + 8), 0xFFFFFFFF) == 1 )
          (**v371)(a1: v371, a2: 1);
        sub_180032FC0(a1: &v493);
        sub_180032FC0(a1: &v492);
      }
      __unwind
      {
        sub_18001A9C0(a1: v449);
      }
    }
    __unwind
    {
      sub_1800AD520(a1: &v492);
    }
    sub_180134C60(a1: v356, a2: (unsigned int)dword_1836D2378);
    v372 = *(_DWORD *)(a1 + 868);
    v373 = &unk_18049AFF8;
    v374 = &unk_18049AFD8;
    if ( v372 == 1 )
    {
      v375 = (const char *)&unk_18049AFD8;
      if ( v448 != 0 )
        v375 = "TOP VIEW";
      sub_18003C770(a1: &v458, a2: v375, a3: 0xFFFFFFFFLL);
      v376 = v472 | 0x40;
      v377 = &v458;
      __eh34_enter_wind_state(2, 36);
      v378 = v263 | 0x800;
    }
    else
    {
      if ( v372 == 2 )
      {
        v379 = (const char *)&unk_18049AFF8;
        if ( v448 != 0 )
          v379 = "SIDE VIEW";
        sub_18003C770(a1: &v470, a2: v379, a3: 0xFFFFFFFFLL);
        v376 = v472 | 0x80;
        v380 = (int *)&v470;
        v381 = v263 | 0x1000;
      }
      else
      {
        v382 = (const char *)&unk_18049B018;
        if ( v448 != 0 )
          v382 = "SPATIAL FIELD";
        sub_18003C770(a1: v455, a2: v382, a3: 0xFFFFFFFFLL);
        v376 = v472 | 0x400;
        v380 = v455;
        v381 = v263 | 0x2000;
      }
      __eh34_enter_wind_state(2, 36);
      __wind
      {
        v377 = (_QWORD *)sub_18002FAC0(a1: v468, a2: v380);
        v378 = v381 | 0x4000;
      }
      __unwind
      {
        if ( (v441 & 0x1000) != 0 )
          sub_180032FC0(a1: &v470);
      }
    }
    if ( __eh34_unwind(36) )
    {
      if ( (v441 & 0x800) != 0 )
        sub_180032FC0(a1: &v458);
      __eh34_continue_unwinding(36, 2);
    }
    __eh34_exit_wind_state(36, 2);
    __wind
    {
      v445 = v378;
      sub_18002FAC0(a1: v490, a2: v377);
      if ( (v378 & 0x4000) != 0 )
      {
        v378 &= ~0x4000u;
        v445 = v378;
        sub_180032FC0(a1: v468);
      }
      if ( (v378 & 0x2000) != 0 )
      {
        v378 &= ~0x2000u;
        v445 = v378;
        sub_180032FC0(a1: v455);
      }
      if ( (v378 & 0x1000) != 0 )
      {
        v378 &= ~0x1000u;
        v445 = v378;
        sub_180032FC0(a1: &v470);
      }
      if ( (v378 & 0x800) != 0 )
      {
        v378 &= ~0x800u;
        v445 = v378;
        sub_180032FC0(a1: &v458);
      }
      if ( *(int *)(a1 + 64) < 320 )
      {
        v383 = *(_DWORD *)(a1 + 868);
        if ( v383 != 0 )
        {
          if ( v383 == 1 )
          {
            if ( v448 != 0 )
              v374 = &unk_18049B028;
            sub_18003C770(a1: &v450, a2: v374, a3: 0xFFFFFFFFLL);
            v376 |= 0x2000u;
            v384 = &v450;
            v378 |= 0x8000u;
          }
          else
          {
            if ( v448 != 0 )
              v373 = &unk_18049B038;
            sub_18003C770(a1: v451, a2: v373, a3: 0xFFFFFFFFLL);
            v376 |= 0x10000u;
            v384 = (double *)v451;
            v378 |= 0x10000u;
          }
          __wind
          {
            v445 = v378;
            sub_180033D60(a1: v490, a2: v384);
            if ( (v378 & 0x10000) != 0 )
            {
              v378 &= ~0x10000u;
              v445 = v378;
              sub_180032FC0(a1: v451);
            }
            if ( (v378 & 0x8000) != 0 )
            {
              v378 &= ~0x8000u;
              v445 = v378;
              sub_180032FC0(a1: &v450);
            }
          }
          __unwind
          {
            if ( (v445 & 0x8000) != 0 )
              sub_180032FC0(a1: &v450);
          }
        }
      }
      v385 = *(_DWORD *)(a1 + 64);
      v386 = dword_1836D6648;
      v387 = sub_1800EB1D0(a1: v356, a2: v511);
      v512[0] = 12.0;
      v512[1] = 5.0;
      v388 = 160;
      if ( v385 < 320 )
        v388 = 24;
      v512[2] = (float)(v385 - v388);
      v512[3] = 25.0;
      sub_18036CD10(
        a1: (_DWORD)v356,
        a2: (unsigned int)v490,
        a3: v387,
        a4: v386,
        a5: (__int64)v512,
        a6: 1,
        a7: 0,
        a8: 1,
        a9: 1);
      v389 = sub_18036F610(a1: &v492);
      v390 = sub_1800A0930(a1: v511, a2: v389);
      __wind
      {
        sub_1801355B0(a1: v356, a2: v390);
      }
      __unwind
      {
        sub_18001A9C0(a1: v511);
      }
      sub_18001A9C0(a1: v511);
      v391 = sub_18038F370(a1: &v492, a2: a1);
      sub_180134C60(a1: v356, a2: HIDWORD(*(_QWORD *)(v391 + 16)));
      if ( v447 != 0 && *(_BYTE *)(a1 + 2213) != 0 && *(_DWORD *)(a1 + 868) == 0 && *(int *)(a1 + 64) > 400 )
      {
        v393 = sub_18038F370(a1: &v492, a2: a1);
        sub_180134C60(a1: v356, a2: HIDWORD(*(_QWORD *)(v393 + 16)));
        v394 = *(_DWORD *)(a1 + 64) - 320;
        v395 = (const char *)&unk_18049B058;
        if ( v448 != 0 )
          v395 = "VISUAL PREVIEW";
        sub_18003C770(a1: v451, a2: v395, a3: 0xFFFFFFFFLL);
        v376 |= 0x200000u;
        __wind
        {
          sub_180369590(a1: (_DWORD)v356, a2: (unsigned int)v451, a3: 162, a4: 4, a5: v394, a6: 28, a7: 36, a8: 1);
        }
        __unwind
        {
          sub_180032FC0(a1: v451);
        }
        sub_180032FC0(a1: v451);
      }
      v396 = sub_180030840(a1: v449, a2: v392, a3: 0, a4: 0);
      v397 = v396;
      __wind
      {
        v398 = &unk_18049B078;
        if ( v448 != 0 )
          v398 = &unk_18049B068;
        sub_18003C770(a1: v451, a2: v398, a3: 0xFFFFFFFFLL);
        v399 = v376 | 0x10;
        v400 = sub_1800345B0(a1: v511, a2: v451, a3: v397);
        sub_180034690(a1: v501, a2: v400, a3: " m");
      }
      __unwind
      {
        sub_180032FC0(a1: v449);
      }
      __wind
      {
        sub_180032FC0(a1: v449);
        if ( v447 != 0 )
        {
          v401 = &unk_18049B0E0;
          if ( v448 != 0 )
            v401 = &unk_18049B090;
          sub_18003C770(a1: &v450, a2: v401, a3: 0xFFFFFFFFLL);
          v402 = v399 | 0x20;
          v403 = &v450;
          __eh34_enter_wind_state(46, 47);
          v404 = v378 | 0x20000;
          if ( __eh34_unwind(47) )
            goto unwind_state_47;
          __eh34_exit_wind_state(47, 46);
        }
        else
        {
          v405 = *(_DWORD *)(a1 + 868);
          if ( v405 != 0 )
          {
            if ( v405 == 1 )
            {
              v409 = &unk_18049B1F0;
              if ( v448 != 0 )
                v409 = &unk_18049B1B8;
              sub_18003C770(a1: &v470, a2: v409, a3: 0xFFFFFFFFLL);
              v402 = v399 | 0x20000;
              v410 = (int *)&v470;
              __eh34_enter_wind_state(46, 47);
              __wind
              {
                __wind
                {
                  v412 = v378 | 0x80000;
                }
                __unwind
                {
                  if ( (v445 & 0x80000) != 0 )
                    sub_180032FC0(a1: &v470);
                }
              }
              __unwind
              {
                if ( (v445 & 0x40000) != 0 )
                  sub_180032FC0(a1: &v458);
              }
              if ( __eh34_unwind(47) )
              {
unwind_state_47:
                if ( (v445 & 0x20000) != 0 )
                  sub_180032FC0(a1: &v450);
                __eh34_continue_unwinding(47, 46);
              }
              __eh34_exit_wind_state(47, 46);
            }
            else
            {
              v411 = &unk_18049B268;
              if ( v448 != 0 )
                v411 = &unk_18049B230;
              sub_18003C770(a1: v455, a2: v411, a3: 0xFFFFFFFFLL);
              v402 = v399 | 0x8000;
              v410 = v455;
              v412 = v378 | 0x100000;
            }
            v407 = (_QWORD *)sub_18002FAC0(a1: &v459, a2: v410);
            v408 = v412 | 0x200000;
          }
          else
          {
            v406 = &unk_18049B170;
            if ( v448 != 0 )
              v406 = &unk_18049B130;
            sub_18003C770(a1: &v458, a2: v406, a3: 0xFFFFFFFFLL);
            v402 = v399 | 0x200;
            v407 = &v458;
            v408 = v378 | 0x40000;
          }
          v403 = (double *)sub_18002FAC0(a1: v468, a2: v407);
          v404 = v408 | 0x400000;
        }
        v446 = v404;
        sub_18002FAC0(a1: v491, a2: v403);
        if ( (v404 & 0x400000) != 0 )
        {
          v404 &= ~0x400000u;
          v446 = v404;
          sub_180032FC0(a1: v468);
        }
        if ( (v404 & 0x200000) != 0 )
        {
          v404 &= ~0x200000u;
          v446 = v404;
          sub_180032FC0(a1: &v459);
        }
        if ( (v404 & 0x100000) != 0 )
        {
          v404 &= ~0x100000u;
          v446 = v404;
          sub_180032FC0(a1: v455);
        }
        if ( (v404 & 0x80000) != 0 )
        {
          v404 &= ~0x80000u;
          v446 = v404;
          sub_180032FC0(a1: &v470);
        }
        if ( (v404 & 0x40000) != 0 )
        {
          v404 &= ~0x40000u;
          v446 = v404;
          sub_180032FC0(a1: &v458);
        }
        if ( (v404 & 0x20000) != 0 )
        {
          v404 &= ~0x20000u;
          v446 = v404;
          sub_180032FC0(a1: &v450);
        }
        __wind
        {
          v413 = v447;
          if ( v447 != 0 && *(_BYTE *)(a1 + 1065) != 0 )
          {
            v414 = &unk_18049B2E0;
            if ( v448 != 0 )
              v414 = &unk_18049B2A8;
            sub_18003C770(a1: v451, a2: v414, a3: 0xFFFFFFFFLL);
            v402 |= 0x100u;
            sub_180033D60(a1: v491, a2: v451);
            sub_180032FC0(a1: v451);
            v413 = v447;
          }
          v415 = *(_DWORD *)(a1 + 64);
          if ( *(_DWORD *)(a1 + 868) != 0 )
          {
            v429 = *(_DWORD *)(a1 + 68);
            if ( v415 >= 320 )
            {
              __eh34_enter_wind_state(53, 59);
              __eh34_enter_wind_state(59, 60);
              __eh34_enter_wind_state(60, 61);
              __eh34_enter_wind_state(61, 62);
              __eh34_enter_wind_state(62, 63);
              __eh34_enter_wind_state(63, 64);
              v436 = sub_18002FAE0(a1: v511, a2: v491);
              v435 = sub_1800345B0(a1: v449, a2: v436, a3: v501);
              v431 = v402 | 1;
              LODWORD(v467[0]) = v431;
            }
            else
            {
              if ( v413 != 0 && *(_BYTE *)(a1 + 1065) != 0 )
              {
                v430 = &unk_18049B430;
                if ( v448 != 0 )
                  v430 = &unk_18049B408;
                sub_18003C770(a1: &v474, a2: v430, a3: 0xFFFFFFFFLL);
                v431 = v402 | 0x100000;
                LODWORD(v467[0]) = v431;
                v432 = &v474;
                __eh34_enter_wind_state(53, 59);
                v433 = v404 | 0x8000000;
              }
              else
              {
                v434 = &unk_18049B490;
                if ( v448 != 0 )
                  v434 = &unk_18049B460;
                sub_18003C770(a1: v451, a2: v434, a3: 0xFFFFFFFFLL);
                v431 = v402 | 0x40000;
                LODWORD(v467[0]) = v431;
                v432 = (float *)sub_18002FAC0(a1: &v466, a2: v451);
                v433 = v404 | 0x60000000;
                __eh34_enter_wind_state(53, 59);
              }
              __eh34_enter_wind_state(59, 60);
              __eh34_enter_wind_state(60, 61);
              __eh34_enter_wind_state(61, 62);
              __eh34_enter_wind_state(62, 63);
              __eh34_enter_wind_state(63, 64);
              v435 = sub_18002FAC0(a1: &v469, a2: v432);
              v404 = v433 | 0x80000000;
              v446 = v404;
            }
            sub_180369590(a1: (_DWORD)v356, a2: v435, a3: 10, a4: v429 - 28, a5: v415 - 20, a6: 25, a7: 36, a8: 1);
            if ( __eh34_unwind(64) )
            {
              if ( (LOBYTE(v467[0]) & 1) != 0 )
              {
                LODWORD(v467[0]) &= ~1u;
                sub_180032FC0(a1: v449);
              }
              __eh34_continue_unwinding(64, 63);
            }
            __eh34_exit_wind_state(64, 63);
            if ( (v431 & 1) != 0 )
              sub_180032FC0(a1: v449);
            if ( v404 < 0 )
            {
              v404 &= ~0x80000000;
              sub_180032FC0(a1: &v469);
            }
            if ( (v404 & 0x40000000) != 0 )
            {
              v404 &= ~0x40000000u;
              sub_180032FC0(a1: &v466);
            }
            if ( (v404 & 0x20000000) != 0 )
            {
              v404 &= ~0x20000000u;
              sub_180032FC0(a1: v451);
            }
            if ( (v404 & 0x10000000) != 0 )
            {
              v404 &= ~0x10000000u;
              sub_180032FC0(a1: &v472);
            }
            if ( __eh34_unwind(63) )
            {
              if ( v446 < 0 )
                sub_180032FC0(a1: &v469);
              __eh34_continue_unwinding(63, 62);
            }
            __eh34_exit_wind_state(63, 62);
            if ( __eh34_unwind(62) )
            {
              if ( (v446 & 0x40000000) != 0 )
                sub_180032FC0(a1: &v466);
              __eh34_continue_unwinding(62, 61);
            }
            __eh34_exit_wind_state(62, 61);
            if ( __eh34_unwind(61) )
            {
              if ( (v446 & 0x20000000) != 0 )
                sub_180032FC0(a1: v451);
              __eh34_continue_unwinding(61, 60);
            }
            __eh34_exit_wind_state(61, 60);
            if ( __eh34_unwind(60) )
              __eh34_no_unwind_handler(60);
            __eh34_exit_wind_state(60, 59);
            if ( __eh34_unwind(59) )
            {
              if ( (v446 & 0x8000000) != 0 )
                sub_180032FC0(a1: &v474);
              __eh34_continue_unwinding(59, 53);
            }
            __eh34_exit_wind_state(59, 53);
            if ( (v404 & 0x8000000) == 0 )
              goto LABEL_583;
            v428 = &v474;
          }
          else
          {
            v416 = 12 - (int)(float)((float)v415 * -0.47999999);
            if ( v413 != 0 && *(_BYTE *)(a1 + 1065) != 0 )
            {
              v417 = &unk_18049B340;
              if ( v448 != 0 )
                v417 = &unk_18049B320;
              sub_18003C770(a1: v467, a2: v417, a3: 0xFFFFFFFFLL);
              v418 = v467;
              __eh34_enter_wind_state(53, 54);
              v419 = v404 | 0x800000;
            }
            else
            {
              if ( v415 >= 440 )
              {
                v423 = &unk_18049B3D8;
                if ( v448 != 0 )
                  v423 = &unk_18049B3A8;
                sub_18003C770(a1: v451, a2: v423, a3: 0xFFFFFFFFLL);
                v421 = (float *)v451;
                v422 = v404 | 0x2000000;
              }
              else
              {
                v420 = &unk_18049B388;
                if ( v448 != 0 )
                  v420 = &unk_18049B368;
                sub_18003C770(a1: &v474, a2: v420, a3: 0xFFFFFFFFLL);
                v421 = &v474;
                v422 = v404 | 0x1000000;
              }
              __eh34_enter_wind_state(53, 54);
              __wind
              {
                v418 = (float *)sub_18002FAC0(a1: v511, a2: v421);
                v419 = v422 | 0x4000000;
              }
              __unwind
              {
                if ( (v446 & 0x1000000) != 0 )
                  sub_180032FC0(a1: &v474);
              }
            }
            if ( __eh34_unwind(54) )
            {
              if ( (v446 & 0x800000) != 0 )
                sub_180032FC0(a1: v467);
              __eh34_continue_unwinding(54, 53);
            }
            __eh34_exit_wind_state(54, 53);
            __wind
            {
              sub_18002FAC0(a1: &v469, a2: v418);
              if ( (v419 & 0x4000000) != 0 )
              {
                v419 &= ~0x4000000u;
                sub_180032FC0(a1: v511);
              }
              if ( (v419 & 0x2000000) != 0 )
              {
                v419 &= ~0x2000000u;
                sub_180032FC0(a1: v451);
              }
              if ( (v419 & 0x1000000) != 0 )
              {
                v419 &= ~0x1000000u;
                sub_180032FC0(a1: &v474);
              }
              if ( (v419 & 0x800000) != 0 )
                sub_180032FC0(a1: v467);
              v424 = (float)(*(_DWORD *)(a1 + 68) - 28);
              v425 = (float)(*(_DWORD *)(a1 + 64) - v416 - 12);
              v426 = dword_1836D6648;
              v427 = sub_1800EB1D0(a1: v356, a2: v468);
              v512[0] = (float)v416;
              v512[1] = v424;
              v512[2] = v425;
              v512[3] = 24.0;
              sub_18036CD10(
                a1: (_DWORD)v356,
                a2: (unsigned int)&v469,
                a3: v427,
                a4: v426,
                a5: (__int64)v512,
                a6: 2,
                a7: 0,
                a8: 1,
                a9: 1);
            }
            __unwind
            {
              sub_180032FC0(a1: &v469);
            }
            v428 = (float *)&v469;
          }
          sub_180032FC0(a1: v428);
LABEL_583:
          sub_180032FC0(a1: v491);
          sub_180032FC0(a1: v501);
          sub_180032FC0(a1: v490);
          result = sub_1800AE330(a1: &v510);
        }
        __unwind
        {
          sub_180032FC0(a1: v491);
        }
      }
      __unwind
      {
        sub_180032FC0(a1: v501);
      }
    }
    __unwind
    {
      sub_180032FC0(a1: v490);
    }
  }
  __unwind
  {
    sub_1800AE330(a1: &v510);
  }
  return result;
}
```
