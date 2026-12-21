# CUDA C++ 与 Ascend C 算子编程模型

**调度表达、编译优化与实验比较**

CS323 编译原理 · 2026 课程研究报告　｜　报告得分 **92.86**/100　｜　王思宇、周子轩、胡晨宇

[阅读中文报告（PDF）](report/CUDA与AscendC算子编程模型研究报告.pdf) · [下载 LaTeX 源码与实验数据](report/中文研究报告-LaTeX源码与数据.zip) · [复现实验与图表](report/README.md) · [历史版本](archive/)

**同一段计算，只多返回一个中间张量，为什么最快的实现就变了？** 在 H200 的窄列读取实验中，只需要下游结果时，让上游直接写出分块布局最快。调用方还要取回一份行优先的权重后，全程使用行优先布局反而更快。

我们的研究围绕两个判断展开。编译器先要根据数据依赖、输入形状和调用方能看到的输出，判断哪些改写能保持程序语义。再把搬运、同步和格式转换的开销计入整张计算图，才能判断哪种实现值得采用。

## 从 LLVM IR 到异构算子

最初，我们想研究[源程序中的语义信息如何影响 LLVM IR 优化](archive/text/选题.md)。我们用 [11 个 C 程序](archive/analysis/README.md)对照 LLVM IR 和 GCC GIMPLE，观察分支合流处的 φ 节点、常量传播和死代码消除。一个反复出现的问题是，**一个值算出来之后，还有谁会用它？**

选题转向 AI 算子的一个契机是 [CANNJudge 上的 ICT 竞赛](https://cannjudge.cn/public/ictcompetition)。我们想从编译器的角度理解算子优化。开发者改动分块、搬运顺序或存储布局时，编译器能自动完成哪些变换？哪些选择还需要开发者提供信息，或在目标设备上实测？

我们先从 [CPU 线性层实验](analysis/linear/README.md)入手，把“谁还在使用这个值”变成了一组可以观察的对照。令 `T = XW`，`Y = ReLU(T + b)`，只改函数的返回值，再检查 [TorchInductor 生成的程序](analysis/linear/inductor/README.md)。

<p align="center">
  <img src="report/figures/fx-return-comparison-vertical.png" width="590" alt="两张由上向下的 FX 图。只返回 Y 时矩阵乘与偏置合并为 addmm，同时返回 T 和 Y 时 mm 的输出还连到返回节点。">
</p>

只返回 `Y` 时，TorchInductor 把矩阵乘和加偏置合成 `addmm`。同时返回 `T` 和 `Y` 时，原始乘积必须保留，生成的程序调用 `mm`，随后在一个循环中完成加偏置和 ReLU。图中红线标出的这次额外使用，也启发了后面的布局实验。

## 最终选题与四组实验

最终，我们选择比较 **CUDA C++ 与 Ascend C 如何表达调度，以及这些表达给编译优化留下了哪些空间**。实验平台包括 NVIDIA RTX 5060 Ti、H200 和昇腾 910B3。下表比较同一设备上的不同实现。

| 编译问题 | 改变了什么 | 在本组实验中观察到了什么 |
| --- | --- | --- |
| [向量加法](analysis/models/firmus-h200/tile-sweep/summary.csv) · 搬运能否提前？ | 保持两个缓冲槽，改变下一块的搬入时机，再单独[改变同步范围](analysis/models/ascend/tile-sweep/summary.csv)。 | 每任务处理 32 至 256 块时，H200 预取加速约 3%，RTX 接近持平。910B3 在 32、64 块时略慢，在 128、256 块时更快。 |
| [Softmax](analysis/models/ascend/followup/results/timing-summary.txt) · 边界判断能否删除？ | 对比通用入口与已知行宽的专用入口，再按运行时行宽分派。 | 满行特化对单个内核影响很小。在 910B3 人工混合宽度序列中，按三种宽度分派使整批墙钟时间折算的每请求均值从 24.67 降至 15.33 μs。 |
| [线性层](analysis/linear/ascend/README.md) · 能否省去中间张量写回？ | 改变是否返回原始乘积，对比分开执行与融合执行。 | 在 910B3 上，归约长度为 16 且只返回激活结果时，融合在纯 Vector 路径加速，在 Cube 与 Vector 协作路径减速。 |
| [动态权重](analysis/models/firmus-h200/layout-graph/README.md) · 应选哪种布局？ | 比较全程行优先（ND）、独立转换到分块布局（NZ）、上游直接生成 NZ，再增加返回 ND 的要求。 | H200 窄列读取的最佳方案随返回要求改变。[910B3 的分阶段计时](analysis/linear/ascend/layout/followup/results/paired-summary.txt)显示，读 NZ 节省的时间小于上游重排的代价。 |

### 多返回一个张量的代价

在 H200 上，上游逐元素计算 `W = U + V`，下游只读取若干窄列。下表给出从生成权重到完成读取的[整图耗时](analysis/models/firmus-h200/layout-graph/summary.csv)，每格为 75 批计时的中位数，单位为 μs。

| 调用方要求 | 全程 ND | 先写 ND 再转 NZ | 上游直接写消费布局 |
| --- | ---: | ---: | ---: |
| 只返回下游结果 | 121.61 | 193.81 | **104.44**（只写 NZ） |
| 还要返回 ND 权重 | **121.59** | 193.82 | 160.28（同时写 ND 和 NZ） |

增加返回值后，只写 NZ 已经无法满足接口。上游可以同时生成两份权重，但多写一份的代价超过了读取收益。我们把这一步判断写进[小型图改写器](code/models/cuda/layout-graph/rewrite.py)，先排除不满足输出要求的方案，再按实测整图时间排序，并保存[改写前后的 IR](analysis/models/firmus-h200/layout-graph/rewrite-ir.txt)和[设备回放结果](analysis/models/firmus-h200/layout-graph/replay-checks.txt)。

这里有三类证据。TorchInductor 的生成代码展示了编译器实际做出的改写。CUDA C++ 与 Ascend C 的手写对照测量具体实现的代价。布局选择由项目中的改写器完成，结果只适用于所测设备、形状和候选实现。

## 仓库导航

| 目录 | 内容 |
| --- | --- |
| [report/](report/) | 中文报告、[LaTeX 主文件](report/main.tex)、[插图与 SVG 原稿](report/figures/)和绘图脚本 |
| [code/models/](code/models/) · [analysis/models/](analysis/models/) | 向量加法、Softmax、共享内存重排和 H200 布局实验的代码、计时与校验记录 |
| [code/linear/](code/linear/) · [analysis/linear/](analysis/linear/) | 线性层融合、TorchInductor 生成代码、昇腾矩阵乘与布局实验 |
| [archive/](archive/) | 本次整理前 GitHub [`main` 的完整快照](https://github.com/feitianduowen/CS323_research_report/tree/149d2c075eb2b3b68d723250d3c2856b9a93a8e0)，包括早期选题、[SSA 实验](archive/code/ssa/)、[编译产物](archive/output/)和旧版报告 |

复算已有结果无需重新申请 GPU 或 NPU。可从[复现说明](report/README.md)中的 H200 向量加法示例开始。编译 PDF 时请保持 `report/` 与 `analysis/` 同级。这里发布的是课程项目整理版，AI 工具的使用范围见报告附录 C。
