# LLVM IR 与异构计算优化研究

CS323 research report。研究重点是源程序中的语义信息如何影响 LLVM IR 优化，以 CPU 向量化和 GPU offloading 为主要案例，NPU 为可选拓展。

- [原始选题与扩展方向](text/选题.md)
- [参考论文和开源仓库](references/阅读与代码清单.md)
- [硬件与实验计划](text/实验计划.md)
- [难点与创新方向](text/难点与创新.md)
- [课程要求](text/要求.md)

当前内容为研究准备和可执行计划，尚无实测性能结论。建议先完成 CPU 与单张 A800 的实验，再在 H200 上验证关键结论。

`code/` 存放实验实现；`output/` 存放本地运行产物；经脱敏、整理的最终数据可放入 `results/` 并提交。`text/password` 是本地私密配置，已由 `.gitignore` 排除。原来没有前导点的 `gitignore` 已更名并完善为 Git 生效的 `.gitignore`。
