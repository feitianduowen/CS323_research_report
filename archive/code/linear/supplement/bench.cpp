#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <random>
#include <string>
#include <vector>

using Kernel = void(int,int,int,const float*,const float*,const float*,float*,float*,float*);
extern "C" { Kernel A,C,D,C2,D2,A_off,C_off; }
struct Variant { const char *name; Kernel *fn; bool dual; };
volatile float sink;

void benchmark(int k, unsigned order_seed, const std::vector<Variant>& groups) {
    constexpr int m=256, n=512;
    std::vector<float> x(m*k), w(k*n), b(n), t(m*n), u(m*n), y(m*n);
    std::mt19937 input(117);
    for (auto *v : {&x,&w,&b})
        for (float &f : *v) f = (int(input()%20001)-10000)*0.0001f;
    auto call = [&](Kernel *fn) { fn(m,k,n,x.data(),w.data(),b.data(),t.data(),u.data(),y.data()); };
    call(A);
    const auto ref_t=t, ref_y=y;
    double max_y_error=0, max_t_error=0;
    for (int i=0;i<m;++i) for (int j=0;j<n;++j) {
        int o=i*n+j;
        double prod=0, scale=0;
        for (int r=0;r<k;++r) {
            double term=double(x[i*k+r])*w[r*n+j];
            prod+=term;
            scale+=std::abs(term);
        }
        double bound=1e-6+2.*(k+1)*std::ldexp(1.,-24)*(scale+std::abs(b[j]));
        double dy=std::abs(ref_y[o]-std::max(0.,prod+b[j]));
        double dt=std::abs(ref_t[o]-prod);
        if (!(dy<=bound && dt<=bound)) std::abort();
        max_y_error=std::max(max_y_error,dy);
        max_t_error=std::max(max_t_error,dt);
    }
    auto elapsed = [&](Variant g, int repeats) {
        auto start=std::chrono::steady_clock::now();
        for(int i=0;i<repeats;++i) call(g.fn);
        double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
        sink=y[m*n/2];
        if (g.dual) sink=t[m*n/2];
        return sec;
    };
    double fastest=std::numeric_limits<double>::max();
    for (auto g : groups) {
        for (auto *v : {&y,&t,&u}) std::fill(v->begin(),v->end(),NAN);
        call(g.fn);
        if (std::memcmp(y.data(),ref_y.data(),y.size()*sizeof(float)) ||
            (g.dual && std::memcmp(t.data(),ref_t.data(),t.size()*sizeof(float)))) std::abort();
        std::printf("check,%d,%s,%.9g,%.9g\n",k,g.name,max_y_error,g.dual?max_t_error:0.);
        for(int i=0;i<5;++i) call(g.fn);
        fastest=std::min(fastest,elapsed(g,3)/3);
    }
    int repeats=std::max(1,int(std::ceil(0.055/fastest)));
    auto order=groups;
    std::mt19937 rng(order_seed+k);
    for(int batch=0;batch<20;++batch) {
        std::shuffle(order.begin(),order.end(),rng);
        for(size_t p=0;p<order.size();++p)
            std::printf("time,%d,%d,%zu,%s,%d,%.9f\n",k,batch,p,order[p].name,repeats,elapsed(order[p],repeats));
        std::fflush(stdout);
    }
}

int main(int argc,char **argv) {
    if(argc!=3) return 2;
    unsigned seed=std::stoul(argv[2]);
    std::string mode(argv[1]);
    if(mode=="dual") {
        for(int k : {16,512}) benchmark(k,seed,{{"C",C,false},{"D",D,false},{"C2",C2,true},{"D2",D2,true}});
    } else if(mode=="vector") {
        benchmark(512,seed,{{"A",A,false},{"C",C,false},{"A_off",A_off,false},{"C_off",C_off,false}});
    } else return 2;
}
