// Distributed row-partitioned FP32 GEMM, adapted from matmul.cu.
// Original file is intentionally unchanged. Build with CUDA + MPI.
#include <cuda_runtime.h>
#include <mpi.h>
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <vector>

static int rank_id;
static void fail(const char* s) {
    std::fprintf(stderr, "rank %d: %s\n", rank_id, s);
    MPI_Abort(MPI_COMM_WORLD, 1);
    std::abort();
}
#define CUDA(call) do { cudaError_t e = (call); if (e != cudaSuccess) fail(cudaGetErrorString(e)); } while (0)
#define MPI_OK(call) do { if ((call) != MPI_SUCCESS) fail("MPI call failed"); } while (0)
constexpr int TILE = 16;

__global__ void naive(const float* a, const float* b, float* c, int m, int n, int k) {
    int row = blockIdx.y * TILE + threadIdx.y;
    int col = blockIdx.x * TILE + threadIdx.x;
    if (row < m && col < n) {
        float sum = 0;
        for (int x = 0; x < k; ++x) sum += a[size_t(row)*k+x] * b[size_t(x)*n+col];
        c[size_t(row)*n+col] = sum;
    }
}
__global__ void tiled(const float* a, const float* b, float* c, int m, int n, int k) {
    __shared__ float as[TILE][TILE], bs[TILE][TILE];
    int row = blockIdx.y*TILE + threadIdx.y, col = blockIdx.x*TILE + threadIdx.x;
    float sum = 0;
    for (int base = 0; base < k; base += TILE) {
        int ak = base+threadIdx.x, bk = base+threadIdx.y;
        as[threadIdx.y][threadIdx.x] = row<m && ak<k ? a[size_t(row)*k+ak] : 0;
        bs[threadIdx.y][threadIdx.x] = bk<k && col<n ? b[size_t(bk)*n+col] : 0;
        __syncthreads();
        for (int x=0; x<TILE; ++x) sum += as[threadIdx.y][x]*bs[x][threadIdx.x];
        __syncthreads();
    }
    if (row<m && col<n) c[size_t(row)*n+col] = sum;
}
// Deterministic, non-constant, signed, exactly representable inputs.
static float av(size_t row, size_t k) { return float(int((row*17+k*13+3)%31)-15)/16.f; }
static float bv(size_t k, size_t col) { return float(int((k*11+col*7+1)%29)-14)/16.f; }
static double median(std::vector<double> x) {
    std::sort(x.begin(),x.end()); size_t m=x.size()/2;
    return x.size()%2 ? x[m] : (x[m-1]+x[m])/2;
}
static int integer(const char* s) {
    char* end=nullptr; long v=std::strtol(s,&end,10);
    if (!s[0] || *end || v<1 || v>1000000) fail("invalid positive integer argument");
    return int(v);
}
int main(int argc, char** argv) {
    MPI_Init(&argc,&argv);
    MPI_Comm_set_errhandler(MPI_COMM_WORLD,MPI_ERRORS_RETURN);
    int world;
    MPI_OK(MPI_Comm_rank(MPI_COMM_WORLD,&rank_id));
    MPI_OK(MPI_Comm_size(MPI_COMM_WORLD,&world));
    if (argc<2 || argc>5) {
        if (!rank_id) std::fprintf(stderr,"Usage: matmul_firmus N [repeats=5] [naive|tiled] [expected_gpus]\n");
        MPI_Finalize(); return 2;
    }
    int n=integer(argv[1]), repeats=argc>2?integer(argv[2]):5;
    const char* kind=argc>3?argv[3]:"tiled";
    if (std::strcmp(kind,"naive") && std::strcmp(kind,"tiled")) fail("kernel must be naive or tiled");
    if (argc>4 && integer(argv[4])!=world) fail("MPI world size differs from expected GPU count");
    if (n<world) fail("N must be at least the MPI world size");
    MPI_Comm local;
    MPI_OK(MPI_Comm_split_type(MPI_COMM_WORLD,MPI_COMM_TYPE_SHARED,rank_id,MPI_INFO_NULL,&local));
    int lr, ls, count;
    MPI_OK(MPI_Comm_rank(local,&lr)); MPI_OK(MPI_Comm_size(local,&ls));
    CUDA(cudaGetDeviceCount(&count));
    if (count<1 || (count!=1 && count<ls)) fail("insufficient visible GPUs for local ranks");
    int device=count==1?0:lr;
    CUDA(cudaSetDevice(device));
    cudaDeviceProp prop{}; CUDA(cudaGetDeviceProperties(&prop,device));
    // Reject ranks accidentally mapped to the same GPU, without logging its UUID.
    std::vector<char> uuids(size_t(ls)*16);
    MPI_OK(MPI_Allgather(prop.uuid.bytes,16,MPI_CHAR,uuids.data(),16,MPI_CHAR,local));
    for (int i=0;i<ls;++i) for(int j=0;j<i;++j)
        if (!std::memcmp(uuids.data()+16*i,uuids.data()+16*j,16)) fail("duplicate GPU assignment on a node");
    int leader=lr==0?1:0, nodes=0;
    MPI_OK(MPI_Allreduce(&leader,&nodes,1,MPI_INT,MPI_SUM,MPI_COMM_WORLD));
    const size_t first=size_t(n)*rank_id/world, last=size_t(n)*(rank_id+1)/world;
    int rows=int(last-first);
    size_t na=size_t(rows)*n, nb=size_t(n)*n, nc=na;
    if ((size_t(rows)+TILE-1)/TILE>size_t(prop.maxGridSize[1])) fail("matrix exceeds grid dimension");
    size_t free_bytes,total_bytes;
    CUDA(cudaMemGetInfo(&free_bytes,&total_bytes));
    if (double(na+nb+nc)*sizeof(float)>double(free_bytes)*0.8) fail("matrix exceeds 80 percent of free GPU memory");
    std::vector<float> a,b,c;
    try { a.resize(na); b.resize(nb); c.resize(nc); } catch (...) { fail("host allocation failed"); }
    for (int r=0;r<rows;++r) for(int k=0;k<n;++k) a[size_t(r)*n+k]=av(first+r,k);
    if (!rank_id) for(int k=0;k<n;++k) for(int j=0;j<n;++j) b[size_t(k)*n+j]=bv(k,j);
    MPI_OK(MPI_Barrier(MPI_COMM_WORLD)); double bt=MPI_Wtime();
    // Chunk broadcast avoids MPI's int count limit.
    for (size_t off=0;off<nb;) {
        int chunk=int(std::min<size_t>(nb-off,1u<<26));
        MPI_OK(MPI_Bcast(b.data()+off,chunk,MPI_FLOAT,0,MPI_COMM_WORLD)); off+=chunk;
    }
    double btime=MPI_Wtime()-bt,bmax;
    MPI_OK(MPI_Reduce(&btime,&bmax,1,MPI_DOUBLE,MPI_MAX,0,MPI_COMM_WORLD));
    float *da=nullptr,*db=nullptr,*dc=nullptr;
    CUDA(cudaMalloc(&da,na*sizeof(float))); CUDA(cudaMalloc(&db,nb*sizeof(float))); CUDA(cudaMalloc(&dc,nc*sizeof(float)));
    dim3 block(TILE,TILE),grid((n+TILE-1)/TILE,(rows+TILE-1)/TILE);
    auto launch=[&]() {
        if (!std::strcmp(kind,"naive")) naive<<<grid,block>>>(da,db,dc,rows,n,n);
        else tiled<<<grid,block>>>(da,db,dc,rows,n,n);
        CUDA(cudaGetLastError());
    };
    CUDA(cudaMemcpy(da,a.data(),na*sizeof(float),cudaMemcpyHostToDevice));
    CUDA(cudaMemcpy(db,b.data(),nb*sizeof(float),cudaMemcpyHostToDevice));
    for(int i=0;i<2;++i) launch();
    CUDA(cudaDeviceSynchronize());
    cudaEvent_t start,stop; CUDA(cudaEventCreate(&start)); CUDA(cudaEventCreate(&stop));
    std::vector<double> device_ms, resident_ms, transfer_ms;
    for(int mode=0;mode<2;++mode) for(int rep=0;rep<repeats;++rep) {
        MPI_OK(MPI_Barrier(MPI_COMM_WORLD)); double t=MPI_Wtime();
        if(mode) {
            CUDA(cudaMemcpy(da,a.data(),na*sizeof(float),cudaMemcpyHostToDevice));
            CUDA(cudaMemcpy(db,b.data(),nb*sizeof(float),cudaMemcpyHostToDevice));
        }
        CUDA(cudaEventRecord(start)); launch(); CUDA(cudaEventRecord(stop)); CUDA(cudaEventSynchronize(stop));
        if(mode) CUDA(cudaMemcpy(c.data(),dc,nc*sizeof(float),cudaMemcpyDeviceToHost));
        double elapsed=(MPI_Wtime()-t)*1000, maximum; float kernel;
        CUDA(cudaEventElapsedTime(&kernel,start,stop)); double km=kernel,kmax;
        MPI_OK(MPI_Reduce(&elapsed,&maximum,1,MPI_DOUBLE,MPI_MAX,0,MPI_COMM_WORLD));
        MPI_OK(MPI_Reduce(&km,&kmax,1,MPI_DOUBLE,MPI_MAX,0,MPI_COMM_WORLD));
        if(!rank_id) {
            (mode?transfer_ms:resident_ms).push_back(maximum);
            if(!mode) device_ms.push_back(kmax);
        }
    }
    // Full FP64 reference for small matrices; deterministic samples on every rank otherwise.
    double maxerr=0; int bad=0;
    size_t checks=n<=257?nc:std::min<size_t>(nc,64);
    for(size_t q=0;q<checks;++q) {
        size_t pos=checks==nc?q:(q*(nc-1)/(checks-1)),r=pos/n,j=pos%n;
        double ref=0, scale=0;
        for(int k=0;k<n;++k) { double p=double(av(first+r,k))*bv(k,j);ref+=p;scale+=std::abs(p); }
        double error=std::abs(double(c[pos])-ref);maxerr=std::max(maxerr,error);
        if(!std::isfinite(c[pos]) || error>1e-5+2e-6*scale) ++bad;
    }
    double globalerr; int globalbad;
    MPI_OK(MPI_Allreduce(&bad,&globalbad,1,MPI_INT,MPI_SUM,MPI_COMM_WORLD));
    MPI_OK(MPI_Reduce(&maxerr,&globalerr,1,MPI_DOUBLE,MPI_MAX,0,MPI_COMM_WORLD));
    if(!rank_id) {
        std::printf("gpus,nodes,n,kernel,repeats,kernel_max_median_ms,resident_max_median_ms,transfer_max_median_ms,broadcast_max_ms,kernel_tflops,max_abs_error,validation,checked_per_rank\n");
        std::printf("%d,%d,%d,%s,%d,%.6f,%.6f,%.6f,%.6f,%.6f,%.9g,%s,%zu\n",world,nodes,n,kind,repeats,median(device_ms),median(resident_ms),median(transfer_ms),bmax*1000,2.0*n*n*n/(median(device_ms)*1e9),globalerr,globalbad?"FAIL":"PASS",checks);
    }
    CUDA(cudaEventDestroy(start)); CUDA(cudaEventDestroy(stop));
    CUDA(cudaFree(da)); CUDA(cudaFree(db)); CUDA(cudaFree(dc));
    MPI_OK(MPI_Comm_free(&local)); MPI_Finalize(); return globalbad?1:0;
}
