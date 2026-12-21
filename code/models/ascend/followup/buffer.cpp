#include <acl/acl.h>
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>
extern "C" void stream_add(bool,void*,uint8_t*,uint8_t*,uint8_t*,int);
void ok(aclError e){if(e!=ACL_SUCCESS){std::fprintf(stderr,"%d %s\n",e,aclGetRecentErrMsg());std::exit(2);}}
struct Device {
    uint8_t* p;
    size_t bytes;
    Device(const std::vector<float>& h):bytes(h.size()*4){void* ptr;ok(aclrtMalloc(&ptr,bytes,ACL_MEM_MALLOC_HUGE_FIRST));p=(uint8_t*)ptr;load(h);}
    void load(const std::vector<float>& h){ok(aclrtMemcpy(p,bytes,h.data(),bytes,ACL_MEMCPY_HOST_TO_DEVICE));}
    ~Device(){ok(aclrtFree(p));}
};
int main(int argc,char** argv){
    bool sweep=argc==3 && std::strcmp(argv[2],"tile-sweep")==0;
    if(argc!=2 && !sweep)return 1;
    int seed=std::atoi(argv[1]);std::mt19937 rng(seed);
    ok(aclInit(nullptr));ok(aclrtSetDevice(0));aclrtStream s;ok(aclrtCreateStream(&s));
    aclrtEvent a,b;ok(aclrtCreateEvent(&a));ok(aclrtCreateEvent(&b));
    std::puts("seed,tiles,round,mode,us");
    const std::array<int,4> counts=sweep ? std::array<int,4>{32,64,128,256} : std::array<int,4>{1,2,3,32};
    for(int tiles:counts){
        int n=256*tiles*512;
        std::vector<float>x(n),y(n),sentinel(n+64,-12345),got(sentinel);
        for(int i=0;i<n;++i){x[i]=int(rng()%255)-127;y[i]=int(rng()%255)-127;}
        Device dx(x),dy(y),dz(sentinel);
        auto run=[&](int p){stream_add(p==0,s,dx.p,dy.p,dz.p,tiles);};
        for(int p:{0,1}){
            dz.load(sentinel);run(p);ok(aclrtSynchronizeStream(s));
            ok(aclrtMemcpy(got.data(),dz.bytes,dz.p,dz.bytes,ACL_MEMCPY_DEVICE_TO_HOST));
            for(int i=0;i<n;++i)if(got[i]!=x[i]+y[i])return 4;
            if(!std::equal(got.begin()+n,got.end(),sentinel.begin()+n))return 5;
            std::fprintf(stderr,"PASS,%d,%d,%d\n",tiles,p,n);
            for(int i=0;i<12;++i)run(p);
        }
        ok(aclrtSynchronizeStream(s));std::array<int,2> paths{0,1};
        for(int round=0;round<25;++round){std::shuffle(paths.begin(),paths.end(),rng);
            for(int p:paths){ok(aclrtRecordEvent(a,s));for(int i=0;i<32;++i)run(p);
                ok(aclrtRecordEvent(b,s));ok(aclrtSynchronizeStream(s));float ms;
                ok(aclrtEventElapsedTime(&ms,a,b));std::printf("%d,%d,%d,%s,%.8f\n",seed,tiles,round,p?"queue":"full",1000.*ms/32);}}
    }
    ok(aclrtDestroyEvent(a));ok(aclrtDestroyEvent(b));ok(aclrtDestroyStream(s));ok(aclrtResetDevice(0));ok(aclFinalize());
}

