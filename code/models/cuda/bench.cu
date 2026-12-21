#include <cuda_runtime.h>
#include <cuda_pipeline.h>
#include <math_constants.h>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <string>
#include <vector>

constexpr int Threads = 128, Tile = Threads*4, Blocks = 256, Width = 256;

void ck(cudaError_t e) {
    if (e != cudaSuccess) { std::fprintf(stderr,"%s\n",cudaGetErrorString(e)); std::exit(1); }
}
void require(bool ok, const char* message) {
    if (!ok) { std::fprintf(stderr,"%s\n",message); std::exit(2); }
}
struct Buffer {
    float* p;
    explicit Buffer(size_t n) { ck(cudaMalloc(&p,n*sizeof(float))); }
    ~Buffer() { cudaFree(p); }
    void load(const std::vector<float>& v) { ck(cudaMemcpy(p,v.data(),v.size()*4,cudaMemcpyHostToDevice)); }
    void read(std::vector<float>& v) { ck(cudaMemcpy(v.data(),p,v.size()*4,cudaMemcpyDeviceToHost)); }
};

__device__ float4 add4(float4 a,float4 b) {
    return make_float4(a.x+b.x,a.y+b.y,a.z+b.z,a.w+b.w);
}
__device__ void copy_pair(float4* slot,const float4* x,const float4* y,int pos) {
    __pipeline_memcpy_async(slot+threadIdx.x,x+pos,16);
    __pipeline_memcpy_async(slot+Threads+threadIdx.x,y+pos,16);
    __pipeline_commit();
}

// The timed path handles full tiles. Each lane consumes its own two float4s.
template<int Stages,bool Pipeline,bool Sample=false>
__global__ void staged(const float4* x,const float4* y,float4* z,int tiles, unsigned* waits) {
    __shared__ float4 sm[Stages][2*Threads];
    int pos = blockIdx.x*tiles*Threads+threadIdx.x;
    unsigned long long cycles = 0;
    if constexpr (Pipeline) copy_pair(sm[0],x,y,pos);
    #pragma unroll 1
    for (int i=0;i<tiles;++i,pos+=Threads) {
        float4* cur = sm[i%Stages];
        if constexpr (!Pipeline) copy_pair(cur,x,y,pos);
        unsigned long long begin;
        if constexpr (Sample) asm volatile("mov.u64 %0, %%clock64;" : "=l"(begin) :: "memory");
        __pipeline_wait_prior(0);
        if constexpr (Sample) {
            unsigned long long end;
            asm volatile("mov.u64 %0, %%clock64;" : "=l"(end) :: "memory");
            cycles += end-begin;
        }
        if constexpr (Pipeline)
            if (i+1<tiles) copy_pair(sm[(i+1)%Stages],x,y,pos+Threads);
        z[pos] = add4(cur[threadIdx.x],cur[Threads+threadIdx.x]);
    }
    if constexpr (Sample)
        if (threadIdx.x==0) waits[blockIdx.x]=static_cast<unsigned>(cycles);
}
__global__ void direct(const float4* x,const float4* y,float4* z,int tiles) {
    int pos=blockIdx.x*tiles*Threads+threadIdx.x;
    for(int i=0;i<tiles;++i,pos+=Threads) z[pos]=add4(x[pos],y[pos]);
}
__global__ void tail(const float* x,const float* y,float* z,int n) {
    for(int i=threadIdx.x;i<n;i+=blockDim.x) z[i]=x[i]+y[i];
}

template<bool FullRow>
__global__ void softmax(const float* x,float* y,int n) {
    __shared__ float partial[Width];
    int col=threadIdx.x, pos=blockIdx.x*Width+col;
    bool active=FullRow || col<n;
    float v=active ? x[pos] : -CUDART_INF_F;
    partial[col]=v;
    __syncthreads();
    for(int stride=Width/2;stride;stride/=2) {
        if(col<stride) partial[col]=fmaxf(partial[col],partial[col+stride]);
        __syncthreads();
    }
    float e=expf(v-partial[0]);
    __syncthreads();
    partial[col]=e;
    __syncthreads();
    for(int stride=Width/2;stride;stride/=2) {
        if(col<stride) partial[col]+=partial[col+stride];
        __syncthreads();
    }
    if(active) y[pos]=e/partial[0];
}

using SoftFn=void (*)(const float*,float*,int);
template<bool Full>
void invoke(const float* x,float* y,int n) { softmax<Full><<<256,Width>>>(x,y,n); }
#ifdef _MSC_VER
__declspec(noinline)
#else
__attribute__((noinline))
#endif
SoftFn select_soft(bool specialize,int n) {
    return specialize && n==Width ? invoke<true> : invoke<false>;
}

template<class Launch>
void measure(const char* op,int shape,const std::vector<const char*>& names,
             unsigned seed,Launch launch) {
    cudaEvent_t a,b;
    ck(cudaEventCreate(&a)); ck(cudaEventCreate(&b));
    std::vector<int> order(names.size());
    std::iota(order.begin(),order.end(),0);
    for(int p:order) for(int i=0;i<32;++i) launch(p);
    ck(cudaDeviceSynchronize());
    std::mt19937 rng(seed+shape);
    for(int round=0;round<25;++round) {
        std::shuffle(order.begin(),order.end(),rng);
        for(int p:order) {
            ck(cudaEventRecord(a));
            for(int i=0;i<64;++i) launch(p);
            ck(cudaEventRecord(b)); ck(cudaEventSynchronize(b));
            float ms; ck(cudaEventElapsedTime(&ms,a,b));
            std::printf("%s,%d,%u,%d,%s,%.6f\n",op,shape,seed,round,names[p],ms*1000./64);
        }
    }
    ck(cudaEventDestroy(a)); ck(cudaEventDestroy(b));
}

void run_add(int tiles,unsigned seed,FILE* checks,bool profile) {
    int count=Blocks*tiles*Tile;
    constexpr int extra=Tile-3;
    std::vector<float> x(count+extra),y(x.size()),out(x.size()+1,-12345.f);
    for(size_t i=0;i<x.size();++i) { x[i]=int(i%71)-35; y[i]=int((i/5)%97)-48; }
    Buffer a(x.size()),b(y.size()),c(out.size());
    a.load(x); b.load(y);
    auto launch=[&](int p) {
        auto av=(const float4*)a.p,bv=(const float4*)b.p;
        auto cv=(float4*)c.p;
        switch(p) {
        case 0: direct<<<Blocks,Threads>>>(av,bv,cv,tiles); break;
        case 1: staged<1,false><<<Blocks,Threads>>>(av,bv,cv,tiles,nullptr); break;
        case 2: staged<2,false><<<Blocks,Threads>>>(av,bv,cv,tiles,nullptr); break;
        case 3: staged<2,true><<<Blocks,Threads>>>(av,bv,cv,tiles,nullptr); break;
        }
    };
    if(profile) { launch(2); launch(3); ck(cudaDeviceSynchronize()); return; }
    const std::vector<const char*> names{"direct","A","B","C"};
    for(int p=0;p<4;++p) {
        std::fill(out.begin(),out.end(),-12345.f); c.load(out);
        launch(p);
        tail<<<1,Threads>>>(a.p+count,b.p+count,c.p+count,extra);
        c.read(out);
        for(size_t i=0;i<x.size();++i) require(out[i]==x[i]+y[i],"Add mismatch");
        require(out.back()==-12345.f,"Tail sentinel overwritten");
        std::fprintf(checks,"add,%d,%s,%zu,0,0\n",tiles,names[p],x.size());
    }
    measure("add",tiles,names,seed,launch);
    unsigned* counter;
    ck(cudaMalloc(&counter,Blocks*sizeof(unsigned)));
    std::mt19937 rng(seed+tiles);
    for(int round=0;round<25;++round) {
        int first=rng()%2;
        for(int i=0;i<2;++i) {
            bool piped=bool(first^i);
            if(piped) staged<2,true,true><<<Blocks,Threads>>>((float4*)a.p,(float4*)b.p,(float4*)c.p,tiles,counter);
            else staged<2,false,true><<<Blocks,Threads>>>((float4*)a.p,(float4*)b.p,(float4*)c.p,tiles,counter);
            std::vector<unsigned> ticks(Blocks);
            ck(cudaMemcpy(ticks.data(),counter,Blocks*sizeof(unsigned),cudaMemcpyDeviceToHost));
            std::sort(ticks.begin(),ticks.end());
            std::fprintf(stderr,"wait,%d,%u,%d,%s,%.6f\n",tiles,seed,round,piped?"C":"B",
                         (ticks[Blocks/2-1]+double(ticks[Blocks/2]))/(2*tiles));
        }
    }
    ck(cudaFree(counter));
}

void run_soft(int n,unsigned seed,FILE* checks) {
    std::vector<float> x(256*Width,10000.f),out(x.size());
    for(int r=0;r<256;++r) for(int j=0;j<n;++j) {
        int v=(j*17+r*11)%127;
        x[r*Width+j]=r%3==0 ? -1.f-v : r%3==1 ? -7.f : float(v-63)*2;
    }
    Buffer a(x.size()),b(x.size()); a.load(x);
    const std::vector<const char*> names{"generic","dispatch"};
    auto launch=[&](int p) {select_soft(p!=0,n)(a.p,b.p,n);};
    for(int p=0;p<2;++p) {
        std::fill(out.begin(),out.end(),-12345.f); b.load(out); launch(p); b.read(out);
        double err=0, normalization=0;
        for(int r=0;r<256;++r) {
            const float* row=x.data()+r*Width;
            double mx=*std::max_element(row,row+n),sum=0,row_sum=0;
            for(int j=0;j<n;++j) sum+=std::exp(row[j]-mx);
            for(int j=0;j<n;++j) {
                double ref=std::exp(row[j]-mx)/sum,actual=out[r*Width+j];
                require(std::abs(actual-ref)<=1e-7+1e-5*ref,"Softmax mismatch");
                err=std::max(err,std::abs(actual-ref)); row_sum+=actual;
            }
            normalization=std::max(normalization,std::abs(1-row_sum));
            for(int j=n;j<Width;++j) require(out[r*Width+j]==-12345.f,"Softmax tail changed");
        }
        require(normalization<=1e-5,"Softmax row sum mismatch");
        std::fprintf(checks,"softmax,%d,%s,%d,%.9g,%.9g\n",n,names[p],256*n,err,normalization);
    }
    measure("softmax",n,names,seed,launch);
}

int main(int argc,char** argv) {
    if(argc==2 && std::string(argv[1])=="profile") {run_add(32,0,nullptr,true);return 0;}
    bool sweep=argc==4 && std::string(argv[3])=="tile-sweep";
    if(argc!=3 && !sweep) return 2;
    unsigned seed=std::stoul(argv[1]);
    FILE* checks=std::fopen(argv[2],"w");
    require(checks!=nullptr,"Cannot open check results");
    std::fprintf(checks,"op,shape,variant,valid_elements,max_abs_error,max_row_sum_error\n");
    std::puts("op,shape,seed,round,variant,us");
    if(sweep) {
        for(int tiles : {32,64,128,256}) run_add(tiles,seed,checks,false);
        std::fclose(checks);
        return 0;
    }
    for(int t:{1,2,32}) run_add(t,seed,checks,false);
    for(int n:{127,128,255,256}) run_soft(n,seed,checks);
    // Time the actual selector on the host, including identical loop/index/call overhead.
    volatile int widths[]={127,128,255,256};
    SoftFn volatile chosen;
    for(int round=0;round<25;++round) for(int k=0;k<2;++k) {
        int p=(k+round)%2;
        auto start=std::chrono::steady_clock::now();
        for(int i=0;i<1000000;++i) chosen=select_soft(p!=0,widths[i%4]);
        auto duration=std::chrono::steady_clock::now()-start;
        double ns=std::chrono::duration<double,std::nano>(duration).count()/1000000;
        std::printf("host,0,%u,%d,%s,%.9f\n",seed,round,p?"dispatch":"generic",ns/1000);
    }
    std::fclose(checks);
}
