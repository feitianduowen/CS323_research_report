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

// Link the helpers and the device object from the verified ND/NZ experiment.
void check(aclError);
void pack(const std::vector<float>&,std::vector<float>&,int);
using Tiling = AscendC::tiling::TCubeTiling;
Tiling make_tiling(platform_ascendc::PlatformAscendC&,int,bool);
void require_matched(const Tiling&,const Tiling&);
extern "C" void layout_product(bool,void*,uint8_t*,uint8_t*,uint8_t*,int,uint8_t*,uint8_t*);
using Clock = std::chrono::steady_clock;
double micros(Clock::time_point begin) {
    return std::chrono::duration<double,std::micro>(Clock::now()-begin).count();
}
struct DeviceArray {
    uint8_t* data;
    size_t bytes;
    explicit DeviceArray(size_t size):bytes(size) {
        void* p;
        check(aclrtMalloc(&p,size,ACL_MEM_MALLOC_HUGE_FIRST));
        data=static_cast<uint8_t*>(p);
    }
    void load(const void* p) {check(aclrtMemcpy(data,bytes,p,bytes,ACL_MEMCPY_HOST_TO_DEVICE));}
    ~DeviceArray(){check(aclrtFree(data));}
};
void experiment(int k,unsigned seed,aclrtStream stream) {
    constexpr int m=256,n=512,count=256;
    const size_t inputStride=m*k,outputStride=m*n;
    std::mt19937 data(323),rng(seed+k);
    std::vector<float> base(inputStride),weights(k*n),offline(k*n),scratch(k*n);
    for(auto* v:{&base,&weights}) for(auto& x:*v) x=(int(data()%31)-15)/16.f;
    auto begin=Clock::now();
    pack(weights,offline,k);
    std::fprintf(stderr,"OFFLINE_PACK_US,%d,%.6f\n",k,micros(begin));
    std::vector<float> ref(outputStride),input(count*inputStride);
    for(int row=0;row<m;++row) for(int col=0;col<n;++col) {
        double sum=0;
        for(int r=0;r<k;++r) sum+=double(base[row*k+r])*weights[r*n+col];
        ref[row*n+col]=float(sum);
    }
    // Each request has a distinct X, with a known permutation of the reference output.
    for(int i=0;i<count;++i) for(int row=0;row<m;++row)
        std::copy_n(base.data()+((row+i)%m)*k,k,input.data()+i*inputStride+row*k);
    auto platform=platform_ascendc::PlatformAscendCManager::GetInstance("Ascend910B3");
    if(!platform) std::exit(3);
    auto nd=make_tiling(*platform,k,false),nz=make_tiling(*platform,k,true);
    require_matched(nd,nz);
    DeviceArray x(input.size()*4),w(weights.size()*4),out(count*outputStride*4),
                ws(platform->GetLibApiWorkSpaceSize()),ndMeta(sizeof(nd)),nzMeta(sizeof(nz));
    x.load(input.data()); ndMeta.load(&nd); nzMeta.load(&nz);
    auto prepare=[&](int p) {
        if(p==1) pack(weights,scratch,k);
        const auto& src=p==0?weights:(p==1?scratch:offline);
        w.load(src.data());
    };
    auto compute=[&](int p,int repeats) {
        for(int i=0;i<repeats;++i)
            layout_product(p!=0,stream,x.data+i*inputStride*4,w.data,out.data+i*outputStride*4,
                           k,ws.data,p?nzMeta.data:ndMeta.data);
    };
    std::vector<float> got(outputStride);
    for(int p:{0,1,2}) {
        check(aclrtMemset(out.data,out.bytes,255,out.bytes));
        prepare(p); compute(p,count); check(aclrtSynchronizeStream(stream));
        for(int i=0;i<count;++i) {
            check(aclrtMemcpy(got.data(),outputStride*4,out.data+i*outputStride*4,
                              outputStride*4,ACL_MEMCPY_DEVICE_TO_HOST));
            for(int row=0;row<m;++row)
                if(!std::equal(got.begin()+row*n,got.begin()+(row+1)*n,ref.begin()+((row+i)%m)*n)) {
                    std::fprintf(stderr,"FAIL,%d,%d,%d,%d\n",k,p,i,row); std::exit(4);
                }
        }
        std::fprintf(stderr,"PASS,%d,%c,%zu\n",k,'A'+p,count*outputStride);
    }
    aclrtEvent start,end; check(aclrtCreateEvent(&start)); check(aclrtCreateEvent(&end));
    std::vector<int> reuse=k==512?std::vector<int>{1,32,64,96,112,128,160,256}:std::vector<int>{1,128,256};
    for(int round=0;round<25;++round) {
        std::shuffle(reuse.begin(),reuse.end(),rng);
        for(int r:reuse) {
            std::array<int,3> order{0,1,2};
            std::shuffle(order.begin(),order.end(),rng);
            for(int p:order) {
                auto wallStart=Clock::now();
                prepare(p);
                check(aclrtRecordEvent(start,stream)); compute(p,r);
                check(aclrtRecordEvent(end,stream)); check(aclrtSynchronizeStream(stream));
                double wall=micros(wallStart);
                float ms; check(aclrtEventElapsedTime(&ms,start,end));
                std::printf("%u,%d,%d,%d,%c,%.6f,%.6f\n",seed,k,r,round,'A'+p,wall,ms*1000.);
            }
        }
    }
    check(aclrtDestroyEvent(start)); check(aclrtDestroyEvent(end));
}
int main(int argc,char** argv) {
    if(argc!=2) return 1;
    check(aclInit(nullptr)); check(aclrtSetDevice(0));
    aclrtStream stream; check(aclrtCreateStream(&stream));
    std::puts("seed,k,reuse,round,variant,wall_us,device_us");
    for(int k:{16,512}) experiment(k,std::stoul(argv[1]),stream);
    check(aclrtDestroyStream(stream)); check(aclrtResetDevice(0)); check(aclFinalize());
}
