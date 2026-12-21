#include <cuda_runtime.h>
#include <cuda_profiler_api.h>
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <numeric>
#include <random>
#include <vector>

constexpr int Rows=8192, Cols=4096, Period=32, M=256, N=512, Rounds=25;
void ck(cudaError_t status) {
    if(status!=cudaSuccess) { std::fprintf(stderr,"CUDA: %s\n",cudaGetErrorString(status)); std::exit(2); }
}
struct Buffer {
    float *p;
    explicit Buffer(size_t n){ ck(cudaMalloc(&p,n*sizeof(float))); }
    ~Buffer(){cudaFree(p);}
};
__host__ __device__ int nz_offset(int r,int c,int rows) {
    return ((c/8)*rows+r)*8+c%8;
}
template<bool NZ>
__device__ int offset(int r,int c,int rows,int cols) {
    if constexpr(NZ) return nz_offset(r,c,rows);
    return r*cols+c;
}

// ND -> [N/8,K/16,16,8]. Read rows coalesced, then write packed panel segments.
__global__ void pack_nz(const float* nd,float* nz,int rows,int cols) {
    __shared__ float tile[32][33];
    int x=threadIdx.x,y=threadIdx.y,r0=32*blockIdx.y,c0=32*blockIdx.x;
    for(int q=0;q<32;q+=8)
        if(r0+y+q<rows) tile[y+q][x]=nd[(r0+y+q)*cols+c0+x];
    __syncthreads();
    for(int q=0;q<4;++q) {
        int r=(y/4)*16+q*4+x/8, c=(y%4)*8+x%8;
        if(r0+r<rows) nz[nz_offset(r0+r,c0+c,rows)]=tile[r][c];
    }
}
void pack(const float* nd,float* nz,int rows,int cols) {
    pack_nz<<<dim3(cols/32,(rows+31)/32),dim3(32,8)>>>(nd,nz,rows,cols);
}

// Select eight full columns per 256 or sixteen full rows per 512.
// Consecutive lanes own consecutive FP32 output elements in both versions.
template<bool NZ,bool Columns>
__global__ void gather(const float* input,float* out,int phase) {
    int idx=blockIdx.x*blockDim.x+threadIdx.x;
    int r,c;
    if constexpr(Columns) {
        int panel=idx/(Rows*8);
        r=(idx/8)%Rows; c=(panel*Period+phase)*8+idx%8;
    } else {
        int compact_row=idx/Cols;
        r=(compact_row/16*Period+phase)*16+compact_row%16;
        c=idx%Cols;
    }
    out[idx]=input[offset<NZ>(r,c,Rows,Cols)];
}
template<bool NZ>
__global__ void mm(const float* x,const float* w,float* out,int k) {
    __shared__ float a[16][16],b[16][16];
    int i=threadIdx.y,j=threadIdx.x,r=blockIdx.y*16+i,c=blockIdx.x*16+j;
    float v=0;
    for(int h=0;h<k;h+=16) {
        a[i][j]=x[r*k+h+j];
        b[i][j]=w[offset<NZ>(h+i,c,k,N)];
        __syncthreads();
        #pragma unroll
        for(int t=0;t<16;++t) v=fmaf(a[i][t],b[t][j],v);
        __syncthreads();
    }
    out[r*N+c]=v;
}

void sentinel(Buffer& buf,size_t n){ck(cudaMemset(buf.p,0xa5,(n+64)*4));}
void verify(const char* name,const std::vector<float>& ref,Buffer& dev,int phase) {
    std::vector<float> got(ref.size()+64);
    ck(cudaMemcpy(got.data(),dev.p,got.size()*4,cudaMemcpyDeviceToHost));
    if(std::memcmp(ref.data(),got.data(),ref.size()*4)) {
        std::fprintf(stderr,"wrong output %s phase=%d\n",name,phase);std::exit(3);
    }
    const auto *tail=reinterpret_cast<unsigned char*>(got.data()+ref.size());
    if(!std::all_of(tail,tail+256,[](unsigned char c){return c==0xa5;})) std::exit(4);
    std::fprintf(stderr,"%s,%d,%zu,pass\n",name,phase,ref.size());
}
void init_matrix(std::vector<float>& w,Buffer& nd,Buffer& nz,int rows,int cols,std::mt19937& rng,bool exact) {
    for(auto& e:w) e=exact ? (int(rng()%31)-15)/16.f : float(rng()&0xffffff);
    ck(cudaMemcpy(nd.p,w.data(),w.size()*4,cudaMemcpyHostToDevice));
    sentinel(nz,w.size());pack(nd.p,nz.p,rows,cols);
    std::vector<float> expected(w.size());
    for(int panel=0;panel<cols/8;++panel)
        for(int rb=0;rb<rows/16;++rb)
            for(int i=0;i<16;++i)
                std::copy_n(&w[(16*rb+i)*cols+panel*8],8,
                            &expected[((panel*(rows/16)+rb)*16+i)*8]);
    verify("packed_weights",expected,nz,rows);
}

enum Mode { ND, NZ, PackUse, Pack };
const char* labels[]={"nd","nz","pack_use","pack"};

// Each timed sequence uses one matrix. Phase varies between requests, with
// exactly the same request sequence for each mode in a paired round.
template<class Use,class Convert>
void measure(const char* op,int size,int reuse,int batches,std::mt19937& rng,Use use,Convert convert) {
    std::vector<Mode> modes={ND,NZ,PackUse};
    if(reuse==1) modes.push_back(Pack);
    auto run=[&](Mode mode,int phase) {
        if(mode==Pack || mode==PackUse) convert();
        if(mode!=Pack) for(int j=0;j<reuse;++j) use(mode!=ND,(phase+j)%Period);
    };
    for(auto mode:modes) for(int i=0;i<3;++i) run(mode,i);
    ck(cudaDeviceSynchronize());
    cudaEvent_t a,b;ck(cudaEventCreate(&a));ck(cudaEventCreate(&b));
    for(int round=0;round<Rounds;++round) {
        int phase=int(rng()%Period);
        std::shuffle(modes.begin(),modes.end(),rng);
        for(auto mode:modes) {
            ck(cudaEventRecord(a));
            for(int batch=0;batch<batches;++batch) run(mode,(phase+batch*reuse)%Period);
            ck(cudaEventRecord(b));ck(cudaEventSynchronize(b));
            float ms;ck(cudaEventElapsedTime(&ms,a,b));
            std::printf("%s,%d,%d,%d,%d,%d,%s,%.6f\n",op,size,reuse,batches,round,phase,labels[mode],ms*1000./batches);
        }
    }
    ck(cudaEventDestroy(a));ck(cudaEventDestroy(b));
}
void panels(std::mt19937& order,bool profile,bool extended) {
    const int cells=Rows*Cols,count=cells/Period;
    Buffer nd(cells),nz(cells+64),out(count+64);
    std::vector<float> w(cells);
    std::mt19937 data(823);
    init_matrix(w,nd,nz,Rows,Cols,data,false);
    for(bool columns:{true,false}) {
        auto use=[&](bool packed,int phase) {
            const float* src=packed?nz.p:nd.p;
            if(columns) {
                if(packed) gather<true,true><<<count/256,256>>>(src,out.p,phase);
                else gather<false,true><<<count/256,256>>>(src,out.p,phase);
            } else {
                if(packed) gather<true,false><<<count/256,256>>>(src,out.p,phase);
                else gather<false,false><<<count/256,256>>>(src,out.p,phase);
            }
        };
        if(profile) {
            ck(cudaProfilerStart());for(bool z:{false,true}) use(z,7);
            ck(cudaDeviceSynchronize());ck(cudaProfilerStop());continue;
        }
        std::vector<float> expected(count);
        for(int phase=0;phase<Period;++phase) {
            int at=0;
            if(columns) {
                for(int c=phase*8;c<Cols;c+=Period*8)
                    for(int r=0;r<Rows;++r) {std::copy_n(&w[r*Cols+c],8,&expected[at]);at+=8;}
            } else {
                for(int r=phase*16;r<Rows;r+=Period*16) {
                    std::copy_n(&w[r*Cols],16*Cols,&expected[at]);at+=16*Cols;
                }
            }
            for(bool z:{false,true}) {
                sentinel(out,count);use(z,phase);
                verify(columns?(z?"col_nz":"col_nd"):(z?"row_nz":"row_nd"),expected,out,phase);
            }
        }
        std::vector<int> counts={1,4,16,64};
        if(columns) counts.insert(counts.end(),{128,160,192,256,512});
        if(extended) counts=columns ? std::vector<int>{} : std::vector<int>{256,512};
        for(int reuse:counts)
            measure(columns?"col":"row",Rows,reuse,reuse==1?8:2,order,use,[&]{pack(nd.p,nz.p,Rows,Cols);});
    }
}
void gemms(std::mt19937& order,bool profile,bool extended) {
    for(int k:{16,512}) {
        Buffer nd(k*N),nz(k*N+64),a(M*k),out(M*N+64);
        std::vector<float> w(k*N),x(M*k),ref(M*N);
        std::mt19937 rng(823);
        init_matrix(w,nd,nz,k,N,rng,true);
        for(auto& v:x)v=(int(rng()%31)-15)/16.f;
        ck(cudaMemcpy(a.p,x.data(),x.size()*4,cudaMemcpyHostToDevice));
        auto use=[&](bool z,int) {
            dim3 grid(N/16,M/16),block(16,16);
            if(z)mm<true><<<grid,block>>>(a.p,nz.p,out.p,k);
            else mm<false><<<grid,block>>>(a.p,nd.p,out.p,k);
        };
        if(profile) {
            ck(cudaProfilerStart());for(bool z:{false,true})use(z,0);
            ck(cudaDeviceSynchronize());ck(cudaProfilerStop());continue;
        }
        for(int i=0;i<M;++i)for(int j=0;j<N;++j) {
            double sum=0;
            for(int h=0;h<k;++h)sum+=double(x[i*k+h])*w[h*N+j];
            ref[i*N+j]=float(sum);
        }
        for(bool z:{false,true}) {sentinel(out,M*N);use(z,0);verify(z?"mm_nz":"mm_nd",ref,out,k);}
        const std::vector<int> counts=extended ? std::vector<int>{256,512} : std::vector<int>{1,4,16,64};
        for(int reuse:counts)
            measure("gemm",k,reuse,reuse==1?32:2,order,use,[&]{pack(nd.p,nz.p,k,N);});
    }
}
int main(int argc,char** argv) {
    bool extended=argc==3 && !std::strcmp(argv[2],"extend-reuse");
    if(argc!=2 && !extended)return 1;
    bool profile=!std::strcmp(argv[1],"profile");
    std::mt19937 order(std::strtoul(argv[1],nullptr,10));
    std::puts("case,size,reuse,batches,round,phase,variant,sequence_us");
    std::fprintf(stderr,"case,phase_or_k,words,status\n");
    panels(order,profile,extended);gemms(order,profile,extended);
}
