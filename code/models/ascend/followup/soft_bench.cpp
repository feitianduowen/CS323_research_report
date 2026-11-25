#include "aclnn_cs_soft.h"
#include <acl/acl.h>
#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
void ok(int e){if(e){std::fprintf(stderr,"error %d: %s\n",e,aclGetRecentErrMsg());std::exit(2);}}
using Vec=std::vector<float>;
constexpr int side=256;
struct Tensor{
    void* memory;aclTensor* desc;size_t bytes=side*side*4;
    Tensor(){ok(aclrtMalloc(&memory,bytes,ACL_MEM_MALLOC_HUGE_FIRST));int64_t dims[]={side,side},stride[]={side,1};
        desc=aclCreateTensor(dims,2,ACL_FLOAT,stride,0,ACL_FORMAT_ND,dims,2,memory);if(!desc)std::exit(3);}
    ~Tensor(){aclDestroyTensor(desc);aclrtFree(memory);}
};
struct Input {
    Tensor x;
    Vec values,ref;
    Input(int width):values(side*side,10000.f),ref(side*side,0.f) {
        for(int r=0;r<side;++r){
            auto row=&values[r*side];for(int j=0;j<width;++j){int q=(j*17+r*11)%127;
                row[j]=r%3==0?-1.f-q:r%3==1?-7.f:float(q-63)*2;}
            double mx=*std::max_element(row,row+width),sum=0;
            for(int j=0;j<width;++j)sum+=std::exp(double(row[j])-mx);
            for(int j=0;j<width;++j)ref[r*side+j]=std::exp(double(row[j])-mx)/sum;
        }
        ok(aclrtMemcpy(x.memory,x.bytes,values.data(),x.bytes,ACL_MEMCPY_HOST_TO_DEVICE));
    }
};
int main(int argc,char** argv){
    if(argc!=2)return 1;
    int seed=std::atoi(argv[1]);std::mt19937 rng(seed);
    ok(aclInit(nullptr));ok(aclrtSetDevice(0));aclrtStream s;ok(aclrtCreateStream(&s));
    {
        Input a(127),b(128),c(255),d(256);Input* inputs[]={&a,&b,&c,&d};
        int widths[]={127,128,255,256};
        Tensor y;Vec host(side*side);
        void* ws;constexpr size_t capacity=16u<<20;ok(aclrtMalloc(&ws,capacity,ACL_MEM_MALLOC_HUGE_FIRST));
        auto run=[&](int idx,int policy){
            uint64_t size=0;aclOpExecutor* executor=nullptr;
            ok(aclnnCsSoftGetWorkspaceSize(inputs[idx]->x.desc,widths[idx],policy,y.desc,&size,&executor));
            if(size>capacity)std::exit(3);
            ok(aclnnCsSoft(ws,size,executor,s));
        };
        for(int idx=0;idx<4;++idx)for(int p=0;p<3;++p){
            ok(aclrtMemset(y.memory,y.bytes,255,y.bytes));run(idx,p);ok(aclrtSynchronizeStream(s));
            ok(aclrtMemcpy(host.data(),y.bytes,y.memory,y.bytes,ACL_MEMCPY_DEVICE_TO_HOST));
            double maxerr=0;
            for(int r=0;r<side;++r){double sum=0;
                for(int j=0;j<side;++j){auto i=r*side+j;double ref=inputs[idx]->ref[i],err=std::abs(host[i]-ref);
                    if(!std::isfinite(err)||err>1e-7+1e-5*ref||(j>=widths[idx]&&host[i]!=0))return 4;
                    maxerr=std::max(maxerr,err);sum+=host[i];}
                if(std::abs(sum-1)>1e-5)return 4;
            }
            std::fprintf(stderr,"PASS,%d,%d,%.8g\n",widths[idx],p,maxerr);
            for(int i=0;i<12;++i)run(idx,p);
        }
        ok(aclrtSynchronizeStream(s));
        aclrtEvent start,stop;ok(aclrtCreateEvent(&start));ok(aclrtCreateEvent(&stop));
        std::puts("seed,width,round,policy,stream_us,wall_us");
        // The mixed sequence is a named synthetic workload, with all policies seeing the same order.
        const int mix[]={3,3,1,3,2,3,1,0,3,1,3,2,3,1,3,3};
        for(int round=0;round<25;++round)for(int shape=0;shape<5;++shape){
            std::array<int,3> order{0,1,2};std::shuffle(order.begin(),order.end(),rng);
            for(int p:order){auto begin=std::chrono::steady_clock::now();
                ok(aclrtRecordEvent(start,s));for(int i=0;i<16;++i)run(shape==4?mix[i]:shape,p);
                ok(aclrtRecordEvent(stop,s));ok(aclrtSynchronizeStream(s));
                double wall=std::chrono::duration<double,std::micro>(std::chrono::steady_clock::now()-begin).count()/16;
                float ms;ok(aclrtEventElapsedTime(&ms,start,stop));
                std::printf("%d,%d,%d,%d,%.8f,%.8f\n",seed,shape==4?0:widths[shape],round,p,ms*1000./16,wall);}
        }
        ok(aclrtDestroyEvent(start));ok(aclrtDestroyEvent(stop));ok(aclrtFree(ws));
    }
    ok(aclrtDestroyStream(s));ok(aclrtResetDevice(0));ok(aclFinalize());
}

