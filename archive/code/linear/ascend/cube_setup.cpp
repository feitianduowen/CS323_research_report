#include <acl/acl.h>
#include "tiling/matmul/matmul_tiling.h"
#include <cstdio>
#include <cstdlib>
void check(aclError);
extern "C" void cube_gemm(int,void*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,int,uint8_t*,uint8_t*);
extern "C" void launch_post(void*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,int);
static void *workspace, *meta;

void prepare_cube(int k) {
    using namespace matmul_tiling;
    auto platform=platform_ascendc::PlatformAscendCManager::GetInstance("Ascend910B3");
    if (!platform) std::abort();
    MatmulApiTiling gen(*platform);
    gen.SetAType(TPosition::GM,CubeFormat::ND,DataType::DT_FLOAT);
    gen.SetBType(TPosition::GM,CubeFormat::ND,DataType::DT_FLOAT);
    gen.SetCType(TPosition::VECIN,CubeFormat::ND,DataType::DT_FLOAT);
    gen.SetShape(16,512,k);
    gen.SetOrgShape(256,512,k);
    gen.SetFixSplit(16,64,16);
    gen.SetBias(false);
    AscendC::tiling::TCubeTiling tiling{};
    if (gen.GetTiling(tiling)!=0 || tiling.baseM!=16 || tiling.baseN!=64) {
        std::fprintf(stderr,"Unsupported Matmul tiling K=%d\n",k);
        std::exit(3);
    }
    check(aclrtMalloc(&workspace,platform->GetLibApiWorkSpaceSize(),ACL_MEM_MALLOC_HUGE_FIRST));
    check(aclrtMalloc(&meta,sizeof(tiling),ACL_MEM_MALLOC_HUGE_FIRST));
    check(aclrtMemcpy(meta,sizeof(tiling),&tiling,sizeof(tiling),ACL_MEMCPY_HOST_TO_DEVICE));
}
void release_cube() {check(aclrtFree(meta)); check(aclrtFree(workspace));}
void launch_cube(int p,void* stream,uint8_t* x,uint8_t* w,uint8_t* b,uint8_t* t,uint8_t* y,int k) {
    cube_gemm(p,stream,x,w,b,t,y,k,(uint8_t*)workspace,(uint8_t*)meta);
    if (p==0 || p==2) launch_post(stream,x,w,b,t,y,k);
}
