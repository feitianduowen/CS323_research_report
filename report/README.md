# 中文研究报告的编译与绘图

主文件是 `main.tex`，章节在 `sections/` 中。报告采用 ACM 的 `acmart` 期刊类和 `acmsmall` 版式，以 `nonacm` 模式排课程报告，署名可在主文件的 `author` 与 `shortauthors` 中修改。XeLaTeX 使用 Noto Serif CJK SC、Noto Sans CJK SC 和 Noto Sans Mono CJK SC，另需 acmart、xeCJK 及 TikZ。四张数据图已保存为矢量 PDF，提交顺序示意图由 LaTeX 绘制。[ACM 作者模板说明](https://www.acm.org/publications/authors/submissions)

进入 `report` 目录后连续运行两次：

```sh
xelatex -halt-on-error main.tex
xelatex -halt-on-error main.tex
```

重新生成图表时，保留源码包中的目录结构。下面两条命令从解压根目录执行，第一条按九个进程重算交叉对照及区间，第二条生成报告中的四张数据图。绘图使用 NumPy、Matplotlib 和中文字体。

```sh
python3 code/linear/cuda/control_effects.py analysis/linear/cuda/controls
python3 report/figures.py
```

H200 的 TMA swizzle 补充实验在 `sections/swizzle.tex`。源码包另附独立的逐轮计时、Nsight Compute 原始计数和复算脚本。在解压根目录执行 `python3 code/models/cuda/swizzle/analyze.py analysis/models/firmus-h200/swizzle --plot` 可重建该实验的两份汇总和配对图。

GPU 全局 NZ 布局与复用对照在 `sections/nz.tex`。本节另附一张矢量图，请保留 `report` 与 `analysis` 并列的目录结构。执行 `python3 code/models/cuda/nz/analyze.py analysis/models/firmus-h200/nz --plot` 可重建该图；原始记录和计数器在同一数据目录中。

跨设备矩阵乘、910B3 权重复用及生产者布局传播见 `sections/npu-layout.tex`。对应的原始 CSV 分别在 `analysis/linear/ascend/layout/retry-tiling/`、`reuse-results/` 和 `producer/results/`（后两项相对同一 layout 目录）。设备事件与主机墙钟的口径在正文分别说明。

三组主实验共附 21 份原始计时 CSV，每个形状的主对照各有 75 对批次。RTX 交叉对照另附 9 份逐批记录。源码包也收录所引用的设备内核、代表性反汇编、昇腾剖析摘要、TorchInductor 生成产物及 CPU 向量化对照。设备时间的单位为微秒，Host 选择函数为纳秒，GPU 等待插桩为周期/tile。

H200 动态权重整图、返回契约和设备驻留权重复用见 `sections/gpu-graph.tex`。数据与 IR 在 `analysis/models/firmus-h200/layout-graph/`；其中的 README 列有复算、回放和绘图命令。

910B3 对齐 H200 的六组布局图见同节的跨设备表。逐批设备事件时间保存在 `analysis/linear/ascend/layout/followup/results/timing-*.csv`。按 `test,size,contract_or_r,path` 分组取 75 轮中位数；复用收益按相同种子、轮次求 A 减 B，再取中位数。`ir.txt` 记录种子 901 的候选及选择，`paired-summary.txt` 列出留出种子 902、903 的排序，`replay.txt` 记录所选计划的输出校验。后处理的 `post_graph` 计入矩阵乘和后处理两次启动，`post_only` 单测后处理。

屏障与 Softmax 分派补测在 `analysis/models/ascend/followup/results/`。合并三个种子的 CSV，按块数和同步方式汇总 buffer 的 `us`，按宽度和策略汇总 soft 的 `wall_us`。宽度 0 标记 16 个请求的人工混合序列；每行已折算为每请求时间。设备端符号在 `kernel-isa.txt`。两个补测的源码分别在 `code/linear/ascend/layout/followup/` 和 `code/models/ascend/followup/`。
