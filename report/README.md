# 中文研究报告的编译与绘图

## 编译报告

主文件是 [main.tex](main.tex)，章节在 [sections/](sections/) 中。报告采用 [ACM 模板](https://www.acm.org/publications/authors/submissions)的 `acmart` 期刊类和 `acmsmall` 版式，以 `nonacm` 模式排版。请保留 `report/` 与 `analysis/` 的相对位置，报告会直接引用 [NZ 复用图](../analysis/models/firmus-h200/nz/reuse.pdf)。编译需 XeLaTeX、acmart、xeCJK、newunicodechar、TikZ 及 Noto Serif CJK SC、Noto Sans CJK SC、Noto Sans Mono CJK SC 字体。

图 1 至图 3 的可编辑原稿依次为 [GPU 存储层次](figures/cuda-memory-hierarchy.svg)、[双缓冲时序](figures/cuda-add-buffer-schedule.svg) 和 [昇腾分块参数传递](figures/ascend-tiling-flow.svg)。LaTeX 使用随附的同名矢量 PDF。图 4 使用[纵向 FX 图](figures/fx-return-comparison-vertical.png)，对应的两份变换后计算图见 [单输出 DOT](../analysis/linear/inductor/results/k16-single/fx_graph_transformed.dot) 和 [双输出 DOT](../analysis/linear/inductor/results/k16-dual/fx_graph_transformed.dot)。

进入 `report` 目录后连续运行三次，使目录及交叉引用的页码稳定。

```sh
xelatex -halt-on-error main.tex
xelatex -halt-on-error main.tex
xelatex -halt-on-error main.tex
```

## 从已有数据重绘

以下命令从仓库或源码包根目录执行，不需要 GPU 或 NPU。第一条命令按九个进程重算交叉对照及区间，其余命令读取随附数据绘图。绘图使用 NumPy、Matplotlib 和中文字体。

```sh
python3 code/linear/cuda/control_effects.py analysis/linear/cuda/controls
python3 report/figures.py
python3 report/plot_add_scale.py
python3 report/plot_ascend_add_scale.py
python3 report/plot_fusion_k.py
python3 report/plot_layout_contracts.py
```

## 各实验的代码与数据

正文仅在 NZ 实验前保留片上转置与逐行复制的比较。H200 的 TMA swizzle 完整计时表与剖析说明留在源码包的 `sections/swizzle.tex`。源码包另附独立的逐轮计时、Nsight Compute 原始计数和复算脚本。在解压根目录执行 `python3 code/models/cuda/swizzle/analyze.py analysis/models/firmus-h200/swizzle --plot` 可重建该实验的两份汇总和配对图。

GPU 全局 NZ 布局与复用对照在 `sections/nz.tex`。本节另附一张矢量图，请保留 `report` 与 `analysis` 并列的目录结构。执行 `python3 code/models/cuda/nz/analyze.py analysis/models/firmus-h200/nz --plot` 可重建该图；原始记录和计数器在同一数据目录中。

跨设备矩阵乘、910B3 权重复用及生产者布局传播见 `sections/npu-layout.tex`。对应的原始 CSV 分别在 `analysis/linear/ascend/layout/retry-tiling/`、`reuse-results/` 和 `producer/results/`（后两项相对同一 layout 目录）。设备事件与主机墙钟的口径在正文分别说明。

三组主实验共附 21 份原始计时 CSV，每个形状的主对照各有 75 对批次。RTX 交叉对照另附 9 份逐批记录。源码包也收录所引用的设备内核、代表性反汇编、昇腾剖析摘要、TorchInductor 生成产物及 CPU 向量化对照。设备时间的单位为μs，Host 选择函数为纳秒，GPU 等待插桩为周期/tile。

H200 动态权重整图、返回契约和设备驻留权重复用见 `sections/gpu-graph.tex`。数据与 IR 在 `analysis/models/firmus-h200/layout-graph/`；其中的 README 列有复算、回放和绘图命令。

910B3 对齐 H200 的六组布局图见同节的跨设备热力图。逐批设备事件时间保存在 `analysis/linear/ascend/layout/followup/results/timing-*.csv`。按 `test,size,contract_or_r,path` 分组取 75 轮中位数；复用收益按相同种子、轮次求 A 减 B，再取中位数。`ir.txt` 记录种子 901 的候选及选择，`paired-summary.txt` 列出留出种子 902、903 的排序，`replay.txt` 记录所选计划的输出校验。后处理的 `post_graph` 计入矩阵乘和后处理两次启动，`post_only` 单测后处理。

屏障与 Softmax 分派补测在 `analysis/models/ascend/followup/results/`。合并三个种子的 CSV，按块数和同步方式汇总 buffer 的 `us`，按宽度和策略汇总 soft 的 `wall_us`。宽度 0 标记 16 个请求的人工混合序列；每行已折算为每请求时间。设备端符号在 `kernel-isa.txt`。两个补测的源码分别在 `code/linear/ascend/layout/followup/` 和 `code/models/ascend/followup/`。

GPU 向量加法的规模扫描使用每任务 32、64、128、256 个 tile。编译 `code/models/cuda/bench.cu` 后运行 `bench <seed> <checks.csv> tile-sweep`，种子为 601、602、603。Firmus 脚本为 `code/models/cuda/tile-sweep.sbatch`。对 `analysis/models/cuda/tile-sweep` 与 `analysis/models/firmus-h200/tile-sweep` 两个目录分别运行 `python3 code/models/cuda/tile_sweep_summary.py <目录>` 可复核逐轮计时汇总。

线性层归约长度补测固定 M=256、N=512。沿用原 CUDA 编译命令和 plans.inc，三个进程分别执行 `bench <seed> k-sweep`（种子 323、324、325），每次标准输出保存为 timing-<seed>.csv。RTX 和 H200 的逐轮计时分别在 `analysis/linear/cuda/k-sweep/` 与 `analysis/linear/firmus-h200/k-sweep/`。对两个目录分别执行 `python code/linear/cuda/summarize.py <目录>`，再执行 `python report/plot_fusion_k.py` 重建图。H200 使用单卡 Slurm 作业 31659。

同图中的 910B3 补测在 CANN 9.1.0 上执行。将 `code/linear/ascend/` 的内核、驱动与 `analysis/linear/ascend/plans.inc` 放在同一新目录，依次运行 `bash run.sh vector k-sweep`、`bash run.sh cube k-sweep`。环境记录、逐轮计时与逐元素校验在 `analysis/linear/ascend/k-sweep/`。对其中 vector、cube 两个目录分别运行 `python code/linear/ascend/analyze.py <目录> k-sweep` 后，再运行上述绘图脚本。

910B3 向量加法规模补测含预取顺序与同步范围两组对照。保留 `code/models/ascend/` 的目录结构，在新工作目录运行 `bash tile-sweep.sh`。原始计时、输出校验与环境在 `analysis/models/ascend/tile-sweep/`。从仓库根目录执行 `python code/models/ascend/tile_sweep_summary.py analysis/models/ascend/tile-sweep` 和 `python report/plot_ascend_add_scale.py` 可重建本次汇总与图。

H200 全局布局复用长序列的补测数据在 `analysis/models/firmus-h200/nz/long-reuse/`，原 NZ 绘图命令会同时读入该目录。动态权重整图热力图从两台设备的原始计时计算 75 批中位数，从仓库根目录执行 `python report/plot_layout_contracts.py` 重建。

## 数据路径和配对复算

Add 与 Softmax 的逐轮计时在 `analysis/models/{cuda,firmus-h200,ascend}/`，线性层在 `analysis/linear/` 对应设备目录，910B3 的混合路径在 `analysis/linear/ascend/cube/`。TorchInductor 的返回值对照见 `analysis/linear/inductor/`，其中 `fx_precompile_return_y.dot` 和 `fx_precompile_return_ty.dot` 由 PyTorch `FxGraphDrawer` 从编译前 FX 图直接导出，独立 CPU 向量化实验见 `analysis/linear/supplement/`。

复算 H200 较早的 32 块 Add 对照时，读取 `analysis/models/firmus-h200/timings-{601,602,603}.csv`，筛选 `op=add, shape=32`，按进程种子和轮次匹配 B、C。先求每对的 B/C，再取 75 对的中位数，得到 1.0286。三个进程各自 25 对的中位数依次为 1.0280、1.0289、1.0287。直接用两组耗时中位数相除会得到约 1.0287，是另一种统计量。报告中向量加法的配对耗时比箱线图对 32 至 256 块统一使用同一轮规模扫描，数据在各设备的 `tile-sweep/` 子目录中。
