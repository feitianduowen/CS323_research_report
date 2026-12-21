#include <cuda_runtime.h>
#include <algorithm>
#include <numeric>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>

constexpr int M = 256, N = 512, Tile = 16;
const char* names[] = {"single_split", "single_fused", "dual_split", "dual_fused",
                       "single_empty", "dual_empty", "reload", "reload_empty"};
void check(cudaError_t err) {
    if (err != cudaSuccess) {
        std::fprintf(stderr, "CUDA: %s\n", cudaGetErrorString(err));
        std::exit(1);
    }
}

// Same shared-memory FP32 GEMM main loop for all four graph schedules.
template<bool Fused, bool StoreT, bool Reload = false>
__global__ void gemm(const float* x, const float* w, const float* b,
                     float* t, float* y, int k) {
    __shared__ float a[Tile][Tile], weights[Tile][Tile];
    int i = threadIdx.y, j = threadIdx.x;
    int row = blockIdx.y * Tile + i, col = blockIdx.x * Tile + j;
    float sum = 0;
    for (int base = 0; base < k; base += Tile) {
        a[i][j] = x[row * k + base + j];
        weights[i][j] = w[(base + i) * N + col];
        __syncthreads();
        #pragma unroll
        for (int r = 0; r < Tile; ++r)
            sum = fmaf(a[i][r], weights[r][j], sum);
        __syncthreads();
    }
    int out = row * N + col;
    if constexpr (Reload) {
        // Each thread reads back its own word. Volatile preserves the traffic.
        volatile float* materialized = t;
        materialized[out] = sum;
        sum = materialized[out];
    } else if constexpr (StoreT) t[out] = sum;
    if constexpr (Fused) y[out] = fmaxf(sum + b[col], 0.f);
}

__global__ void post(const float* t, const float* b, float* y) {
    int out = blockIdx.x * blockDim.x + threadIdx.x;
    y[out] = fmaxf(t[out] + b[out % N], 0.f);
}

float* upload(const std::vector<float>& host) {
    float* dev;
    check(cudaMalloc(&dev, host.size() * sizeof(float)));
    check(cudaMemcpy(dev, host.data(), host.size() * sizeof(float), cudaMemcpyHostToDevice));
    return dev;
}

__global__ void empty_kernel() {}

void run(int k, unsigned seed, bool trace, bool controls) {
    std::mt19937 data(323), order_rng(seed);
    auto inputs = [&](int size) {
        std::vector<float> values(size);
        for (auto& v : values) v = (int(data() % 31) - 15) / 16.f;
        return values;
    };
    auto xh = inputs(M*k), wh = inputs(k*N), bh = inputs(N);
    auto x = upload(xh), w = upload(wh), b = upload(bh);
    std::vector<float> tref(M*N), yref(M*N), host(M*N);
    auto t = upload(host), y = upload(host);
    dim3 block(Tile, Tile), grid(N / Tile, M / Tile);
    auto launch = [&](int plan) {
        switch (plan) {
        #include "plans.inc"
        case 4:
            gemm<true, false><<<grid, block>>>(x,w,b,t,y,k);
            empty_kernel<<<1,1>>>();
            break;
        case 5:
            gemm<true, true><<<grid, block>>>(x,w,b,t,y,k);
            empty_kernel<<<1,1>>>();
            break;
        case 6:
        case 7:
            gemm<true, true, true><<<grid, block>>>(x,w,b,t,y,k);
            if (plan == 7) empty_kernel<<<1,1>>>();
            break;
        }
    };
    const int count = controls ? 8 : 4;
    if (trace) {
        for (int p = 0; p < count; ++p) launch(p);
        check(cudaDeviceSynchronize());
    } else {
        for (int i = 0; i < M; ++i) for (int j = 0; j < N; ++j) {
            double sum = 0;
            for (int r = 0; r < k; ++r)
                sum += double(xh[i*k+r]) * wh[r*N+j];
            tref[i*N+j] = float(sum);
            yref[i*N+j] = float(std::max(0., sum + bh[j]));
        }
        auto verify = [&](float* dev, const std::vector<float>& ref) {
            check(cudaMemcpy(host.data(), dev, host.size()*sizeof(float), cudaMemcpyDeviceToHost));
            if (host != ref) { std::fprintf(stderr, "Output mismatch\n"); std::exit(2); }
        };
        for (int p = 0; p < count; ++p) {
            check(cudaMemset(t, 0xff, M*N*sizeof(float)));
            check(cudaMemset(y, 0xff, M*N*sizeof(float)));
            launch(p);
            verify(y, yref);
            if (p != 0 && p != 1 && p != 4) verify(t, tref);
            for (int i = 0; i < 32; ++i) launch(p);
        }
        check(cudaDeviceSynchronize());
        cudaEvent_t start, stop;
        check(cudaEventCreate(&start));
        check(cudaEventCreate(&stop));
        std::vector<int> order(count);
        std::iota(order.begin(), order.end(), 0);
        constexpr int repeats = 64;
        for (int round = 0; round < 25; ++round) {
            std::shuffle(order.begin(), order.end(), order_rng);
            for (int p : order) {
                check(cudaEventRecord(start));
                for (int i = 0; i < repeats; ++i) launch(p);
                check(cudaEventRecord(stop));
                check(cudaEventSynchronize(stop));
                float ms;
                check(cudaEventElapsedTime(&ms, start, stop));
                std::printf("%u,%d,%d,%s,%d,%.6f\n", seed,k,round,names[p],repeats,1000.*ms/repeats);
            }
        }
        check(cudaEventDestroy(start));
        check(cudaEventDestroy(stop));
    }
    for (auto ptr : {x,w,b,t,y}) check(cudaFree(ptr));
}

int main(int argc, char** argv) {
    bool trace = argc > 1 && std::strcmp(argv[1], "trace") == 0;
    unsigned seed = argc > 1 ? unsigned(std::atoi(argv[1])) : 323;
    if (!trace) std::puts("seed,k,round,variant,repeats,us");
    bool controls = argc > 2 && std::strcmp(argv[2], "controls") == 0;
    if (argc > 2 && std::strcmp(argv[2], "k-sweep") == 0) {
        for (int k : {16,64,256,512,1024,2048,4096}) run(k, seed, trace, false);
    } else {
        for (int k : {16,512}) run(k, seed, trace, controls);
    }
}
