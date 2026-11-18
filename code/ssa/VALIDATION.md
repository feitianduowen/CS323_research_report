# 本地验证记录

2026 年 11 月 18 日，在 Ubuntu WSL、Clang/opt 18.1.3、GCC 13.3.0 上执行：

```sh
python3 code/ssa/run.py --clang clang-18 --opt opt-18 --gcc gcc \
  --out output/ssa-validation-20261118
```

结果：11 个案例全部通过；88 个 LLVM 阶段产物、33 个 GCC 编译产物，共 121 个可执行正确性检查，累计 70,356 次输入检查通过。LLVM 原始 IR 验证和各 pass 的 `-verify-each` 检查通过。这里的输入次数包含不同编译产物的重复覆盖，不代表 70,356 个独立输入。

产物保存在仓库根目录 `output/ssa-validation-20261118/`，包括实际工具版本、命令、源码哈希、正确性表及阶段 IR。此记录描述一次本地验证，不涵盖所有编译器版本和硬件。

## 已观察到的机制

- `01_phi_same`：mem2reg 后存在合流 PHI；SCCP 将返回值推导为 14，但仍留有分支；随后 simplifycfg 清理控制流。
- `05_dead_chain`：从 SSA 单独运行 ADCE 后，加法、乘法、异或链被删除，仅返回输入 x。
- `07_loop_fixed`：所选 SCCP/CFG/ADCE 流水线仍保留循环及两个循环入口 PHI。这不是完整 O2 流水线，也不能证明 LLVM 无法化简该循环。
- `09_memory_alias` 与 `10_memory_restrict`：在组合流水线后，普通版本保留最终 load；restrict 版本具有 noalias 参数并直接返回 3。这里只将结果归因于组合流水线，不断言是其中某一个 pass 单独完成。
- `11_redundant`：GVN 将两次相同加法合并，并将异或结果化为零；该阶段仍留下一个无用加法，说明冗余消除不等于所有死代码都已清理。

建议先阅读 01、05、11 三个案例，再扩展到循环和内存。报告使用上述观察时应同时附上对应 IR 阶段，而不是只引用本记录。
