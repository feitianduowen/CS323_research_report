# CUDA 编程模型实验：向量加法流水线与逐行 Softmax 特化

在同一张 RTX 5060 Ti 上，编译产物确认了两项预期变化：流水版 Add 将下一块输入的异步拷贝提前到当前块加法之前，完整行 Softmax 则消去了运行时行宽检查。两项变化在所测规模都没有带来跨三个进程一致的稳态加速。

## 实验口径

2026-11-24，本地 Windows WDDM，RTX 5060 Ti（8151 MiB，计算能力 12.0），驱动 610.60、nvcc 13.2.78、MSVC 14.44，目标 sm_120，FP32，未启用 fast math。3 个独立进程（种子 601–603），每个形状每个版本预热 32 次，25 轮随机排列版本，每个 CUDA event 区间内连续执行 64 次，数据驻留 GPU。下表报告 75 个批次平均单次耗时的中位数，配对比值取各轮耗时比的中位数。计时排除编译、数据上传、正确性检查和插桩。短 kernel 的批量设备区间也可能含主机提交造成的空闲。[源码](../../../code/models/cuda/bench.cu) · [分进程及合并统计](summary.csv)

## 向量加法：能提前提交，吞吐收益取决于工作负载

256 个线程块，128 个线程/块，一个 tile 含 512 个 FP32 元素。每线程为 x、y 各搬 16 B，并消费自己搬入的元素。A 的单级输入缓冲合计 4096 B/块，B、C 的两级输入缓冲各合计 8192 B/块。四种版本都直接写全局输出，输出 shared 缓冲为 0 B。每个全局输入和输出数组的有效字节数是 256 × 每块 tile 数 × 512 × 4。计时使用整 tile；另在末端附加 509 个元素，通过共用的标量尾块 kernel 逐元素校验并检查输出哨兵。

| 每线程块 tile 数 | 直接读写 μs | A 单缓冲串行 μs | B 双缓冲串行 μs | C 双缓冲流水 μs | 配对 B/C |
|---:|---:|---:|---:|---:|---:|
| 1 | 6.951 | 6.954 | 6.821 | 6.758 | 1.0192× |
| 2 | 7.179 | 7.290 | 7.373 | 7.312 | 0.9879× |
| 32 | 106.696 | 106.487 | 106.461 | 106.460 | 0.9987× |

**依赖顺序示意（依据代码与反汇编）。** 每个槽包含两路输入；同一线程消费完一个槽后才能复用它。这里无需线程间交换数据。

```text
B  提交 tile 0 → 等待 0 → 算 0 → 提交 tile 1 → 等待 1 → 算 1
C  提交 tile 0 → 等待 0 → 提交 tile 1 → 算 0 → 等待 1 → 提交 tile 2 → 算 1 …
                                槽 1     槽 0               槽 0       槽 1
```

C 的 sm_120 代码在当前轮等待后先发出两条 LDGSTS.E.BYPASS.128 和 LDGDEPBAR，再从当前槽执行 LDS、FADD、STG。32 tiles 时三个进程的 B/C 分别为 0.9987、1.0005、0.9979。一个 tile 的情况没有下一块可重叠，尤其适合辨认小差值中的测量波动。该 Add 每个输入只使用一次，在此设置下直接读写与稳态流水的耗时也接近。[设备指令摘录](instructions.sass) · [PTX](device.ptx)

**设备内等待观测。** 单独编译插桩版本，用 clock64 包围 wait；反汇编中可见 CS2R、DEPBAR、CS2R。每个 block 取线程 0 的累计等待区间，除以 tile 数，先取 256 个 block 的中位数，再汇总随机交错的 75 次。B/C 分别为 857/819（1 tile）、1092/1007（2 tiles）、7826/7968（32 tiles）周期/tile。读时钟和 warp 被调度等待的时间也包含在内。Nsight Compute 尝试读取 long-scoreboard 停顿计数时驱动返回 ERR_NVGPUCTRPERM。现有证据足以确认调度顺序与等待区间，但不足以定量推断拷贝引擎和计算管线同时工作的比例。

## Softmax：完整行去掉屏蔽，归约仍要执行

256 行，每行物理步长 256 个 FP32。每个 block 用 256 个线程处理一行；两次固定归约树分别计算最大值与指数和。通用版在输入和输出端检查列号；无效输入按负无穷处理。两条路径使用相同的 expf、归约顺序与归一化。

| 编译期 | Host 运行期 | Device 运行期 |
|---|---|---|
| 编译 `softmax<false>`，sm_120 的 .text 为 4224 B | 通用方案总是选择此入口；分派方案在 N=127、128、255 时也选它。传两个指针与 4 B 的 N | PTX 读取 N，比较列号。SASS 中输入读取受谓词保护 |
| 另编译 `softmax<true>`，.text 为 4096 B | 分派方案仅在 N=256 时选它，调用签名相同 | PTX 中 N 仍列在签名里，内核正文没有读取 N；SASS 输入读取无行宽谓词，归约所需的控制流仍保留 |

单个完整行实例比通用实例小 128 B；同时保留两个入口，设备代码段总量从 4224 增至 8320 B，增加 4096 B。只统计这两个 ELF .text 段，元数据、Host 代码和可执行文件封装另计。[段表原始值（十六进制）](text-sections.txt) · [PTX 两个入口](device.ptx)

| 逻辑行宽 N | 通用 μs | Host 分派 μs | 配对通用/分派 |
|---:|---:|---:|---:|
| 127 | 8.583 | 8.637 | 1.0017× |
| 128 | 8.419 | 8.565 | 0.9875× |
| 255 | 8.552 | 8.694 | 0.9977× |
| 256 | 8.615 | 8.603 | 1.0041× |

前三行的两个方案实际启动同一个设备入口，可以观察计时差异的背景水平。完整行的三个进程配对比为 0.9933、1.0117、1.0041，方向有变化。Host 单独循环按固定次序提交四种宽度给选择函数，每批 100 万次，含宽度读取、函数调用和保存返回指针；通用和分派的批次中位数分别为 0.409 和 0.511 ns/次。这是热循环中的选择吞吐时间。数据和指针预先准备，此段排除了 CUDA 启动和驱动封装参数的时间。

**校验。** 物理填充区写入 +10000，覆盖全负行、等值行和大动态范围输入。每个有效输出满足相对 CPU FP64 参考的误差门限 `1e-7 + 1e-5 × |ref|`；同时检查行和及填充区的输出哨兵。最大逐元素绝对误差 8.04×10⁻⁸，最大行和误差 1.18×10⁻⁷。Add 的所有有效元素均与 CPU 精确相等。[逐版本校验示例](checks-601.csv)

## 与已有线性层结果对读

线性层的执行路径为“分开：矩阵乘 → 写 T → 后处理读 T → 写 Y”；“融合：矩阵乘 → 在累加值上做 Bias/ReLU → 写 Y，双输出另写 T”。此前在同卡上测得 K=16 单输出融合 1.692×、K=512 为 1.054×。Add、Softmax 和线性层说明了三种不同的变化：提前搬运、消除屏蔽、消除中间张量及一次 kernel 启动。只有最后一种在本组短归约线性层中给出较大的时间差。[线性层代码与设备轨迹](../../linear/cuda/README.md) · [分开启动与访存的对照](../../linear/cuda/controls/README.md)

## 复现

从仓库根目录在可使用 MSVC x64、CUDA 和 Python 的 PowerShell 中执行。编译器不在 PATH 中时，nvcc 加入指向 cl.exe 所在目录的 `-ccbin` 参数。

```powershell
New-Item -Force -ItemType Directory build/models | Out-Null
$env:TEMP=(Resolve-Path build/models).Path
$env:TMP=$env:TEMP
nvcc -arch=sm_120 -std=c++17 -O3 -lineinfo -Xcompiler /utf-8 code/models/cuda/bench.cu -o build/models/models.exe
foreach ($seed in 601..603) {
    & .\build\models\models.exe $seed "analysis/models/cuda/checks-$seed.csv" > "analysis/models/cuda/timings-$seed.csv" 2> "analysis/models/cuda/wait-$seed.csv"
    if ($LASTEXITCODE -ne 0) { throw "Experiment failed" }
}
python code/models/cuda/analyze.py
cuobjdump --dump-sass build/models/models.exe
cuobjdump --dump-elf build/models/models.exe
nvcc -ptx -arch=compute_120 -std=c++17 -O3 -Xcompiler /utf-8 code/models/cuda/bench.cu -o build/models/device.ptx
```
