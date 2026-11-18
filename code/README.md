# 实验代码目录

当前研究以 `text/session2.md` 为准：**SSA 如何支持有效优化，比较 LLVM 与 GCC**。

- [SSA 实验代码与操作说明](ssa/README.md)：11 个 C 案例、逐阶段 LLVM IR、GCC GIMPLE dumps、正确性检查。
- `outdated/`：保留原有矩阵乘及 Firmus 多卡草稿，不属于当前实验。

运行产物默认写入仓库根目录的 `output/ssa-时间戳/`，不自动提交。旧 GPU 实验计划不作为本次代码的执行范围。
