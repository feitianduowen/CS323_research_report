// Share the verified tiling, device buffers and independent CPU pack reference.
#define main layout_original_main
#include "bench.cpp"
#undef main
#include <chrono>
extern "C" void produce_weight(int,void*,uint8_t*,uint8_t*,uint8_t*,int);

void verify_buffer(Buffer& dev,const std::vector<float>& expected) {
    std::vector<float> out(expected.size());
    check(aclrtMemcpy(out.data(),dev.bytes,dev.p,dev.bytes,ACL_MEMCPY_DEVICE_TO_HOST));
    auto bad=std::mismatch(out.begin(),out.end(),expected.begin());
    if(bad.first!=out.end()) {
        std::fprintf(stderr,"mismatch at %zu: %.8g vs %.8g\n",
                     size_t(bad.first-out.begin()),*bad.first,*bad.second);
        std::exit(4);
    }
}
void producer_graph(int k,unsigned seed,aclrtStream stream,bool trace) {
    constexpr int slots=4,repeats=16;
    const size_t weights=k*N;
    std::mt19937 gen(323+k),orderGen(seed+k);
    std::vector<float> u(slots*weights),v(slots*weights),x(M*k);
    for(auto* data:{&u,&v,&x})
        for(float& val:*data) val=(int(gen()%31)-15)/16.f;
    auto platform=platform_ascendc::PlatformAscendCManager::GetInstance("Ascend910B3");
    if(!platform) std::exit(3);
    auto nd=make_tiling(*platform,k,false),nz=make_tiling(*platform,k,true);
    require_matched(nd,nz);
    Buffer du(u.size()*4),dv(v.size()*4),dx(x.size()*4),tmp(weights*4),w(weights*4),
           out(M*N*4),ws(platform->GetLibApiWorkSpaceSize()),tn(sizeof(nd)),tz(sizeof(nz));
    du.load(u.data()); dv.load(v.data()); dx.load(x.data()); tn.load(&nd); tz.load(&nz);
    auto graph=[&](int p,int slot) {
        size_t offset=slot*weights*sizeof(float);
        produce_weight(p==2?2:0,stream,du.p+offset,dv.p+offset,p==1?tmp.p:w.p,k);
        if(p==1) produce_weight(1,stream,tmp.p,tmp.p,w.p,k);
        layout_product(p!=0,stream,dx.p,w.p,out.p,k,ws.p,p?tz.p:tn.p);
    };
    if(trace) {
        for(int p:{0,1,2}) graph(p,0);
        check(aclrtSynchronizeStream(stream)); return;
    }
    std::vector<float> refW(weights),packed(weights),refT(M*N);
    for(int slot=0;slot<slots;++slot) {
        for(size_t i=0;i<weights;++i) refW[i]=u[slot*weights+i]+v[slot*weights+i];
        pack(refW,packed,k);
        for(int i=0;i<M;++i) for(int j=0;j<N;++j) {
            double sum=0;
            for(int r=0;r<k;++r) sum+=double(x[i*k+r])*refW[r*N+j];
            refT[i*N+j]=float(sum);
        }
        for(int p:{0,1,2}) {
            for(auto* buf:{&tmp,&w,&out}) check(aclrtMemset(buf->p,buf->bytes,255,buf->bytes));
            graph(p,slot); check(aclrtSynchronizeStream(stream));
            if(p==1) verify_buffer(tmp,refW);
            verify_buffer(w,p==0?refW:packed); verify_buffer(out,refT);
            std::fprintf(stderr,"PASS,%d,%d,%c,%zu,%zu\n",k,slot,'A'+p,weights,refT.size());
        }
    }
    for(int p:{0,1,2}) for(int i=0;i<12;++i) graph(p,i%slots);
    check(aclrtSynchronizeStream(stream));
    aclrtEvent start,end; check(aclrtCreateEvent(&start)); check(aclrtCreateEvent(&end));
    std::array<int,3> order{0,1,2};
    for(int round=0;round<25;++round) {
        std::shuffle(order.begin(),order.end(),orderGen);
        for(int p:order) {
            auto begin=std::chrono::steady_clock::now();
            check(aclrtRecordEvent(start,stream));
            for(int i=0;i<repeats;++i) graph(p,(round+i)%slots);
            check(aclrtRecordEvent(end,stream)); check(aclrtSynchronizeStream(stream));
            double wall=std::chrono::duration<double,std::micro>(std::chrono::steady_clock::now()-begin).count();
            float ms; check(aclrtEventElapsedTime(&ms,start,end));
            std::printf("%u,%d,%d,%c,%.8f,%.8f\n",seed,k,round,'A'+p,1000.*ms/repeats,wall/repeats);
        }
    }
    check(aclrtDestroyEvent(start)); check(aclrtDestroyEvent(end));
}
int main(int argc,char** argv) {
    if(argc!=2) return 1;
    bool trace=std::string(argv[1])=="trace";
    check(aclInit(nullptr)); check(aclrtSetDevice(0));
    aclrtStream stream; check(aclrtCreateStream(&stream));
    std::puts("seed,k,round,variant,device_us,wall_us");
    for(int k:{16,512}) producer_graph(k,std::atoi(argv[1]),stream,trace);
    check(aclrtDestroyStream(stream)); check(aclrtResetDevice(0)); check(aclFinalize());
    return 0;
}
