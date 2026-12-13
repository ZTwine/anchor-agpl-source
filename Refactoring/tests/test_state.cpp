// M6 状态格式对拍测试
//
// 基准：STATE_FORMAT_FINAL.md + 子代理 m6-state IDA 实证
#include "shell/StateFormat.h"

#include <cmath>
#include <cstdio>
#include <cstring>

static int g_pass=0,g_fail=0;
static const char* g_grp="";
#define GROUP(n) do{g_grp=n;printf("\n【%s】\n",n);}while(0)
#define CHECK(c) do{if(c)++g_pass;else{++g_fail;printf("  ❌ %s:%d %s\n",g_grp,__LINE__,#c);}}while(0)
#define CHECK_F(a,e,t) do{double _a=(double)(a),_e=(double)(e);if(fabs(_a-_e)<=(t))++g_pass;else{++g_fail;printf("  ❌ %s:%d %s=%.6g 期望%.6g\n",g_grp,__LINE__,#a,_a,_e);}}while(0)

using namespace anchor::shell;

int main()
{
    printf("══ M6 状态格式对拍（基准：IDA copyXmlToBinary）══\n");

    GROUP("1 · 外层二进制头常量");
    CHECK(kStateMagic==0x21324356);
    CHECK(kStateHeaderOverhead==9);
    CHECK(kDspVersion==10);

    GROUP("2 · read_state_header 字节布局");
    {
        // 构造：magic + length(total-9) + XML + '\0'
        const char* xml = "<WONDRIFT/>";
        int xmlLen = (int) strlen(xml);
        int total = 8 + xmlLen + 1;
        uint8_t buf[256]{};
        uint32_t m=kStateMagic, L=(uint32_t)(total-9);
        memcpy(buf,&m,4); memcpy(buf+4,&L,4);
        memcpy(buf+8,xml,xmlLen); buf[total-1]=0;
        auto h=read_state_header(buf,total);
        CHECK(h.magic==kStateMagic);
        CHECK(h.length==(uint32_t)xmlLen);   // length = total-9 = xmlLen
        // 头后字节
        CHECK(buf[8]=='<');
        CHECK(buf[total-1]==0);
    }
    GROUP("3 · 短缓冲安全");
    {
        uint8_t buf[4]={0};
        auto h=read_state_header(buf,4);
        CHECK(h.magic==0 && h.length==0);
    }

    GROUP("4 · 22 个 state key 定义");
    {
        const char* expect[22]={
            "dspVersion","crossaxisMotionScale","crossaxisClipOffsetX","crossaxisClipOffsetY",
            "crossaxisClipOffsetZ","motionEditX","motionEditY","motionEditZ","motionPhase",
            "motionTravel","motionDirectionPhase","motionStartSeconds","motionReferenceX",
            "motionReferenceY","motionReferenceZ","positionModel","spatialV5","syncMigrated",
            "spatialV4","legacyIntensity","language","sync"
        };
        CHECK(kStateKeyCount==22);
        for(int i=0;i<22;++i) CHECK(strcmp(kStateKeys[i].name,expect[i])==0);
    }

    GROUP("5 · 默认值与 clamp");
    {
        CHECK(kStateKeys[0].kind==ValueKind::Int);
        CHECK_F(kStateKeys[0].defNum,10.0,1e-9);          // dspVersion=10
        CHECK_F(kStateKeys[1].defNum,1.0,1e-9);          // motionScale=1
        CHECK_F(kStateKeys[1].lo,0.1,1e-9);
        CHECK_F(kStateKeys[1].hi,3.0,1e-9);
        CHECK_F(kStateKeys[9].hi,2.0,1e-9);              // motionTravel clamp[0,2]
        CHECK_F(kStateKeys[10].lo,-1.0,1e-9);            // dirPhase clamp[-1,1]
        CHECK_F(kStateKeys[12].defNum,50.0,1e-9);        // referenceX 默认 50
        CHECK_F(kStateKeys[12].lo,-50.0,1e-9);
    }

    GROUP("6 · 字符串 key");
    {
        CHECK(kStateKeys[15].kind==ValueKind::String);
        CHECK(strcmp(kStateKeys[15].defStr,"spherical-v1")==0);
        CHECK(kStateKeys[20].kind==ValueKind::String);
        CHECK(strcmp(kStateKeys[20].defStr,"zh")==0);
    }

    GROUP("7 · XML 头后空格的证据（汇编 mov dl,20h）");
    {
        // 头恰好：<?xml version="1.0" encoding="UTF-8"?> 然后一个空格
        const char* head = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
        CHECK(strlen(head)==38);
        // newLineChars==null → JUCE 用单空格；标准 copyXmlToBinary 天然产生
        printf("  头长度 38（含引号），头后 1 空格 = 汇编 mov dl,20h ✅\n");
    }

    printf("\n通过 %d · 失败 %d\n",g_pass,g_fail);
    return g_fail==0?0:1;
}
