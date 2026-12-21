#define main prior_nz_benchmark_main
#include "../nz/bench.cu"
#undef main
#include <chrono>
#include <fstream>
#include <string>

constexpr int Slots=4;
enum Path { AllND, Separate, Direct };
enum Output { Internal, ReturnND };

template<bool WriteND,bool WriteNZ>
__global__ void produce(const float* u,const float* v,float* nd,float* nz,int k,int n) {
    __shared__ float tile[32][33];
    int x=threadIdx.x,y=threadIdx.y, r0=32*blockIdx.y,c0=32*blockIdx.x;
    #pragma unroll
    for(int q=0;q<32;q+=8) {
        int r=y+q,idx=(r0+r)*n+c0+x;
        if(r0+r<k) {
            float value=u[idx]+v[idx];
            if constexpr(WriteND) nd[idx]=value;
            if constexpr(WriteNZ) tile[r][x]=value;
        }
    }
    if constexpr(WriteNZ) {
        __syncthreads();
        #pragma unroll
        for(int q=0;q<4;++q) {
            int r=y/4*16+q*4+x/8,c=y%4*8+x%8;
            if(r0+r<k) nz[nz_offset(r0+r,c0+c,k)]=tile[r][c];
        }
    }
}
void upload(float* p,const std::vector<float>& v) {
    ck(cudaMemcpy(p,v.data(),v.size()*4,cudaMemcpyHostToDevice));
}
std::vector<float> reference_mm(const std::vector<float>& x,const std::vector<float>& w,int k) {
    std::vector<float> v(M*N);
    for(int i=0;i<M;++i)for(int j=0;j<N;++j){
        double s=0;for(int r=0;r<k;++r)s+=double(x[i*k+r])*w[r*N+j];v[i*N+j]=float(s);
    }
    return v;
}
void multiply(bool nz,const float* x,const float* w,float* out,int k) {
    dim3 grid(N/16,M/16),block(16,16);
    if(nz) mm<true><<<grid,block>>>(x,w,out,k);
    else mm<false><<<grid,block>>>(x,w,out,k);
}
struct Events {
    cudaEvent_t a,b;
    Events(){ck(cudaEventCreate(&a));ck(cudaEventCreate(&b));}
    ~Events(){cudaEventDestroy(a);cudaEventDestroy(b);}
    template<class F> double time(F launch,int batch) {
        ck(cudaEventRecord(a));
        for(int i=0;i<batch;++i)launch(i);
        ck(cudaEventRecord(b));ck(cudaEventSynchronize(b));
        float ms;ck(cudaEventElapsedTime(&ms,a,b));return ms*1000./batch;
    }
};
struct Graph {
    const bool panel;
    const int k,n,count,outputs;
    Buffer u,v,x,nd,nz,out;
    std::vector<float> hx;
    Graph(bool panel,int k):panel(panel),k(k),n(panel?Cols:N),count(k*n),
        outputs(panel?Rows*Cols/Period:M*N),u(size_t(Slots)*count),v(size_t(Slots)*count),
        x(panel?1:M*k),nd(count+64),nz(count+64),out(outputs+64),hx(panel?1:M*k) {
        // The GEMM data generator and iteration order match the Ascend producer.
        std::mt19937 rng(323+k);std::vector<float> host(count);
        for(auto* arr:{&u,&v})for(int s=0;s<Slots;++s){
            for(auto& f:host)f=(int(rng()%31)-15)/16.f;upload(arr->p+size_t(s)*count,host);
        }
        for(auto& f:hx)f=(int(rng()%31)-15)/16.f;upload(x.p,hx);
    }
    void producer(Path p,Output output,int slot) {
        auto up=u.p+size_t(slot)*count,vp=v.p+size_t(slot)*count;
        dim3 grid(n/32,(k+31)/32),block(32,8);
        if(p!=Direct) produce<true,false><<<grid,block>>>(up,vp,nd.p,nz.p,k,n);
        else if(output==ReturnND) produce<true,true><<<grid,block>>>(up,vp,nd.p,nz.p,k,n);
        else produce<false,true><<<grid,block>>>(up,vp,nd.p,nz.p,k,n);
    }
    void consumer(bool packed,int slot) {
        const float* w=packed?nz.p:nd.p;
        if(panel) {
            if(packed)gather<true,true><<<outputs/256,256>>>(w,out.p,(slot*7)%Period);
            else gather<false,true><<<outputs/256,256>>>(w,out.p,(slot*7)%Period);
        } else multiply(packed,x.p,w,out.p,k);
    }
    void run(Path p,Output ret,int slot) {
        producer(p,ret,slot);if(p==Separate)pack(nd.p,nz.p,k,n);consumer(p!=AllND,slot);
    }
    void check_path(Path p,Output ret,int slot) {
        std::vector<float> w(count),vhost(count),packed(count);
        ck(cudaMemcpy(w.data(),u.p+size_t(slot)*count,count*4,cudaMemcpyDeviceToHost));
        ck(cudaMemcpy(vhost.data(),v.p+size_t(slot)*count,count*4,cudaMemcpyDeviceToHost));
        for(int i=0;i<count;++i)w[i]+=vhost[i];
        for(int j=0;j<n;j+=8)for(int i=0;i<k;++i)
            std::copy_n(&w[i*n+j],8,&packed[(j/8*k+i)*8]);
        std::vector<float> expected;
        if(panel) {
            expected.reserve(outputs);
            for(int c=(slot*7%Period)*8;c<n;c+=Period*8)
                for(int r=0;r<k;++r)expected.insert(expected.end(),&w[r*n+c],&w[r*n+c]+8);
        } else expected=reference_mm(hx,w,k);
        sentinel(nd,count);sentinel(nz,count);sentinel(out,outputs);
        run(p,ret,slot);
        if(p!=Direct||ret==ReturnND)verify("weight_nd",w,nd,slot);
        if(p!=AllND)verify("weight_nz",packed,nz,slot);
        verify("consumer",expected,out,slot);
        std::fprintf(stderr,"GRAPH_PASS,%d,%d,%d,%c\n",k,int(ret),slot,'A'+p);
    }
    void measure(unsigned seed) {
        Events events;std::mt19937 rng(seed+k);
        for(int ret:{0,1})for(int path:{0,1,2}){
            for(int slot=0;slot<Slots;++slot)check_path(Path(path),Output(ret),slot);
            for(int i=0;i<12;++i)run(Path(path),Output(ret),i%Slots);
        }
        ck(cudaDeviceSynchronize());
        // Separate component timings. Each full chain is measured independently.
        std::vector<int> order(12);std::iota(order.begin(),order.end(),0);
        const char* components[]={"produce_nd","produce_nz","produce_both","convert","read_nd","read_nz"};
        for(int round=0;round<Rounds;++round) {
            std::shuffle(order.begin(),order.end(),rng);
            for(int id:order){
                int ret=id/3,path=id%3;
                auto launch=[&](int i){
                    int s=(round+i)%Slots;
                    if(id<6)run(Path(path),Output(ret),s);
                    else switch(id-6){
                        case 0:producer(AllND,Internal,s);break;
                        case 1:producer(Direct,Internal,s);break;
                        case 2:producer(Direct,ReturnND,s);break;
                        case 3:pack(nd.p,nz.p,k,n);break;
                        case 4:consumer(false,s);break;
                        case 5:consumer(true,s);break;
                    }
                };
                double t=events.time(launch,16);
                if(id<6)std::printf("graph,%u,%d,%d,%d,%c,%.8f\n",seed,k,ret,round,'A'+path,t);
                else std::printf("component,%u,%d,0,%d,%s,%.8f\n",seed,k,round,components[id-6],t);
            }
        }
    }
};

void reuse(int k,unsigned seed,bool dense=false) {
    constexpr int count=256;
    int stride=M*k, width=M*N;
    std::vector<float> base(stride),w(k*N),inputs(count*stride);
    std::mt19937 data(323),rng(seed+k);
    for(auto* value:{&base,&w}) for(float& f:*value)f=(int(data()%31)-15)/16.f;
    auto ref=reference_mm(base,w,k);
    for(int i=0;i<count;++i)for(int r=0;r<M;++r)
        std::copy_n(&base[(r+i)%M*k],k,&inputs[i*stride+r*k]);
    Buffer x(inputs.size()),nd(w.size()),nz(w.size()+64),out(size_t(count)*width+64);
    upload(x.p,inputs);upload(nd.p,w);sentinel(nz,w.size());pack(nd.p,nz.p,k,N);
    std::vector<float> packed(w.size());
    for(int c=0;c<N;c+=8)for(int r=0;r<k;++r)
        std::copy_n(&w[r*N+c],8,&packed[(c/8*k+r)*8]);
    verify("reuse_weight",packed,nz,k);
    auto seq=[&](int path,int r){
        if(path==1)pack(nd.p,nz.p,k,N);
        for(int i=0;i<r;++i)multiply(path!=0,x.p+i*stride,path? nz.p:nd.p,out.p+i*width,k);
    };
    std::vector<float> expected(size_t(count)*width);
    for(int i=0;i<count;++i)for(int r=0;r<M;++r)
        std::copy_n(&ref[(r+i)%M*N],N,&expected[i*width+r*N]);
    for(int p:{0,1,2}){
        sentinel(out,expected.size());seq(p,count);verify("reuse_all_outputs",expected,out,k);
        std::fprintf(stderr,"REUSE_PASS,%d,%c,%d\n",k,'A'+p,count);
    }
    std::vector<int> counts=k==512?std::vector<int>{1,32,64,96,112,128,160,256}:
                                    std::vector<int>{1,128,256};
    if(dense) counts={1,4,8,16,32,48,64,80,96,112,128,160,256};
    Events events;
    for(int round=0;round<Rounds;++round){
        std::shuffle(counts.begin(),counts.end(),rng);
        for(int r:counts){
            std::array<int,3> paths{0,1,2};std::shuffle(paths.begin(),paths.end(),rng);
            for(int p:paths){
                auto elapsed=events.time([&](int){seq(p,r);},1);
                std::printf("reuse,%u,%d,%d,%d,%c,%.8f\n",seed,k,r,round,'A'+p,elapsed);
            }
        }
    }
}
int main(int argc,char** argv) {
    if(argc<2)return 1;
    std::puts("test,seed,size,contract_or_r,round,path,device_us");
    std::string mode=argv[1];
    if(mode=="dense" && argc==3){reuse(16,std::stoul(argv[2]),true);return 0;}
    if(mode=="replay") {
        if(argc!=3)return 1;
        std::ifstream src(argv[2]);int k,ret;char path;int num=0;
        while(src>>k>>ret>>path){
            Graph g(k==Rows,k);
            for(int slot=0;slot<Slots;++slot)g.check_path(Path(path-'A'),Output(ret),slot);
            ++num;
        }
        return num==6?0:1;
    }
    if(mode=="trace"){
        for(int k:{16,512,Rows}){
            Graph g(k==Rows,k);
            ck(cudaProfilerStart());
            for(int ret:{0,1})for(int p:{0,1,2})g.run(Path(p),Output(ret),0);
            ck(cudaDeviceSynchronize());ck(cudaProfilerStop());
        }return 0;
    }
    unsigned seed=std::stoul(mode);
    for(int k:{16,512,Rows}){Graph g(k==Rows,k);g.measure(seed);}
    for(int k:{16,512})reuse(k,seed-100);
}
