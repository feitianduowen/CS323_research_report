#include "model.h"
#include <acl/acl.h>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <string>
#include <vector>

void ck(aclError e) {
    if(e!=ACL_SUCCESS) { std::fprintf(stderr,"ACL %d: %s\n",e,aclGetRecentErrMsg()); std::exit(1); }
}
void require(bool ok,const char* msg) {
    if(!ok) {std::fprintf(stderr,"%s\n",msg); std::exit(2);}
}
struct Buffer {
    uint8_t* p;
    size_t bytes;
    explicit Buffer(const std::vector<float>& host):bytes(host.size()*4) {
        void* memory;
        ck(aclrtMalloc(&memory,bytes,ACL_MEM_MALLOC_HUGE_FIRST));
        p=static_cast<uint8_t*>(memory); load(host);
    }
    void load(const std::vector<float>& h) {ck(aclrtMemcpy(p,bytes,h.data(),bytes,ACL_MEMCPY_HOST_TO_DEVICE));}
    void read(std::vector<float>& h) {ck(aclrtMemcpy(h.data(),bytes,p,bytes,ACL_MEMCPY_DEVICE_TO_HOST));}
    ~Buffer(){ck(aclrtFree(p));}
};
struct Run {
    int seed;
    std::string mode;
    aclrtStream stream;
    FILE* checks;
    template<class Launch>
    void measure(const char* op,int shape,const std::vector<const char*>& names,Launch launch) {
        if(mode=="trace") {
            for(size_t p=0;p<names.size();++p) launch(p);
            ck(aclrtSynchronizeStream(stream)); return;
        }
        if(mode!="time") return;
        aclrtEvent start,stop;
        ck(aclrtCreateEvent(&start)); ck(aclrtCreateEvent(&stop));
        std::vector<int> order(names.size());
        std::iota(order.begin(),order.end(),0);
        std::mt19937 rng(seed+shape);
        for(int p:order) for(int i=0;i<12;++i) launch(p);
        ck(aclrtSynchronizeStream(stream));
        for(int round=0;round<25;++round) {
            std::shuffle(order.begin(),order.end(),rng);
            for(int p:order) {
                ck(aclrtRecordEvent(start,stream));
                for(int i=0;i<32;++i) launch(p);
                ck(aclrtRecordEvent(stop,stream)); ck(aclrtSynchronizeStream(stream));
                float ms; ck(aclrtEventElapsedTime(&ms,start,stop));
                std::printf("%s,%d,%d,%d,%s,%.9f\n",op,shape,seed,round,names[p],1000.*ms/32);
            }
        }
        ck(aclrtDestroyEvent(start)); ck(aclrtDestroyEvent(stop));
    }
    void add(int tiles) {
        int n=256*512*tiles;
        std::vector<float>x(n),y(n),sentinel(n+509,-12345.f),out(sentinel);
        for(int i=0;i<n;++i) { x[i]=i%67-33; y[i]=(i*7)%61-30; }
        Buffer a(x),b(y),z(sentinel);
        std::vector<const char*> names{"A","B","C"};
        auto launch=[&](int p){launch_add(p,stream,a.p,b.p,z.p,tiles);};
        if(mode=="check") for(int p=0;p<3;++p) {
            z.load(sentinel); launch(p); ck(aclrtSynchronizeStream(stream)); z.read(out);
            for(int i=0;i<n;++i) require(out[i]==x[i]+y[i],"add mismatch");
            require(std::equal(out.begin()+n,out.end(),sentinel.begin()+n),"output guard");
            std::fprintf(checks,"add,%d,%s,%d,0,0\n",tiles,names[p],n);
        }
        measure("add",tiles,names,launch);
    }
    void soft(int n) {
        std::vector<float>x(256*256,10000.f),sentinel(x.size(),-12345.f),out(sentinel);
        for(int r=0;r<256;++r) for(int j=0;j<n;++j) {
            int v=(j*17+r*11)%127;
            x[r*256+j]=r%3==0 ? -1.f-v : r%3==1 ? -7.f : float(v-63)*2;
        }
        Buffer a(x),b(sentinel);
        std::vector<const char*> names{"generic","dispatch"};
        auto launch=[&](int p){launch_soft(select_soft(p!=0,n),stream,a.p,b.p);};
        if(mode=="check") for(int p=0;p<2;++p) {
            b.load(sentinel); launch(p); ck(aclrtSynchronizeStream(stream)); b.read(out);
            double err=0,norm=0;
            for(int r=0;r<256;++r) {
                auto row=x.data()+256*r;
                double mx=*std::max_element(row,row+n),sum=0,total=0;
                for(int j=0;j<n;++j) sum+=std::exp(row[j]-mx);
                for(int j=0;j<n;++j) {
                    double ref=std::exp(row[j]-mx)/sum, val=out[r*256+j];
                    require(std::abs(ref-val)<=1e-7+1e-5*ref,"softmax mismatch");
                    err=std::max(err,std::abs(ref-val)); total+=val;
                }
                norm=std::max(norm,std::abs(1-total));
                for(int j=n;j<256;++j) require(out[r*256+j]==-12345.f,"softmax guard");
            }
            require(norm<=1e-5,"row sum mismatch");
            std::fprintf(checks,"softmax,%d,%s,%d,%.9g,%.9g\n",n,names[p],256*n,err,norm);
        }
        measure("softmax",n,names,launch);
    }
};
int main(int argc,char** argv) {
    bool sweep=argc==4 && std::string(argv[3])=="tile-sweep";
    if(argc!=3 && !sweep) return 2;
    Run r{std::atoi(argv[2]),argv[1],nullptr,stdout};
    if(r.mode=="host") {
        volatile int widths[]={127,128,255,256};
        std::puts("op,shape,seed,round,variant,us");
        for(int i=0;i<25;++i) for(int j=0;j<2;++j) {
            int p=(i+j)%2;
            auto start=std::chrono::steady_clock::now();
            for(int k=0;k<1000000;++k) {
                auto s=select_soft(p,widths[k%4]); asm volatile("" : : "r"(s.full),"r"(s.tiling.width));
            }
            double us=std::chrono::duration<double,std::micro>(std::chrono::steady_clock::now()-start).count()/1000000;
            std::printf("host,0,%d,%d,%s,%.9f\n",r.seed,i,p?"dispatch":"generic",us);
        }
        return 0;
    }
    require(r.mode=="time"||r.mode=="check"||r.mode=="trace","invalid mode");
    ck(aclInit(nullptr)); ck(aclrtSetDevice(0)); ck(aclrtCreateStream(&r.stream));
    if(r.mode=="time") std::puts("op,shape,seed,round,variant,us");
    if(r.mode=="check") std::puts("op,shape,variant,valid_elements,max_abs_error,max_row_sum_error");
    if(sweep) {
        for(int n:{32,64,128,256}) r.add(n);
    } else {
        for(int n:{1,2,32}) r.add(n);
        for(int n:{127,128,255,256}) r.soft(n);
    }
    ck(aclrtDestroyStream(r.stream)); ck(aclrtResetDevice(0)); ck(aclFinalize());
}
