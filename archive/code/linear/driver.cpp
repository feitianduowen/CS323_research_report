#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <random>
#include <string>
#include <vector>

using Vec = std::vector<float>;
using Kernel = void(int,int,int,const float*,const float*,const float*,float*,float*,float*);
extern "C" { Kernel A,B,C,D,C2,D2; }
constexpr std::array<Kernel*,6> kernels{A,B,C,D,C2,D2};
constexpr std::array<const char*,6> names{"A","B","C","D","C2","D2"};
struct Shape { int m,k,n; };
struct Inputs {
    Shape s;
    Vec x,w,b,t,u,y;
    Inputs(Shape s, unsigned seed): s(s), x(s.m*s.k), w(s.k*s.n), b(s.n),
        t(s.m*s.n), u(t.size()), y(t.size()) {
        std::mt19937 rng(seed);
        for (auto v : {&x,&w,&b})
            for (auto &f : *v) f = (int(rng()%20001)-10000)*0.0001f;
    }
    void call(int g) {
        kernels[g](s.m,s.k,s.n,x.data(),w.data(),b.data(),t.data(),u.data(),y.data());
    }
};

void validate(Inputs &in, const char* sample) {
    auto [m,k,n]=in.s;
    Vec baseline, tbase;
    std::vector<double> ref(m*n),prod(m*n),scale(m*n);
    for(int i=0;i<m;++i) for(int j=0;j<n;++j) {
        int o=i*n+j;
        for(int z=0;z<k;++z) {
            double term=double(in.x[i*k+z])*in.w[z*n+j];
            prod[o]+=term; scale[o]+=std::abs(term);
        }
        ref[o]=std::max(0.,prod[o]+in.b[j]);
    }
    for(int g=0;g<6;++g) {
        std::fill(in.y.begin(),in.y.end(),NAN);
        std::fill(in.t.begin(),in.t.end(),NAN);
        in.call(g);
        if(g==0) { baseline=in.y; tbase=in.t; }
        double worst=0,tworst=0; int index=0,signs=0;
        for(int o=0;o<m*n;++o) {
            double err=std::abs(in.y[o]-ref[o]);
            double tolerance=1e-6+2.*(k+1)*std::ldexp(1.,-24)*(scale[o]+std::abs(in.b[o%n]));
            if(err>worst) { worst=err; index=o; }
            signs+=(in.y[o]>0)!=(ref[o]>0);
            bool exact=std::string(sample)!="random";
            if(!std::isfinite(in.y[o]) || err>(exact?0.:tolerance) ||
               std::memcmp(&in.y[o],&baseline[o],sizeof(float))) std::abort();
            if(g>=4) {
                double terr=std::abs(in.t[o]-prod[o]);
                tworst=std::max(tworst,terr);
                if(!std::isfinite(in.t[o]) || terr>(exact?0.:tolerance) ||
                   std::memcmp(&in.t[o],&tbase[o],sizeof(float))) std::abort();
            }
        }
        std::printf("check,%s,%d,%d,%d,%s,%.9g,%d,%d,%.9g\n",sample,m,k,n,names[g],worst,index,signs,tworst);
    }
}

volatile float sink;
double measure(Inputs &in, int g, int repeats) {
    auto t=std::chrono::steady_clock::now();
    for(int i=0;i<repeats;++i) in.call(g);
    double dt=std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count();
    sink=in.y[in.y.size()/2];
    if(g>=4) sink=in.t[in.t.size()/2];
    return dt;
}

int main(int argc,char**argv) {
    bool quick=argc>1 && std::string(argv[1])=="check";
    for(auto sample: {"cancel","bias_once","negative","zero","columns"}) {
        Inputs in({1,2,3},0);
        in.x={-2,3}; std::fill(in.w.begin(),in.w.end(),1);
        in.b={0,0,0};
        std::string id(sample);
        if(id=="bias_once" || id=="zero") {in.x={0,0}; if(id=="bias_once") in.b={2,2,2};}
        if(id=="negative") in.x={-2,-3};
        if(id=="columns") in.b={-2,0,3};
        validate(in,sample);
    }
    for(Shape s: {Shape{1,1,1},{9,32,32},{8,33,32},{8,32,33},{11,37,1}}) {
        Inputs in(s,117); validate(in,"random");
    }
    for(Shape s: {Shape{256,16,512},{256,512,512},{1,512,512},{127,259,193}}) {
        Inputs in(s,117); validate(in,"random");
        if(quick) continue;
        std::vector<int> order={0,1,2,3};
        if(s.m==256) { order.push_back(4); order.push_back(5); }
        double fastest=1e10;
        for(auto g:order) {
            for(int i=0;i<5;++i) in.call(g);
            fastest=std::min(fastest,measure(in,g,3)/3);
        }
        int repeats=std::max(1,int(std::ceil(0.055/fastest)));
        std::mt19937 rng(711+s.m+s.k+s.n);
        for(int batch=0;batch<20;++batch) {
            std::shuffle(order.begin(),order.end(),rng);
            int position=0;
            for(auto g:order) {
                double seconds=measure(in,g,repeats);
                std::printf("time,%d,%d,%d,%d,%d,%s,%d,%.9f\n",
                    s.m,s.k,s.n,batch,position++,names[g],repeats,seconds);
            }
            std::fflush(stdout);
        }
        std::fprintf(stderr,"Completed %d x %d x %d\n",s.m,s.k,s.n);
    }
}
