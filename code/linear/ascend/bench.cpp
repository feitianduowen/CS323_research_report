#include <acl/acl.h>
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>

extern "C" void launch(int, void*, uint8_t*, uint8_t*, uint8_t*, uint8_t*, uint8_t*, int);
#ifdef USE_CUBE
void prepare_cube(int);
void release_cube();
void launch_cube(int,void*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,int);
#endif
constexpr int M=256, N=512;
constexpr const char* names[]={"single_split","single_fused","dual_split","dual_fused"};
void check(aclError rc) {
    if (rc != ACL_SUCCESS) {
        std::fprintf(stderr, "ACL error %d: %s\n", rc, aclGetRecentErrMsg());
        std::exit(1);
    }
}
uint8_t* upload(const std::vector<float>& data) {
    void* ptr;
    size_t bytes=data.size()*sizeof(float);
    check(aclrtMalloc(&ptr, bytes, ACL_MEM_MALLOC_HUGE_FIRST));
    check(aclrtMemcpy(ptr,bytes,data.data(),bytes,ACL_MEMCPY_HOST_TO_DEVICE));
    return static_cast<uint8_t*>(ptr);
}
void run(int k, int seed, aclrtStream stream, bool trace) {
    std::mt19937 data(323), order_rng(seed);
    auto inputs=[&](int size) {
        std::vector<float> v(size);
        for (auto& z:v) z=(int(data()%31)-15)/16.f;
        return v;
    };
    auto xh=inputs(M*k), wh=inputs(k*N), bh=inputs(N);
    std::vector<float> tref(M*N), yref(M*N), out(M*N);
    auto x=upload(xh), w=upload(wh), b=upload(bh), t=upload(out), y=upload(out);
    size_t bytes=out.size()*sizeof(float);
#ifdef USE_CUBE
    prepare_cube(k);
    auto call=[&](int p){ launch_cube(p,stream,x,w,b,t,y,k); };
#else
    auto call=[&](int p){ launch(p,stream,x,w,b,t,y,k); };
#endif
    auto verify=[&](uint8_t* dev, const std::vector<float>& ref, int p, const char* name) {
        check(aclrtMemcpy(out.data(),bytes,dev,bytes,ACL_MEMCPY_DEVICE_TO_HOST));
        for (size_t i=0; i<out.size(); ++i) if (out[i]!=ref[i]) {
            std::fprintf(stderr,"K=%d plan=%s %s[%zu]: %g != %g\n",k,names[p],name,i,out[i],ref[i]);
            std::exit(2);
        }
        std::fprintf(stderr,"PASS,%d,%s,%s,%zu\n",k,names[p],name,out.size());
    };
    for (int i=0; i<M; ++i) {
        std::array<double,N> sums{};
        for (int r=0; r<k; ++r) for (int j=0; j<N; ++j)
            sums[j]+=double(xh[i*k+r])*wh[r*N+j];
        for (int j=0; j<N; ++j) {
            tref[i*N+j]=float(sums[j]);
            yref[i*N+j]=float(std::max(0.,sums[j]+bh[j]));
        }
    }
    for (int p=0; p<4; ++p) {
        check(aclrtMemset(t,bytes,255,bytes));
        check(aclrtMemset(y,bytes,255,bytes));
        call(p);
        check(aclrtSynchronizeStream(stream));
        verify(y,yref,p,"Y");
        if (p>=2) verify(t,tref,p,"T");
    }
    if (!trace) {
        aclrtEvent start, stop;
        check(aclrtCreateEvent(&start));
        check(aclrtCreateEvent(&stop));
        std::array<int,4> order{0,1,2,3};
        const int repeats=k==16 ? 32 : 4;
        for (int p:order) for (int i=0;i<8;++i) call(p);
        check(aclrtSynchronizeStream(stream));
        for (int round=0;round<25;++round) {
            std::shuffle(order.begin(),order.end(),order_rng);
            for (int p:order) {
                check(aclrtRecordEvent(start,stream));
                for (int i=0;i<repeats;++i) call(p);
                check(aclrtRecordEvent(stop,stream));
                check(aclrtSynchronizeStream(stream));
                float ms;
                check(aclrtEventElapsedTime(&ms,start,stop));
                std::printf("%d,%d,%d,%s,%d,%.6f\n",seed,k,round,names[p],repeats,1000.*ms/repeats);
            }
        }
        check(aclrtDestroyEvent(start));
        check(aclrtDestroyEvent(stop));
    }
    for (auto ptr:{x,w,b,t,y}) check(aclrtFree(ptr));
#ifdef USE_CUBE
    release_cube();
#endif
}
int main(int argc,char** argv) {
    bool trace=argc>1 && std::strcmp(argv[1],"trace")==0;
    int seed=argc>1 ? std::atoi(argv[1]) : 323;
    check(aclInit(nullptr));
    check(aclrtSetDevice(0));
    aclrtStream stream;
    check(aclrtCreateStream(&stream));
    std::puts("seed,k,round,variant,repeats,us");
    if (argc>2 && std::strcmp(argv[2],"k-sweep")==0) {
        for (int k:{16,64,256,512,1024,2048,4096}) run(k,seed,stream,trace);
    } else {
        for (int k:{16,512}) run(k,seed,stream,trace);
    }
    check(aclrtDestroyStream(stream));
    check(aclrtResetDevice(0));
    check(aclFinalize());
}
