#define main prior_layout_benchmark
#include "../bench.cpp"
#undef main
#include <numeric>
#include <fstream>
#include <cstring>
#include <stdexcept>
extern "C" void make_weight(int,void*,uint8_t*,uint8_t*,uint8_t*,uint8_t*,int,int);
extern "C" void read_panel(bool,void*,uint8_t*,uint8_t*,int,int,int);
extern "C" void postprocess(bool,void*,uint8_t*,uint8_t*,uint8_t*);
namespace {
aclrtStream stream;
using Vec=std::vector<float>;
void fail(const char* message) {throw std::runtime_error(message);}
void sync() {check(aclrtSynchronizeStream(stream));}
struct Events {
    aclrtEvent a,b;
    Events(){check(aclrtCreateEvent(&a));check(aclrtCreateEvent(&b));}
    ~Events(){aclrtDestroyEvent(a);aclrtDestroyEvent(b);}
    template<class F> double measure(int batch,F fn){
        check(aclrtRecordEvent(a,stream));
        for(int i=0;i<batch;++i) fn(i);
        check(aclrtRecordEvent(b,stream));sync();
        float ms;check(aclrtEventElapsedTime(&ms,a,b));return 1000.*ms/batch;
    }
};
void poison(Buffer& buf){check(aclrtMemset(buf.p,buf.bytes,165,buf.bytes));}
void verify(Buffer& buf,const Vec& ref){
    size_t n=ref.size()*4;
    if(buf.bytes!=n+256) fail("guard size");
    Vec got(ref.size()+64);
    check(aclrtMemcpy(got.data(),buf.bytes,buf.p,buf.bytes,ACL_MEMCPY_DEVICE_TO_HOST));
    if(std::memcmp(got.data(),ref.data(),n)) fail("value mismatch");
    auto tail=reinterpret_cast<const unsigned char*>(got.data()+ref.size());
    if(!std::all_of(tail,tail+256,[](auto b){return b==165;})) fail("guard overwritten");
}
void transfer(uint8_t* dst,const Vec& src) {
    check(aclrtMemcpy(dst,src.size()*4,src.data(),src.size()*4,ACL_MEMCPY_HOST_TO_DEVICE));
}
void fill(Vec& v,std::mt19937& gen){for(float& x:v)x=(int(gen()%31)-15)/16.f;}
Vec product(const Vec& x,const Vec& w,int k) {
    Vec out(M*N);
    for(int i=0;i<M;++i)for(int r=0;r<k;++r)for(int j=0;j<N;++j)
        out[i*N+j]+=x[i*k+r]*w[r*N+j]; // exact dyadic sums within FP32 precision
    return out;
}
Vec pack_reference(const Vec& w,int k,int n) {
    Vec result(w.size());
    for(int c=0;c<n;c+=8)for(int r=0;r<k;++r)
        std::copy_n(&w[r*n+c],8,&result[(c/8*k+r)*8]);
    return result;
}
struct Matmul {
    using T=AscendC::tiling::TCubeTiling;
    Buffer nd{sizeof(T)},nz{sizeof(T)},ws;
    static auto platform(){
        auto p=platform_ascendc::PlatformAscendCManager::GetInstance("Ascend910B3");
        if(!p) fail("no platform");
        return p;
    }
    Matmul(int k):ws(platform()->GetLibApiWorkSpaceSize()){
        auto a=make_tiling(*platform(),k,false),b=make_tiling(*platform(),k,true);
        require_matched(a,b);nd.load(&a);nz.load(&b);
    }
    void run(bool packed,uint8_t* x,uint8_t* w,uint8_t* y,int k){
        layout_product(packed,stream,x,w,y,k,ws.p,packed?nz.p:nd.p);
    }
};
struct Graph {
    int k,n,weights,outputs;
    bool panel;
    Buffer u,v,x,nd,nz,out;
    Vec hx;
    Matmul mm;
    Graph(int rows):k(rows),n(rows==8192?4096:N),weights(k*n),
        outputs(rows==8192?weights/32:M*N),panel(rows==8192),
        u(16ull*weights),v(16ull*weights),x(panel?4:M*k*4),nd(weights*4+256),
        nz(weights*4+256),out(outputs*4+256),hx(panel?1:M*k),mm(panel?16:k) {
        std::mt19937 data(323+k);Vec slot(weights);
        for(auto buf:{&u,&v})for(int s=0;s<4;++s) {
            fill(slot,data);transfer(buf->p+size_t(s)*weights*4,slot);
        }
        fill(hx,data);x.load(hx.data());
    }
    void producer(int mode,int slot) {
        size_t off=size_t(slot)*weights*4;
        make_weight(mode,stream,u.p+off,v.p+off,nd.p,nz.p,k,n);
    }
    void convert(){make_weight(3,stream,nd.p,nd.p,nd.p,nz.p,k,n);}
    void consume(bool z,int s){
        auto w=z?nz.p:nd.p;
        if(panel) read_panel(z,stream,w,out.p,k,n,s*7%32);
        else mm.run(z,x.p,w,out.p,k);
    }
    void run(int p,int ret,int s){
        producer(p==2?1+ret:0,s);
        if(p==1)convert();
        consume(p!=0,s);
    }
    void validate(int chosen=-1,int contract=-1){
        for(int s=0;s<4;++s){
            Vec w(weights),vslot(weights); size_t bytes=size_t(weights)*4;
            check(aclrtMemcpy(w.data(),bytes,u.p+s*bytes,bytes,ACL_MEMCPY_DEVICE_TO_HOST));
            check(aclrtMemcpy(vslot.data(),bytes,v.p+s*bytes,bytes,ACL_MEMCPY_DEVICE_TO_HOST));
            for(int i=0;i<weights;++i)w[i]+=vslot[i];
            Vec packed=pack_reference(w,k,n),ref;
            if(panel){
                ref.reserve(outputs);
                for(int c=(s*7%32)*8;c<n;c+=256)for(int r=0;r<k;++r)
                    ref.insert(ref.end(),&w[r*n+c],&w[r*n+c]+8);
            }else ref=product(hx,w,k);
            for(int ret:{0,1})for(int p:{0,1,2}){
                if((chosen>=0 && p!=chosen)||(contract>=0 && ret!=contract))continue;
                poison(nd);poison(nz);poison(out);run(p,ret,s);sync();
                if(p!=2||ret)verify(nd,w);
                if(p!=0)verify(nz,packed);
                verify(out,ref);
                std::fprintf(stderr,"GRAPH_PASS,%d,%d,%d,%c\n",k,ret,s,'A'+p);
            }
        }
    }
    void time(unsigned seed){
        validate();
        Events events; std::mt19937 rng(seed+k);
        const char* names[]={"produce_nd","produce_nz","produce_both","convert","read_nd","read_nz"};
        std::vector<int> ids(12);std::iota(ids.begin(),ids.end(),0);
        auto launch=[&](int id,int s){
            if(id<6)run(id%3,id/3,s);
            else if(id<9)producer(id-6,s);
            else if(id==9)convert();
            else consume(id==11,s);
        };
        for(int id:ids)for(int i=0;i<12;++i)launch(id,i%4);
        sync();
        for(int round=0;round<25;++round){
            std::shuffle(ids.begin(),ids.end(),rng);
            for(int id:ids){
                double us=events.measure(16,[&](int i){launch(id,(round+i)%4);});
                std::string label=id<6?std::string(1,'A'+id%3):names[id-6];
                std::printf("%s,%u,%d,%d,%d,%s,%.8f\n",id<6?"graph":"component",
                    seed,k,id<6?id/3:0,round,label.c_str(),us);
            }
        }
    }
};
void reuse(int k,unsigned seed){
    constexpr int count=256;
    int stride=M*k,width=M*N;
    std::mt19937 data(323),rng(seed+k);
    Vec base(stride),w(k*N),inputs(size_t(count)*stride),expected(size_t(count)*width);
    fill(base,data);fill(w,data);
    Vec ref=product(base,w,k);
    for(int i=0;i<count;++i)for(int r=0;r<M;++r){
        std::copy_n(&base[(r+i)%M*k],k,&inputs[(size_t(i)*M+r)*k]);
        std::copy_n(&ref[(r+i)%M*N],N,&expected[(size_t(i)*M+r)*N]);
    }
    Buffer x(inputs.size()*4),nd(w.size()*4),nz(w.size()*4+256),out(expected.size()*4+256);
    Matmul mm(k); x.load(inputs.data());nd.load(w.data());poison(nz);
    auto convert=[&]{make_weight(3,stream,nd.p,nd.p,nd.p,nz.p,k,N);};
    convert();sync();verify(nz,pack_reference(w,k,N));
    auto seq=[&](int p,int r){
        if(p==1)convert();
        for(int i=0;i<r;++i)mm.run(p!=0,x.p+i*stride*4,p?nz.p:nd.p,out.p+i*width*4,k);
    };
    for(int p:{0,1,2}){
        poison(out);seq(p,count);sync();verify(out,expected);
        std::fprintf(stderr,"REUSE_PASS,%d,%c,%d\n",k,'A'+p,count);
    }
    std::vector<int> counts=k==512?std::vector<int>{1,2,4,8,16,32,64,96,112,128,160,256}:
                                   std::vector<int>{1,4,16,128,256};
    Events events;
    for(int round=0;round<25;++round){
        std::shuffle(counts.begin(),counts.end(),rng);
        for(int r:counts){
            std::array<int,3> paths{0,1,2};std::shuffle(paths.begin(),paths.end(),rng);
            for(int p:paths)std::printf("reuse,%u,%d,%d,%d,%c,%.8f\n",seed,k,r,round,'A'+p,
                                      events.measure(1,[&](int){seq(p,r);}));
        }
    }
}
void post(int k,unsigned seed){
    std::mt19937 gen(323),rng(seed+k);
    Vec x(M*k),w(k*N),b(N);fill(x,gen);fill(w,gen);fill(b,gen);
    Vec refT=product(x,w,k),refY=refT;
    for(int i=0;i<M*N;++i)refY[i]=std::max(0.f,refY[i]+b[i%N]);
    Buffer dx(x.size()*4),dw(w.size()*4),db(N*4),t(M*N*4+256),y(M*N*4+256);
    dx.load(x.data());dw.load(w.data());db.load(b.data());
    Matmul mm(k);
    auto run=[&](int p){
        if(p<2)mm.run(false,dx.p,dw.p,t.p,k);
        postprocess(p%2,stream,t.p,db.p,y.p);
    };
    for(int p:{0,1}){poison(t);poison(y);run(p);sync();verify(t,refT);verify(y,refY);
        std::fprintf(stderr,"POST_PASS,%d,%d\n",k,p);}
    Events events;std::array<int,4> paths{0,1,2,3};
    for(int p:paths)for(int i=0;i<12;++i)run(p);
    sync();
    for(int r=0;r<25;++r){
        std::shuffle(paths.begin(),paths.end(),rng);
        for(int p:paths)std::printf("%s,%u,%d,0,%d,%s,%.8f\n",p<2?"post_graph":"post_only",
            seed,k,r,p%2?"16x64":"8x512",events.measure(16,[&](int){run(p);}));
    }
}
}
int main(int argc,char** argv){
    if(argc<2)return 1;
    check(aclInit(nullptr));check(aclrtSetDevice(0));check(aclrtCreateStream(&stream));
    std::puts("test,seed,size,contract_or_r,round,path,device_us");
    std::string mode=argv[1];
    if(mode=="replay"){
        if(argc!=3)return 1;
        std::ifstream plans(argv[2]);int k,r,count=0;char path;
        while(plans>>k>>r>>path){Graph g(k);g.validate(path-'A',r);++count;}
        if(count!=6)fail("incomplete plans");
    }else{
        unsigned seed=std::stoul(mode);
        for(int k:{16,512,8192}){Graph g(k);g.time(seed);}
        for(int k:{16,512}){reuse(k,seed-100);post(k,seed);}
    }
    check(aclrtDestroyStream(stream));check(aclrtResetDevice(0));check(aclFinalize());
}

