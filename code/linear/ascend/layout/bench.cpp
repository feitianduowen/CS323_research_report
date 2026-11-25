#include <acl/acl.h>
#include "tiling/matmul/matmul_tiling.h"
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <string>
#include <vector>

extern "C" void layout_product(bool,void*,uint8_t*,uint8_t*,uint8_t*,int,uint8_t*,uint8_t*);
constexpr int M=256,N=512;
void check(aclError rc) {
    if(rc!=ACL_SUCCESS) {std::fprintf(stderr,"ACL error %d: %s\n",rc,aclGetRecentErrMsg()); std::exit(2);}
}
struct Buffer {
    uint8_t* p;
    size_t bytes;
    explicit Buffer(size_t n):bytes(n) {
        void* ptr; check(aclrtMalloc(&ptr,n,ACL_MEM_MALLOC_HUGE_FIRST)); p=(uint8_t*)ptr;
    }
    void load(const void* data){check(aclrtMemcpy(p,bytes,data,bytes,ACL_MEMCPY_HOST_TO_DEVICE));}
    ~Buffer(){check(aclrtFree(p));}
};

__attribute__((noinline)) void pack(const std::vector<float>& w,std::vector<float>& packed,int k) {
    constexpr int c0=32/sizeof(float);
    for(int col=0;col<N;col+=c0)
        for(int row=0;row<k;++row)
            std::copy_n(w.data()+row*N+col,c0,packed.data()+col*k+row*c0);
}

AscendC::tiling::TCubeTiling make_tiling(platform_ascendc::PlatformAscendC& platform,int k,bool nz) {
    using namespace matmul_tiling;
    MatmulApiTiling gen(platform);
    gen.SetAType(TPosition::GM,CubeFormat::ND,DataType::DT_FLOAT);
    gen.SetBType(TPosition::GM,nz?CubeFormat::NZ:CubeFormat::ND,DataType::DT_FLOAT);
    gen.SetCType(TPosition::VECIN,CubeFormat::ND,DataType::DT_FLOAT);
    gen.SetShape(16,N,k); gen.SetOrgShape(M,N,k);
    gen.SetFixSplit(16,64,16); gen.SetBias(false);
    AscendC::tiling::TCubeTiling t{};
    const auto rc=gen.GetTiling(t);
    std::fprintf(stderr,"TILING,K=%d,NZ=%d,rc=%lld,base=%d/%d/%d\n",k,nz,
                 static_cast<long long>(rc),int(t.baseM),int(t.baseN),int(t.baseK));
    if(rc!=0 || t.baseM!=16 || t.baseN!=64 || t.baseK<=0) {
        std::fprintf(stderr,"Tiling rejected: K=%d NZ=%d\n",k,nz); std::exit(3);
    }
    return t;
}
void require_matched(const AscendC::tiling::TCubeTiling& nd,const AscendC::tiling::TCubeTiling& nz) {
    if(nd.baseK!=nz.baseK || nd.singleCoreK!=nz.singleCoreK ||
       nd.singleCoreM!=nz.singleCoreM || nd.singleCoreN!=nz.singleCoreN) {
        std::fprintf(stderr,"ND/NZ tilings differ in reduction block or core shape\n");
        std::exit(3);
    }
}
void run(int k,int seed,aclrtStream stream,bool trace) {
    std::mt19937 data(323),rng(seed+k);
    std::vector<float> x(M*k),w(k*N),packed(k*N),ref(M*N),result(M*N);
    for(auto* v:{&x,&w}) for(float& z:*v) z=(int(data()%31)-15)/16.f;
    for(int i=0;i<M;++i) for(int j=0;j<N;++j) {
        double sum=0; for(int r=0;r<k;++r) sum+=double(x[i*k+r])*w[r*N+j];
        ref[i*N+j]=float(sum);
    }
    pack(w,packed,k);
    auto platform=platform_ascendc::PlatformAscendCManager::GetInstance("Ascend910B3");
    if(!platform) std::exit(3);
    auto nd=make_tiling(*platform,k,false),nz=make_tiling(*platform,k,true);
    require_matched(nd,nz);
    Buffer a(x.size()*4),b(w.size()*4),bn(packed.size()*4),c(ref.size()*4),
           ws(platform->GetLibApiWorkSpaceSize()),tn(sizeof(nd)),tz(sizeof(nz));
    a.load(x.data()); b.load(w.data()); bn.load(packed.data()); tn.load(&nd); tz.load(&nz);
    auto call=[&](int p){layout_product(p,stream,a.p,p?bn.p:b.p,c.p,k,ws.p,p?tz.p:tn.p);};
    for(int p:{0,1}) {
        check(aclrtMemset(c.p,c.bytes,255,c.bytes));
        call(p); check(aclrtSynchronizeStream(stream));
        check(aclrtMemcpy(result.data(),c.bytes,c.p,c.bytes,ACL_MEMCPY_DEVICE_TO_HOST));
        for(size_t i=0;i<ref.size();++i) if(result[i]!=ref[i]) {
            std::fprintf(stderr,"FAIL,%d,%d,%zu,%g,%g\n",k,p,i,result[i],ref[i]); std::exit(4);
        }
        std::fprintf(stderr,"PASS,%d,%s,%zu\n",k,p?"NZ":"ND",ref.size());
    }
    if(trace) return;
    for(int p:{0,1}) for(int i=0;i<12;++i) call(p);
    check(aclrtSynchronizeStream(stream));
    aclrtEvent start,end; check(aclrtCreateEvent(&start)); check(aclrtCreateEvent(&end));
    std::array<int,2> order{0,1};
    for(int round=0;round<25;++round) {
        std::shuffle(order.begin(),order.end(),rng);
        for(int p:order) {
            check(aclrtRecordEvent(start,stream));
            for(int rep=0;rep<32;++rep) call(p);
            check(aclrtRecordEvent(end,stream)); check(aclrtSynchronizeStream(stream));
            float ms; check(aclrtEventElapsedTime(&ms,start,end));
            std::printf("%d,%d,%d,%s,%.8f\n",seed,k,round,p?"NZ":"ND",1000.*ms/32);
        }
        auto begin=std::chrono::steady_clock::now();
        for(int rep=0;rep<16;++rep) {pack(w,packed,k); asm volatile("" : : "r"(packed.data()) : "memory");}
        double us=std::chrono::duration<double,std::micro>(std::chrono::steady_clock::now()-begin).count()/16;
        std::printf("%d,%d,%d,host_pack,%.8f\n",seed,k,round,us);
    }
    check(aclrtDestroyEvent(start)); check(aclrtDestroyEvent(end));
}
int main(int argc,char** argv) {
    if(argc!=2) return 1;
    if(std::string(argv[1])=="tiling") {
        auto platform=platform_ascendc::PlatformAscendCManager::GetInstance("Ascend910B3");
        if(!platform) return 3;
        for(int k:{16,512}) {
            auto nd=make_tiling(*platform,k,false),nz=make_tiling(*platform,k,true);
            require_matched(nd,nz);
        }
        return 0;
    }
    check(aclInit(nullptr)); check(aclrtSetDevice(0));
    aclrtStream stream; check(aclrtCreateStream(&stream));
    std::puts("seed,k,round,layout,us");
    for(int k:{16,512}) run(k,std::atoi(argv[1]),stream,std::string(argv[1])=="trace");
    check(aclrtDestroyStream(stream)); check(aclrtResetDevice(0)); check(aclFinalize());
}
