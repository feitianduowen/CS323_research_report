# 启动与中间张量读写的对照实验

沿用主实验的 RTX 5060 Ti、FP32、M=256、N=512 和 16×16 分块。在同一个可执行程序中重新测量原始分开与融合版本，并交叉改变两个条件。

| 条件 | 保持或改变的工作 |
|---|---|
| F | 原融合 kernel；单输出只写 Y，双输出写 T 和 Y |
| E | F 后在同一流追加一个单线程空 kernel，保持计算与张量读写 |
| R | 在融合 kernel 内显式写 T、从相同地址重读，再加偏置、做 ReLU |
| B | R 后追加与 E 相同的空 kernel |
| S | 原分开版本，矩阵乘写 T，另一个 kernel 读 T 并计算 Y |

R 和 B 对单、双输出使用同一段设备代码。双输出本来就写 T，因此它的额外逻辑访问只有一次读。使用 volatile 阻止编译器消去读回，[反汇编](memory.sass)中相同地址 R2.64 上依次出现 STG.E.STRONG.SYS 与 LDG.E.STRONG.SYS。两条指令证明存在全局地址空间访问，数据可能由缓存提供；同线程立即读回与另一 kernel 读回具有不同的缓存和调度条件。

## 耗时分解

单位为微秒。每个进程先取每种条件的批次中位数，计算对照差值，再平均 9 个进程。总收益为 S−F。启动效应取 (E−F + B−R)/2，读写效应取 (R−F + B−E)/2，两个差值都平均了另一个因素的两种状态。剩余差额 S−B 包含跨 kernel 读回、后处理线程映射、调度和测量波动等影响。这三个分项按定义可加，均为本组对照的估计值。

| K | 输出 | 总收益 | 启动效应 | 读写效应 | 剩余差额 |
|---:|---|---:|---:|---:|---:|
| 16 | Y | 6.18 | 5.75 | −0.10 | 0.53 |
| 16 | T、Y | 6.48 | 5.91 | −0.21 | 0.77 |
| 512 | Y | 4.22 | 1.92 | −0.50 | 2.80 |
| 512 | T、Y | 4.60 | 2.35 | 0.32 | 1.93 |

短归约时，额外启动的点估计约占同期总差值的 91%–93%。长归约时，该比例约为 46%–51%，剩余差额增大。所有读写效应在按进程重采样的 95% bootstrap 区间内均覆盖零；这批测量未分辨出同一 kernel 内读写对净耗时的稳定影响。空 kernel 效应包含当前 WDDM 和批量提交条件下的发射、调度、设备执行及其重叠。不同 K 下得到的值不宜视为固定的启动常数。

每个进程测两个 K，每个 K 有 8 个执行变体，每个变体先校验输出并预热 32 次。25 轮内随机排列变体，每批用 CUDA event 测 64 次连续执行的平均耗时，共 3600 个批次。核对所有 Y、双输出 T 和强制读回的 T，9 个进程均通过逐元素校验。9 次连续进程运行在同一台机器，[区间](intervals.csv)反映本次复测中的波动。[分进程结果](effects.csv)包含所有条件的耗时和交互项。

## 复现

按上一级报告的环境和 nvcc 命令重新编译当前 bench.cu，将输出文件名设为 build/cuda/controls.exe。然后从仓库根目录运行：

```powershell
foreach ($seed in 401..409) {
    & .\build\cuda\controls.exe $seed controls > "analysis/linear/cuda/controls/timing-$seed.csv"
    if ($LASTEXITCODE -ne 0) { throw "Benchmark failed" }
}
python code/linear/cuda/control_effects.py analysis/linear/cuda/controls
cuobjdump --dump-sass build/cuda/controls.exe
```
