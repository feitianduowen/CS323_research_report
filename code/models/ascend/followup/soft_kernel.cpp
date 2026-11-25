#include "kernel_operator.h"
#include "cs_soft_tiling.h"
using namespace AscendC;
template<bool Maximum>
__aicore__ inline float reduce256(LocalTensor<float> row,LocalTensor<float> tmp) {
    for(int h=128;h>=8;h/=2) {
        auto src=h==128?row:tmp;
        if constexpr(Maximum)Max(tmp,src,src[h],h);
        else Add(tmp,src,src[h],h);
        PipeBarrier<PIPE_V>();
    }
    PipeBarrier<PIPE_ALL>();
    float acc=tmp.GetValue(0);
    for(int j=1;j<8;++j){float v=tmp.GetValue(j);if constexpr(Maximum)acc=v>acc?v:acc;else acc+=v;}
    return acc;
}
template<int Width>
__aicore__ inline void soft_row(GM_ADDR input,GM_ADDR output,int runtimeWidth){
    constexpr int stride=256;
    int n=Width?Width:runtimeWidth;
    TPipe pipe;TBuf<TPosition::VECCALC> local;pipe.InitBuffer(local,2*stride*4);
    auto row=local.Get<float>(),tmp=row[stride];GlobalTensor<float>x,y;
    x.SetGlobalBuffer((__gm__ float*)input+GetBlockIdx()*stride);
    y.SetGlobalBuffer((__gm__ float*)output+GetBlockIdx()*stride);
    DataCopy(row,x,stride);PipeBarrier<PIPE_ALL>();
    if constexpr(Width!=stride){
        for(int j=n;j<stride;++j)row.SetValue(j,-3.402823466e38F);
        PipeBarrier<PIPE_ALL>();
    }
    float maximum=reduce256<true>(row,tmp);
    Adds(row,row,-maximum,stride);PipeBarrier<PIPE_V>();
    Exp(row,row,stride);PipeBarrier<PIPE_V>();
    float sum=reduce256<false>(row,tmp);
    Muls(row,row,1.f/sum,stride);PipeBarrier<PIPE_ALL>();
    // Define the entire physical output, including zero probability in padded columns.
    DataCopy(y,row,stride);
}
extern "C" __global__ __aicore__ void cs_soft(GM_ADDR x,GM_ADDR y,GM_ADDR workspace,GM_ADDR tiling){
    REGISTER_TILING_DEFAULT(CsSoftTilingData);
    if(TILING_KEY_IS(0)){ GET_TILING_DATA(data,tiling);soft_row<0>(x,y,data.width);}
    else if(TILING_KEY_IS(1)){soft_row<256>(x,y,0);}
    else if(TILING_KEY_IS(2)){soft_row<128>(x,y,0);}
    else if(TILING_KEY_IS(3)){soft_row<255>(x,y,0);}
}

