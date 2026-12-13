// M6 ParamID 对拍测试
//
// 基准：Python 独立实现 JUCE hashCode 算法算出的 45 个 ID（与 C++ 实现无关）
// 算法证据：IDA sub_180041340 汇编 imul edi,1Fh（乘 31）+ add edi,[char]
#include "shell/ParamIDs.h"

#include <cstdio>

static int g_pass=0,g_fail=0;
#define CHECK(c) do{if(c)++g_pass;else{++g_fail;printf("  ❌ 行%d %s\n",__LINE__,#c);}}while(0)

using namespace anchor::shell;

// Python 独立计算的基准（见 VERIFY_M6.md）
static const uint32_t kGroundTruth[45] = {
    117606, 773352680, 1141971201, 1634116972, 2143104605,
    1072434480, 1079164854, 155471252, 1426337658, 1208904850,
    491986045, 795311618, 1099846370, 866537049, 1255000118,
    1255000119, 1255000120, 3117789, 3117790, 3117791,
    1035833438, 1234204520, 829838899, 634804543, 866972216,
    97260071, 1043047671, 879787992, 717694084, 1438330318,
    2101766827, 1267707155, 1273037195, 967238641, 402704513,
    665239203, 665239204, 665239205, 1183679209, 532978228,
    110727062, 1934191183, 1720443202, 689851661, 1426555761,
};

int main()
{
    printf("══ M6 ParamID 对拍（基准：Python 独立实现）══\n");

    // 1. hashCode 算法基础（汇编 imul 31）
    CHECK(juce_hash_code("")==0);
    CHECK(juce_hash_code("a")==97);
    CHECK(juce_hash_code("ab")==97*31+98);
    CHECK(juce_hash_code("wet")==(('w'*31u+'e')*31u+'t'));

    // 2. 45 个 ParamID 逐个对拍
    printf("\n【45 参数 ParamID】\n");
    int bad=0;
    for(int i=0;i<45;++i){
        uint32_t got=param_id(kParamNames[i]);
        if(got!=kGroundTruth[i]){
            ++bad;++g_fail;
            printf("  ❌ [%2d] %-18s got=%u expected=%u\n",i,kParamNames[i],got,kGroundTruth[i]);
        } else ++g_pass;
    }
    if(bad==0) printf("  45/45 全部匹配 ✅\n");

    // 3. kParamIds 预计算表一致
    for(int i=0;i<45;++i) CHECK(kParamIds[i]==kGroundTruth[i]);

    // 4. 顺序特征（相邻 startX/Y/Z 与 endX/Y/Z 的 ID 连续）
    CHECK(kGroundTruth[15]==kGroundTruth[14]+1);  // startY = startX+1
    CHECK(kGroundTruth[16]==kGroundTruth[15]+1);  // startZ
    CHECK(kGroundTruth[18]==kGroundTruth[17]+1);  // endY
    CHECK(kGroundTruth[19]==kGroundTruth[18]+1);  // endZ
    CHECK(kGroundTruth[36]==kGroundTruth[35]+1);  // centerY
    CHECK(kGroundTruth[37]==kGroundTruth[36]+1);  // centerZ

    // 5. 所有 ID < 0x80000000（& 0x7FFFFFFF）
    for(int i=0;i<45;++i) CHECK((kGroundTruth[i]&0x80000000u)==0);

    printf("\n通过 %d · 失败 %d\n",g_pass,g_fail);
    return g_fail==0?0:1;
}
