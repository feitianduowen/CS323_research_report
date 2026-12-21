# 图输出与线性层融合的 CUDA 实验

在 RTX 5060 Ti（8151 MiB，Windows WDDM，驱动 610.60）上，短归约的单、双输出融合均获得约 1.7 倍配对加速，长归约约为 1.05–1.06 倍。三个独立进程中四组配对加速比的中位数均大于 1。

## 变换和证据

在固定计算图 `T=XW, Y=ReLU(T+b)` 中，返回 Y 或同时返回 T、Y。[生成器](../../../code/linear/cuda/plans.py)复用项目已有的图改写规则，按图输出选择 CUDA 模板参数。查看[改写后的图](plans.json)和[实际启动代码](plans.inc)。分开版本已将 BiasAdd 和 ReLU 放进同一个后处理 kernel，因此实验只改变后处理与矩阵乘之间的融合边界。两个分开版本执行相同代码，仅调用者要求的输出不同。

| 调度 | 每次启动 | 与 T 相关的全局内存操作 | 逻辑访问量 |
|---|---:|---|---:|
| 分开，任一输出方案 | 2 | 矩阵乘写 T，后处理读 T | 1 MiB |
| 融合，只返回 Y | 1 | 累加结果直接用于计算 Y | 0 |
| 融合，返回 T 和 Y | 1 | 写 T 一次，直接用累加结果计算 Y | 0.5 MiB |

两种形状都产生 256×512 个 FP32 输出元素。表中只统计 T 的逻辑读写，缓存命中可能改变显存总线流量。测试统一预分配缓冲区，未测峰值内存变化。[Nsight Systems 轨迹](trace.csv)按 K=16、512 各记录一轮，顺序均为单输出分开、单输出融合、双输出分开、双输出融合，每轮共六次启动。[sm_120 反汇编摘录](stores.sass)显示双输出融合内核有两条 STG.E，单输出融合内核只有一条。

## 实测

| K | 输出 | 分开 μs | 融合 μs | 配对加速比 |
|---:|---|---:|---:|---:|
| 16 | Y | 15.062 | 8.711 | 1.692× |
| 16 | T、Y | 14.912 | 8.777 | 1.680× |
| 512 | Y | 78.115 | 74.088 | 1.054× |
| 512 | T、Y | 78.180 | 73.982 | 1.057× |

CUDA 13.2.78，sm_120，MSVC 14.44。矩阵乘共用 16×16 共享内存分块、FP32 FFMA 主循环。三个进程各做 25 轮，每轮随机排列四个版本，每个版本连续执行 64 次，CUDA event 测批量设备时间再按次数平均。每个形状每个版本预热 32 次。表中延迟为 75 个批次的中位数，加速比为同轮“分开时间 / 融合时间”的中位数。[分进程和合并结果](summary.csv)可与同目录的三份原始计时核对。所有应返回的张量逐元素通过 FP64 参考校验，输入为可精确表示的二进制分数，在所测 K 下乘加结果也可精确表示。

K 增至原来的 32 倍时，中间张量大小和省去的 kernel 启动数都不变，矩阵乘占用更多时间，观测到的相对收益缩小。实验同时改变了启动次数和逻辑读写，二者对耗时的各自贡献仍未单独测量。结果限于这套 FP32 实现、本机 WDDM 环境和数据已驻留设备的批量执行，不含主机传输与编译时间。

## 复现

后续的[启动与访存对照实验](controls/README.md)在相同设备和矩阵形状上补测了两项开销。

从仓库根目录在能够调用 Python、nvcc 和 MSVC 的 PowerShell 中运行。可按本机安装路径给 nvcc 加上 `-ccbin`。

```powershell
New-Item -ItemType Directory -Force build/cuda | Out-Null
python code/linear/cuda/plans.py analysis/linear/cuda
$env:TEMP=(Resolve-Path build/cuda).Path
$env:TMP=$env:TEMP
nvcc -arch=sm_120 -std=c++17 -O3 -Xcompiler /utf-8 -Ianalysis/linear/cuda code/linear/cuda/bench.cu -o build/cuda/bench.exe
foreach ($seed in 323,324,325) {
    & .\build\cuda\bench.exe $seed > "analysis/linear/cuda/timing-$seed.csv"
    if ($LASTEXITCODE -ne 0) { throw "Benchmark failed" }
}
python code/linear/cuda/summarize.py analysis/linear/cuda
nsys profile --trace=cuda --sample=none --cpuctxsw=none --force-overwrite=true -o build/cuda/launches .\build\cuda\bench.exe trace
cuobjdump --dump-sass build/cuda/bench.exe
```
