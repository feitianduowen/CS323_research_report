#include <cuda.h>
#include <cuda_runtime.h>
#include <cuda/barrier>
#include <cuda/ptx>
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <utility>
#include <vector>

using Barrier = cuda::barrier<cuda::thread_scope_block>;
namespace ptx = cuda::ptx;
constexpr int Groups = 16, Side = 8, Pack = 4, Words = Groups*Side*Side*Pack;
constexpr int Blocks = 512, M = 256, N = 512;
constexpr int Rounds = 25, Batch = 32;

void check(cudaError_t e) {
    if (e != cudaSuccess) { std::fprintf(stderr, "CUDA: %s\n", cudaGetErrorString(e)); std::exit(2); }
}
void driver(CUresult e) {
    if (e != CUDA_SUCCESS) { const char *s = nullptr; cuGetErrorString(e, &s);
        std::fprintf(stderr, "driver: %s\n", s); std::exit(2); }
}
CUtensorMap make_map(void *ptr, int width, int height, int tile_width, int tile_height,
                     CUtensorMapSwizzle mode, CUtensorMapDataType type) {
    CUtensorMap map{};
    cuuint64_t dims[] = {cuuint64_t(width), cuuint64_t(height)};
    cuuint64_t stride[] = {cuuint64_t(width)*4};
    cuuint32_t box[] = {cuuint32_t(tile_width),cuuint32_t(tile_height)}, elem[] = {1,1};
    driver(cuTensorMapEncodeTiled(&map, type, 2, ptr, dims, stride, box, elem,
        CU_TENSOR_MAP_INTERLEAVE_NONE, mode, CU_TENSOR_MAP_L2_PROMOTION_NONE,
        CU_TENSOR_MAP_FLOAT_OOB_FILL_NONE));
    return map;
}

__device__ void init_bar(Barrier& bar) {
    if (threadIdx.x == 0 && threadIdx.y == 0) {
        init(&bar, blockDim.x * blockDim.y);
        ptx::fence_proxy_async(ptx::space_shared);
    }
    __syncthreads();
}
__device__ void load_box(void *sm, const CUtensorMap *map, int x, int y, Barrier& bar) {
    const int32_t coord[2] = {x,y};
    ptx::cp_async_bulk_tensor(ptx::space_shared, ptx::space_global, sm, map, coord,
                              cuda::device::barrier_native_handle(bar));
}

// Each eight-lane group handles one 8x8 tile of four-word vectors.
// Two buffers make every pass visible to all consumers before swapping roles.
template<bool Swizzle, bool Transpose>
__global__ void tile_move(const __grid_constant__ CUtensorMap in,
                          const __grid_constant__ CUtensorMap out, int passes) {
    __shared__ alignas(1024) uint4 buffers[2][Groups * Side][Side];
    __shared__ Barrier bar;
    init_bar(bar);
    int y0 = blockIdx.x * Groups * Side;
    Barrier::arrival_token token;
    if (threadIdx.x == 0) {
        load_box(buffers[0], &in, 0, y0, bar);
        token = cuda::device::barrier_arrive_tx(bar, 1, Words * sizeof(unsigned));
    } else token = bar.arrive();
    bar.wait(std::move(token));
    int group_start = (threadIdx.x / Side) * Side;
    int lane = threadIdx.x % Side;
    for (int p = 0; p < passes; ++p) {
        auto src = buffers[p & 1];
        auto dst = buffers[(p + 1) & 1];
        #pragma unroll
        for (int r = 0; r < Side; ++r) {
            int dr = Transpose ? lane : r;
            int dc = Transpose ? r : lane;
            int in_col = Swizzle ? lane ^ r : lane;
            int out_col = Swizzle ? dc ^ dr : dc;
            dst[group_start + dr][out_col] = src[group_start + r][in_col];
        }
        ptx::fence_proxy_async(ptx::space_shared);
        __syncthreads();
    }
    if (threadIdx.x == 0) {
        const int32_t coord[2] = {0, y0};
        ptx::cp_async_bulk_tensor(ptx::space_global, ptx::space_shared, &out, coord,
                                  buffers[passes & 1]);
        ptx::cp_async_bulk_commit_group();
        ptx::cp_async_bulk_wait_group_read(ptx::n32_t<0>());
        bar.~Barrier();
    }
}

// Hopper 64 B swizzle toggles byte-address bits [5:4] with bits [8:7].
// With a 64-byte row, the 16-byte group changes every two rows.
template<bool Swizzle>
__device__ int gemm_index(int row, int col) {
    return row * 16 + (Swizzle ? (col ^ (((row >> 1) & 3) << 2)) : col);
}
template<bool Swizzle>
__global__ void gemm(const __grid_constant__ CUtensorMap x, const __grid_constant__ CUtensorMap w,
                     const float *bias, float *out, int k) {
    __shared__ alignas(1024) float a[256], b[256];
    __shared__ Barrier bar;
    init_bar(bar);
    int i = threadIdx.y, j = threadIdx.x;
    int row0 = blockIdx.y*16, col0 = blockIdx.x*16;
    float sum = 0.f;
    for (int base = 0; base < k; base += 16) {
        Barrier::arrival_token token;
        if (i == 0 && j == 0) {
            load_box(a, &x, base, row0, bar);
            load_box(b, &w, col0, base, bar);
            token = cuda::device::barrier_arrive_tx(bar, 1, 2 * 256 * sizeof(float));
        } else token = bar.arrive();
        bar.wait(std::move(token));
        #pragma unroll
        for (int r = 0; r < 16; ++r)
            sum = fmaf(a[gemm_index<Swizzle>(i,r)], b[gemm_index<Swizzle>(r,j)], sum);
        __syncthreads();
    }
    out[(row0+i)*N + col0+j] = fmaxf(sum + bias[col0+j],0.f);
    if (i==0 && j==0) bar.~Barrier();
}

template<class T>
struct Device {
    T *p;
    explicit Device(size_t size) { check(cudaMalloc(&p, size*sizeof(T))); }
    ~Device() { cudaFree(p); }
    void load(const std::vector<T>& v) { check(cudaMemcpy(p,v.data(),v.size()*sizeof(T),cudaMemcpyHostToDevice)); }
};
template<class T>
void validate(T *out, const std::vector<T>& ref, const char* op, int n, int mode) {
    std::vector<T> actual(ref.size()+64);
    check(cudaMemcpy(actual.data(), out, actual.size()*sizeof(T), cudaMemcpyDeviceToHost));
    if (std::memcmp(actual.data(),ref.data(),sizeof(T)*ref.size())) {
        auto bad = std::mismatch(ref.begin(),ref.end(),actual.begin());
        std::fprintf(stderr,"Mismatch %s %d %d index %zu\n",op,n,mode,size_t(bad.first-ref.begin()));
        std::exit(3);
    }
    auto tail = reinterpret_cast<unsigned char*>(actual.data()+ref.size());
    if (!std::all_of(tail,tail+64*sizeof(T),[](unsigned char x){return x==0xa5;})) std::exit(4);
    std::fprintf(stderr,"%s,%d,%d,%zu,pass\n",op,n,mode,ref.size());
}
template<class Launch>
void measure(const char* op, int size, std::mt19937& order, Launch launch) {
    for (int mode : {0,1}) for (int i=0; i<12; ++i) launch(mode);
    check(cudaDeviceSynchronize());
    cudaEvent_t start,end;
    check(cudaEventCreate(&start)); check(cudaEventCreate(&end));
    for (int round=0; round<Rounds; ++round) {
        std::array<int,2> modes{0,1};
        std::shuffle(modes.begin(),modes.end(),order);
        for (int mode : modes) {
            check(cudaEventRecord(start));
            for (int i=0; i<Batch; ++i) launch(mode);
            check(cudaEventRecord(end)); check(cudaEventSynchronize(end));
            float ms; check(cudaEventElapsedTime(&ms,start,end));
            std::printf("%s,%d,%d,%d,%.6f\n",op,size,round,mode,ms*1000./Batch);
        }
    }
    check(cudaEventDestroy(start)); check(cudaEventDestroy(end));
}

void moves(std::mt19937& order, bool profile) {
    size_t n = size_t(Blocks)*Words;
    std::vector<unsigned> input(n),ref(n);
    std::mt19937 data(323);
    for (auto& x:input) x=data();
    Device<unsigned> src(n),dst(n+64);
    src.load(input);
    CUtensorMap in[2], out[2];
    for(int s:{0,1}) {
        auto mode=s?CU_TENSOR_MAP_SWIZZLE_128B:CU_TENSOR_MAP_SWIZZLE_NONE;
        in[s]=make_map(src.p,32,Blocks*Groups*Side,32,Groups*Side,mode,CU_TENSOR_MAP_DATA_TYPE_UINT32);
        out[s]=make_map(dst.p,32,Blocks*Groups*Side,32,Groups*Side,mode,CU_TENSOR_MAP_DATA_TYPE_UINT32);
    }
    for (bool trans:{false,true}) for (int passes:{1,15}) {
        if (profile && passes!=1) continue;
        const char* name=trans?"transpose":"rowcopy";
        auto launch=[&](int s) {
            if (trans) {
                if(s) tile_move<true,true><<<Blocks,128>>>(in[s],out[s],passes);
                else tile_move<false,true><<<Blocks,128>>>(in[s],out[s],passes);
            } else {
                if(s) tile_move<true,false><<<Blocks,128>>>(in[s],out[s],passes);
                else tile_move<false,false><<<Blocks,128>>>(in[s],out[s],passes);
            }
        };
        for (size_t idx=0;idx<n;++idx) {
            size_t vec=idx/4, tile=vec/64, r=(vec/8)%8, c=vec%8;
            ref[idx]=trans && passes%2 ? input[(tile*64+c*8+r)*4+idx%4] : input[idx];
        }
        for(int s:{0,1}) {
            check(cudaMemset(dst.p,0xa5,(n+64)*4));
            launch(s); validate(dst.p,ref,name,passes,s);
        }
        if(!profile) measure(name,passes,order,launch);
    }
}
void linear(std::mt19937& order, bool profile) {
    for(int k:{16,512}) {
        std::vector<float> x(M*k),w(k*N),b(N),ref(M*N);
        std::mt19937 data(323);
        for(auto* v:{&x,&w,&b}) for(auto& e:*v) e=(int(data()%31)-15)/16.f;
        for(int i=0;i<M;++i) for(int j=0;j<N;++j) {
            double sum=0;
            for(int r=0;r<k;++r) sum+=double(x[i*k+r])*w[r*N+j];
            ref[i*N+j]=float(std::max(0.,sum+b[j]));
        }
        Device<float> a(x.size()), weights(w.size()), bias(b.size()), out(ref.size()+64);
        a.load(x); weights.load(w); bias.load(b);
        CUtensorMap xm[2],wm[2];
        for(int s:{0,1}) {
            auto mode=s?CU_TENSOR_MAP_SWIZZLE_64B:CU_TENSOR_MAP_SWIZZLE_NONE;
            xm[s]=make_map(a.p,k,M,16,16,mode,CU_TENSOR_MAP_DATA_TYPE_FLOAT32);
            wm[s]=make_map(weights.p,N,k,16,16,mode,CU_TENSOR_MAP_DATA_TYPE_FLOAT32);
        }
        auto launch=[&](int s) {
            dim3 grid(N/16,M/16),block(16,16);
            if(s) gemm<true><<<grid,block>>>(xm[s],wm[s],bias.p,out.p,k);
            else gemm<false><<<grid,block>>>(xm[s],wm[s],bias.p,out.p,k);
        };
        for(int s:{0,1}) {
            check(cudaMemset(out.p,0xa5,(ref.size()+64)*4));
            launch(s); validate(out.p,ref,"gemm",k,s);
        }
        if(!profile) measure("gemm",k,order,launch);
    }
}
int main(int argc,char** argv) {
    if(argc!=2) return 1;
    bool profile=std::strcmp(argv[1],"profile")==0;
    std::mt19937 order(std::strtoul(argv[1],nullptr,10));
    check(cudaSetDevice(0)); driver(cuInit(0));
    std::puts("case,size,round,swizzle,us");
    std::fprintf(stderr,"case,size,swizzle,checked_words,status\n");
    moves(order,profile); linear(order,profile);
}
