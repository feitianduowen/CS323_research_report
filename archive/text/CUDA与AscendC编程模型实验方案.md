# CUDA 与 Ascend C 编程模型调查：实验方案

**正文建议采用三个算子：向量加法讲搬运与等待，逐行 Softmax 讲 Shape 特化，已有的 MatMul + Bias + ReLU 讲调度代价。** 三项均已有 CUDA 与 Ascend C 真机结果。2026-11-25 已核验 910B3 独占队列的 Add 和 Softmax 对照。每节可先给出数学定义，再指出 CUDA C++ 和 Ascend C 分别把哪项决定交给程序员、Host 或编译器。[CUDA 实验结果](../analysis/models/cuda/README.md) · [Ascend C 实验结果](../analysis/models/ascend/README.md) · [选题原稿](<从 CUDA 到 Ascend C：AI 算子编程模型的演进与设计权衡.md>)

## 先用好已有实验

| 仓库已经有什么 | 本报告可以引用什么 | 仍需补的证据 |
|---|---|---|
| RTX 5060 Ti、CUDA 13.2 的 FP32 线性层融合实验，有输出校验、计时、启动轨迹和反汇编 | 同一矩阵乘保留或省去中间结果时，全局写指令及 kernel 数怎样变化。[CUDA 报告](../analysis/linear/cuda/README.md) · [启动与访存对照](../analysis/linear/cuda/controls/README.md) | 现有自写矩阵乘使用共享内存和同步分块。要研究异步流水线，还要改变拷贝与等待的位置。 |
| Ascend 910B3、CANN 9.0.0 的 Vector 和 Cube + Vector 两条线性层路径，有校验、计时和 msprof 记录 | 很适合回答 Q4。以 K=16、单输出为例，融合后 Vector 路径从 12.719 降至 10.618 μs，混合路径却从 39.877 升至 44.567 μs。结合结果块大小、后处理和同步位置解释为何需要考虑调度代价。[昇腾报告及源码入口](../analysis/linear/ascend/README.md) | 这些变体同时改变了融合边界和后处理组织。它们无法单独给出双缓冲收益，也没有对照动态 Shape 分派。 |
| 选题中记录了 910B 系列上的三个比赛案例 | 用案例解释实际的优化决定，尤其是失败路径和浮点契约。 | 原稿中的案例 A 标注 CANN 9.1.0，与上述线性层实测版本不同。引用细节时应补上相应版本的源码、宏展开或测试记录。 |

Q1 的线程、AI Core、存储层次与抽象层级可用手册和已有代码说明。新增设备时间优先投给 Q2、Q3。

## 实验一：搬运下一块时，能否计算当前块？（Q2、Q4）

**算子与对照。** 采用 FP32 向量加法 `z[i] = x[i] + y[i]`。两路输入、一路输出，每个元素没有跨 tile 依赖，适合把注意力集中到缓冲区的所有权和等待位置。每个 CUDA 线程块或昇腾任务块连续处理多个 tile。固定每个平台内的 tile 长度、任务数、两路输入的搬运方式及输出策略。CUDA 另保留直接从 global 读取并写出的自然实现作为参照：Add 的输入只使用一次，显式中转 shared 的代价也值得报告。[昇腾官方双缓冲 Add 示例](https://www.hiascend.com/document/detail/en/CANNCommunityEdition/910/programug/Ascendcopdevg/docs/en/guide/operator_practice/simd_operator_impl/vector_programming/doublebuffer_scenario.md)

| 版本 | CUDA C++ | Ascend C | 要观察的差异 |
|---|---|---|---|
| A：一块缓冲，串行 | global → shared，等待完成后计算，再复用缓冲 | GM → UB，搬入完成后执行 Vector 计算，再复用缓冲 | 建立相同结果与串行时序基线 |
| B：两块缓冲，串行 | 与 C 使用同一异步拷贝 API、两块 shared 缓冲；每轮等待本块，计算完成后才提交下一块 | 与 C 使用同一组 DataCopy、队列和双缓冲配置；调整提交及等待顺序，使相邻轮串行 | B 与 A 的差值可能含资源占用和实现差异 |
| C：两块缓冲，流水 | 预取第一块；提交下一块后计算已就绪的当前块；末尾排空 | 用 TPipe/TQue 管理本地缓冲；先安排后续 tile 搬入，再消费已就绪 tile，记录何时允许复用 | **主对照 B 与 C**。两者占用相同的缓冲空间，差别集中在调度 |

**最小输入。** 每个任务分别处理 1、2、32 个 tile，观察单块、启动与排空、稳态三种情况；每个规模内部比较 A/B/C。使用正负混合的可精确表示的小整数，以 CPU 结果逐元素校验。分别记录输入和输出缓冲的实际字节数、每任务的工作量。Add 计算很短，即使具备重叠条件，也可能测不到净加速。

**证据与判断。** 对照代码标出两条依赖：搬入完成后才能消费，消费结束后才能覆盖。CUDA 保存 PTX/SASS 中的异步拷贝与等待位置，昇腾保存队列、搬运与同步的源码及可取得的编译产物。另采一次目标设备支持的流水或停顿指标，注明指标含义。单个 kernel 的起止时间只能证明总耗时变化；有设备内部时序或相应计数器支持时，再报告实际重叠。若 C 未加速，仍可交付依赖图、资源用量与 B/C 时间差。[CUDA 异步拷贝](https://docs.nvidia.com/cuda/archive/13.1.1/cuda-programming-guide/04-special-topics/async-copies.html) · [Ascend C 双缓冲](https://www.hiascend.com/document/detail/en/CANNCommunityEdition/910/programug/Ascendcopdevg/docs/en/guide/technical_appendix/concepts_and_terms/performance_optimization/DoubleBuffer.md)

## 实验二：Shape 何时成为编译器可用的信息？（Q3、Q4）

**算子与对照。** 在 FP32 矩阵的每一行计算稳定 Softmax：先求行最大值 m，再算各元素的 exp(x−m)，最后除以本行指数和。尾部无效元素若进入最大值或求和，会改变整行输出。这使“哪些尾部检查可被编译器消除”成为有正确性后果的问题。取固定行数 256、固定物理行容量 B=256 个元素，比较逻辑行宽 N=127、128、255、256；按相同物理步长分配并分别记录 N 和 B。待测范围仅涵盖单行能放入本地存储的情形。

| 版本 | CUDA C++ | Ascend C |
|---|---|---|
| 通用版本 | Host 传 N；设备按运行时 N 屏蔽无效列，使用固定 B 的归约树 | TilingData 提供实际行宽；设备端按 N 处理无效列，采用固定的归约与归一化步骤 |
| 特化版本 | Host 按 N==B 选择 `kernel<FullRow>` 实例；完整行可省去尾部屏蔽 | Host 按相同谓词选 TilingKey 或模板路径；完整行可省去屏蔽，带尾路径继续传 N |

**正确性与归因。** 对同一 N，通用版和特化版共用归约次序、指数精度、物理行步长和任务映射。有效输入包括全负行、相等值和相差较大的 logits；将物理填充区设为较大的正数，以暴露漏屏蔽。对每行有效列与减最大值的 CPU FP64 参考作逐元素容差校验，并检查行和接近 1。无效列可以用负无穷参与最大值归约，其指数贡献为零。Triton 教程用于理解行归约和 mask，GPU 实验仍用 CUDA C++；华为 SoftMax API 用于核对物理与原始 Shape，两个被计时版本应共用同一级别的归约实现。[Fused Softmax 教程](https://triton-lang.org/main/getting-started/tutorials/02-fused-softmax.html) · [CANN 9.0 系列 SoftMax 接口](https://www.hiascend.com/document/detail/en/CANNCommunityEdition/900/API/ascendcopapi/atlasascendc_api_07_0754.html)

**记录四类事实。**

1. 编译期：保存实例化组合、编译参数、设备代码段大小；检查整除路径是否仍有尾块判断。若通用版也消除了部分检查，保留该结果。
2. Host 运行期：记录 N、选中的入口或 key、实际 TilingData 字段及大小。将 Host 参数准备与路径选择单独分批计时，说明是否包含框架调用或日志。
3. Device 运行期：对同一个 N 比较设备 event 时间，并检查设备代码中仍然存在的长度读取、分支或谓词指令。只有源码时，就标明“源码分派”，保留机器级结论待核。
4. 设计代价：列出新增版本数、设备代码大小变化，以及为尾块新增的测试路径。TilingKey 与设备二进制的映射以构建产物为准；Host 已知 N 本身不足以证明 N 成为了设备编译期常量。

**交付物。** 一张“编译期 → Host → Device”决策表，加一对相同 Shape 下的代码摘录。即使两个版本耗时接近，只要能定位判断在哪一阶段发生，以及为此增加了多少代码，实验就回答了 Q3。[华为 Tiling 模板编程](https://www.hiascend.com/document/detail/en/CANNCommunityEdition/910/programug/Ascendcopdevg/docs/en/guide/programming_guide/advanced_programming/aclnn_operator_development/host_tiling_implementation/tiling_template_programming.md) · [已有 Host Tiling 示例](../code/linear/ascend/cube_setup.cpp)

## 正文第三个案例：用已有线性层回答设计代价（Q4）

| 案例取舍 | 放入报告的证据与理由 |
|---|---|
| **正文：MatMul + Bias + ReLU** | 使用前表已有的两端结果。画出一个结果块从累加、加偏置到 ReLU 的路径，并标出何时写回全局内存。CUDA 与昇腾 Vector 的所测融合版本加速，昇腾 Cube + Vector 的所测融合版本减速。用同一算子给出两个方向的观测，再结合块大小、同步与任务轨迹解释原因和证据边界。 |
| **可选附录：StridedSliceGrad** | 若能拿到原始控制流，保留“后缀字段在每条读取路径上都先被重建”的短例，展示程序优化的合法性。该结论依赖专用结构体布局和失败路径，作为 CUDA 与昇腾的共同主案例会额外引入较多背景。原稿的 4.98% 只适用于组合改动。 |
| **其余团队案例** | QuantUpdateScatter 的元数据读取适合回答特定 CANN 版本的问题；SyncBatchNormGatherStats 适合讲舍入契约。报告篇幅有限时，两者仅在讨论相应问题时引用已有证据。 |

## 执行顺序与交付标准

1. **先整理线性层。** 从两端现有记录各选一段代码、一份轨迹和一组同平台数据，明确哪个结论来自计时，哪个来自代码检查。
2. **再做两项主实验。** 本地 RTX 5060 Ti 可承担 CUDA 侧。昇腾侧优先复用已验证的 910B3 环境并记录实际 CANN 版本；若暂时无设备，在结果表里明确区分官方示例、静态编译结果和设备实测，延迟栏留待实测。
3. **统一测量。** 输入驻留设备，预热后随机交错执行变体；可沿用已有实验的 3 个独立进程、每进程 25 轮配对测量，报告批次中位数及进程间变化。固定同一平台内的精度、编译选项和输入；正确性、Host 分派计时、设备计时与 profiling 分开运行。跨平台比较依赖、分派和资源管理方式，各自用平台内对照报告收益。
4. **收敛到三张图。** Add 画输入块搬运、等待和缓冲复用时间线；Softmax 画行宽从 Host 判定到 Device 屏蔽或省去屏蔽的过程；线性层画分开与融合两种执行路径，并附各后端的实测时间。
