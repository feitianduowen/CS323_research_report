# SSA 优化比较实验

对应 [session2.md](../../text/session2.md)。目标是观察 SSA 表示、常量传播、死代码消除与冗余计算消除的过程，并比较 LLVM IR 与 GCC GIMPLE SSA。无需 GPU、MPI、第三方 Python 包，也不对这些小函数强行测速。

## 案例和对照

所有文件使用同一个函数接口 `example(x, flag, p, q)`，各自独立编译。部分参数故意不用，以便共用测试驱动。代码采用 32 位 `unsigned`，溢出按模 2^32 定义，避免把有符号溢出的未定义行为误认作优化收益。

| 文件 | 控制变量与观察问题 |
|---|---|
| `01_phi_same.c` | 两条路径都产生 7：mem2reg 是否直接化简 PHI？后续 SCCP 还能做什么？ |
| `02_phi_different.c` | 两条路径产生 7 和 9：未知条件下不能将结果认定为单一常量。 |
| `03_known_edge.c` | 前一处合流得到常量，再决定后一处分支；追踪可执行边与常量信息。 |
| `04_unknown_edge.c` | 合流值为 3 或 4：保留输入相关行为，作为前一例的对照。 |
| `05_dead_chain.c` | 计算链无使用者：从 SSA 直接运行 ADCE，观察删除哪些定义。 |
| `06_live_chain.c` | 完全相同的计算链参与返回结果：不能简单删除。 |
| `07_loop_fixed.c` | 固定 4 轮累加：观察入口和回边 PHI；不预设 SCCP 可以求出最终常数。 |
| `08_loop_runtime.c` | 循环次数为 `x & 15`：观察循环携带的数据流与运行时边界。 |
| `09_memory_alias.c` | 写 p、写 q、读 p：p/q 重叠和不重叠都合法，返回值不同。 |
| `10_memory_restrict.c` | 相同操作，增加不重叠承诺；只测试合法的不重叠调用。 |
| `11_redundant.c` | 两次相同表达式后异或：观察 GVN 如何识别冗余并进一步化简。 |

这些是待观察问题，不是固定的优化结果断言。前端可能先折叠常量；mem2reg 自身也会简化部分 PHI。即使某个预期变化提前发生，也必须按实际阶段归因。循环求和若没有化简，可能只是所选流水线没有循环相关优化，不能据此声称 LLVM 不会优化。

## 运行

推荐 Linux 或 WSL，要求 Python 3.9+、GCC、同一主版本的 Clang 与 opt（建议完全相同发布版本）。Windows 原生工具链也可以通过完整路径指定，但需自行具备正常的头文件和链接器环境。脚本不会自动安装软件或连接远程服务器。

在仓库根目录运行：

```sh
python3 code/ssa/run.py --clang clang-18 --opt opt-18 --gcc gcc
```

当前 Windows 工作区也可从 PowerShell 调用已配置好的 Ubuntu WSL：

```powershell
wsl -d Ubuntu -- bash -lc 'cd /mnt/d/comp_sci/CS323/report && python3 code/ssa/run.py --clang clang-18 --opt opt-18 --gcc gcc'
```

先看一个案例：

```sh
python3 code/ssa/run.py --clang clang-18 --opt opt-18 \
  --case 01_phi_same --out output/ssa-first
```

只运行其中一个编译器：

```sh
python3 code/ssa/run.py --backend llvm --clang clang-18 --opt opt-18
python3 code/ssa/run.py --backend gcc --gcc gcc
```

`--out` 必须是不存在的新目录，脚本拒绝覆盖已有实验。指定多个 `--case` 可运行子集。默认同时要求两套编译器，不会悄悄跳过缺失的工具；Clang/opt 主版本不匹配时停止。错误会使运行返回非零，产物的 manifest 状态标为 failed。

## LLVM 实验结构

```text
00_raw ──mem2reg──> 01_ssa ──sccp──> 02_sccp
                       │                │
                       │           simplifycfg
                       │                ↓
                       │             03_cfg ──adce──> 04_final
                       ├──adce──────────────────────> 05_adce_only
                       ├──gvn───────────────────────> 06_gvn_only
                       └──instcombine,gvn,adce───────> 07_memory
```

前三条独立优化支线从相同的 `01_ssa` 出发，避免将 SCCP 已经删除的计算归功于 ADCE。`07_memory` 是组合流水线，只能将变化归给组合，不能单独归因于其中某个 pass。

初始命令使用 `-O0 -Xclang -disable-O0-optnone -fno-discard-value-names`。保留变量名便于阅读，同时避免 optnone 阻止优化。**raw LLVM IR 本身已满足 SSA；mem2reg 提升的是符合条件的栈局部变量，不是开启某种“SSA 模式”。**

每个变换使用 `-verify-each` 检查合法性；每阶段 IR 都单独编译成可执行文件并进行测试。LLVM 对象用 `-O0` 生成，避免另一个高优化流水线掩盖阶段变化；最终机器代码仍会经过必要的后端 lowering，研究阶段以保存的 IR 为准。

内存两例额外输出 `memoryssa-analysis.txt`，它是分析结构，不是把 LLVM IR 换成了另一种 SSA 语言。`restrict` 仅提供语义承诺，不应人为给指令补不成立的 noalias 属性。

## GCC 对比方法

在 `-O1` 下使用 `-fdump-tree-all -fdump-tree-all-graph` 保存完整 GIMPLE 阶段及可生成的控制流图，另测试 `-O0` 和 `-O2` 的行为。用 `gcc_dump_index.csv` 找到实际版本中的 gimple、ssa、ccp、dce、fre、optimized 等文件；不同版本可能有不同名称和次序。

GCC dumps 是同一次编译中逐阶段观察，并非独立执行每个阶段。正确性测试覆盖 GCC 的 O0/O1/O2 完整编译产物，不声称逐个执行了 GIMPLE dump。不要把 GCC O1 与手工 LLVM 流水线当成同等优化级别，也不要把 GCC pass 与 LLVM pass 强行一一对应。

## 正确性与输出

`test_driver.c` 使用独立期望表达式，覆盖边界值、两条分支、循环零次/多次及固定种子的 500 个伪随机输入。普通案例每个产物检查 533 次；内存 alias 案例加测重叠输入，共 1066 次。除了返回值，还验证 p/q 的写入副作用。有限测试是回归证据，不是形式化等价证明。

| 产物 | 用途 |
|---|---|
| `manifest.json` | 工具版本、案例与脚本哈希、流水线、运行状态 |
| `commands.json` | 实际命令参数和工作目录，未经过 shell 字符串拼接 |
| `correctness.csv` | 各阶段/优化级别的实际测试状态 |
| `llvm_metrics.csv` | IR 指令、PHI、分支、load/store 等数量，辅助定位变化 |
| `gcc_dump_index.csv` | GCC 实际生成的 dump 文件索引 |
| 每案例的 `llvm/*.ll`、`*.diff` | 阶段 IR 及相对其直接父阶段的差异 |
| 每案例的 `llvm/*.dot` | 当前案例集的基本块与分支边，可用 Graphviz 渲染 |
| 每案例的 `gcc/` | GIMPLE、控制流图、编译/执行日志 |

LLVM 指令计数和 CFG 导出是针对当前简单案例的文本辅助工具，不是通用 IR parser；不支持任意 switch、异常处理或多行指令扩展。差异文件也可能含 ModuleID 等非语义变化。计数不能直接衡量 LLVM/GCC 的优劣，结论仍须逐条阅读 IR。

生成文件默认在被 Git 忽略的 `output/`。日志含本地工具路径，公开前应脱敏；不读取 `text/password`，也不包含任何远程账号配置。

## 报告取证顺序

1. 对照 01/02，标注变量唯一定义、PHI 的前驱和值，以及 PHI 首次消失的位置。
2. 对照 03/04，说明常量与可执行分支的联系；查看 SCCP 和 simplifycfg 各自产生的变化。
3. 对照 05/06 与 11，解释 ADCE 的活性传播和 GVN 的冗余识别，避免混淆三个算法。
4. 用 07/08 解释回边 PHI；用 09/10 说明普通值 SSA 对内存问题的局限。
5. 读取对应 GCC dumps，比较表示与过程，而不是仅比较最终指令数。

参考：[LLVM Passes](https://llvm.org/docs/Passes.html)、[GCC dump 选项](https://gcc.gnu.org/onlinedocs/gcc/Developer-Options.html)、[GCC SSA](https://gcc.gnu.org/onlinedocs/gccint/SSA.html)、[LLVM MemorySSA](https://llvm.org/docs/MemorySSA.html)。
