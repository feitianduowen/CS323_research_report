# TorchInductor 会如何融合 MatMul、BiasAdd 和 ReLU？

在 i9-14900HX 上用 PyTorch 2.7.1+cpu 的 TorchInductor 编译并运行了四张静态 FP32 图。**两个形状都观察到了融合边界随图输出改变。** 只返回 Y 时，编译器把偏置并入矩阵乘调用，再就地执行 ReLU。同时返回 T 和 Y 时，编译器保留原始乘积，把偏置和 ReLU 放进同一个后处理循环。四个案例在生成的调用代码中都分为两步。

| 形状 M×K×N | 图输出 | 生成的执行顺序 | 调用代码中可见的整层输出缓冲区 |
|---|---|---|---|
| 256×16×512 | Y | `addmm(b,X,W)` → 原地 ReLU | 1 个，先存带偏置的结果，再存 Y。[生成代码](results/k16-single/output_code.py) |
| 256×16×512 | T、Y | `mm(X,W)` → 合并的 BiasAdd + ReLU 循环 | 2 个，分别保存 T、Y。[生成代码](results/k16-dual/output_code.py) |
| 256×512×512 | Y | `addmm(b,X,W)` → 原地 ReLU | 1 个，先存带偏置的结果，再存 Y。[生成代码](results/k512-single/output_code.py) |
| 256×512×512 | T、Y | `mm(X,W)` → 合并的 BiasAdd + ReLU 循环 | 2 个，分别保存 T、Y。[生成代码](results/k512-dual/output_code.py) |

## 如何从 IR 确认

**单输出。** 输入 FX 图包含 `aten.mm → aten.add → aten.relu`。变换后，前两个节点成为 `aten.addmm`。调度 IR 中，外部调用的输出缓冲区只有 ReLU 这个使用者。生成代码先调用 `extern_kernels.addmm(..., out=buf0)`，随后复用同一块内存执行 `cpp_fused_relu_0` 并返回 Y。因此在 Inductor 可见的调用边界上无需单独保存原始乘积 T。这里的证据只覆盖外部库的调用与返回值，库内部的微内核和临时空间没有展开。[输入 FX 图](results/k16-single/fx_graph_readable.py) · [变换后 FX 图](results/k16-single/fx_graph_transformed.py) · [调度 IR](results/k16-single/ir_post_fusion.txt) · [生成代码](results/k16-single/output_code.py)

**双输出。** 变换后 FX 图仍返回 `(mm, relu)`。调度 IR 明确列出 `buf0` 的两个使用者，即后处理节点和图输出 `OUTPUT`。同一个循环依次读取 T 和按列广播的偏置、执行 `ops.add` 和 `ops.relu`、写入 Y。生成代码只调用一次 `extern_kernels.mm`，随后将 T 和偏置传给 `cpp_fused_add_relu_0`，最后返回两个独立缓冲区。这样既保留 T，也省去了完整的带偏置中间数组 U。[变换后 FX 图](results/k16-dual/fx_graph_transformed.py) · [调度 IR](results/k16-dual/ir_post_fusion.txt) · [生成代码](results/k16-dual/output_code.py)

四个案例各自的 `ir_pre_fusion.txt` 和 `ir_post_fusion.txt` 内容相同。双输出的加法与激活在调度器的 pre-fusion 快照中已经处于同一个循环，因此这些产物能确定最终融合边界，不能把该变化归因到这两次快照之间的某个 pass。[双输出的 pre-fusion IR](results/k16-dual/ir_pre_fusion.txt) · [PyTorch 官方调试产物说明](https://docs.pytorch.org/tutorials/intermediate/inductor_debug_cpu.html)

## 与原实验的关系

原实验中的 D、D2 都在矩阵乘输出块完成归约后立即加偏置、激活。TorchInductor 在这四个案例中生成了不同的边界。它同样利用图的输出使用关系，但分别选择了“矩阵乘与偏置合并调用”和“偏置与激活合并循环”。这为报告提供了真实后端的实例。本次检查关注 IR 结构与输出正确性；原实验中 D、D2 的加速比只适用于原生成器，不能直接套用到 TorchInductor。[原实验](../README.md)

## 正确性与复现

四个案例均通过完整输出校验。每个输出含 131,072 个 FP32 元素，在相同形状的单、双输出案例间复用相同的 X、W、b，以 FP64 矩阵乘、偏置和激活为参考，逐元素检查随归约长度和输入幅值调整的绝对误差界。四个案例中，Y 的最大绝对误差为 1.24×10⁻⁵，双输出 T 的最大绝对误差为 1.16×10⁻⁵。两张图的 Y 在 K=16 时最大差为 0，在 K=512 时最大差为 3.81×10⁻⁶。[各案例数值与版本](results/manifest.json)

使用 Windows x64、Python 3.13.14 和 PyTorch 2.7.1+cpu，固定 CPU 张量、单线程、静态形状和 FP32 最高矩阵乘精度。图由普通的 `@`、`+`、`relu()` 写成，调用 `torch.compile(backend="inductor", fullgraph=True, dynamic=False)`。在已加载 x64 MSVC 工具链的开发者终端中，从仓库根目录执行下列命令，新目录将保存每个案例的输入及变换后 FX 图、调度前后 IR、生成代码和校验结果。存档副本已将机器专属路径简化，复现时由编译器重新生成内核。[实验脚本](../../../code/linear/inductor/run.py)

```powershell
python code/linear/inductor/run.py output/inductor-repeat
```
