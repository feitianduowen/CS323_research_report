# 针对 选题.md 搜索我们可以参考和学习的论文以及开源的代码仓库 2. 你查看我们的已有的硬件 password 分析…

> 1. 针对 [选题.md](text/选题.md) 搜索我们可以参考和学习的论文以及开源的代码仓库  2. 你查看我们的已有的硬件 [password](text/password) 分析我们针对 [选题.md](text/选题.md) 可以开展哪些实验 ，给出一个可以实行的实验计划，以及预估耗时（范围）。3. 完成 [gitignore](gitignore) 并把 report文件夹提交到[https://github.com/feitianduowen/CS323_LLVM_IR_report](https://github.com/feitianduowen/CS323_LLVM_IR_report)

<details><summary>14 previous messages</summary>

> Stream error
>
> Reconnecting 2/5
> request timed out
>
> 告诉我我们这篇报告想做好的难点在哪以及什么方面可以做出创新性
>
> Stream error
>
> Reconnecting 3/5
> request timed out
>
> Stream error
>
> Reconnecting 5/5
> request timed out
>
> 我会先阅读选题和硬件信息，再查找论文与代码，结合可用资源分析难点、创新方向和实验计划，并整理好忽略规则后提交仓库。硬件文件中的密码或密钥会排除在提交之外。
>
> <details><summary>Ran 3 commands, searched the web</summary>
>
> - Ran `Get-Content -LiteralPath 'text/选题.md'; Get-ChildItem -Force; git status --short; Get-Content -LiteralPath 'gitignore'`
>
> - Ran `Get-Content -LiteralPath 'text/password' | Where-Object { $_ -match 'GPU|CPU|NVIDIA|AMD|Intel|RTX|Tesla|A100|H100|GB|内存|显卡|处理器|核|系统|Linux|Ubuntu' -and $_ -notmatch 'password|passwd|密码|ssh|@|token|secret' }; rg --files -g '!password' -g '!output/**'; git rev-parse --show-toplevel; Get-Command gh -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source; Get-ChildItem -Path .,..,../.. -Filter AGENTS.md -Force`
>
> Searched the web for `"Leveraging LLVM OpenMP GPU Offload Optimizations for Kokkos Applications" ...`
>
> - Ran `$s = Get-Content -Raw -LiteralPath 'text/password'; $s = $s -replace '(?im)^.*(?:password|passwd|密码|ssh|token|secret|用户名|账号|端口|地址|host|user).*$','[连接或凭据已隐藏]'; $s = $s -replace '\b(?:\d{1,3}\.){3}\d{1,3}\b','[地址已隐藏]'; Write-Output $s; Get-Content -LiteralPath 'text/要求.md'; Get-Content -LiteralPath 'text/概念.md' -TotalCount 30; git ls-remote https://github.com/feitianduowen/CS323_LLVM_IR_report.git; Get-Item D:/AGENTS.md,D:/comp_sci/AGENTS.md -ErrorAction SilentlyContinue`
>
> Searched the web for `"A Microbenchmark Framework for Performance Evaluation of OpenMP Target Offloading" github ...`
>
> </details>
>
> 最关键的难点已经明确：要把性能差距解释到“数据搬运、运行时开销、LLVM 生成代码”这三个层面，而不只是画 OpenMP 与 CUDA 的速度对比图。你们列出的 A800、H200 和 5090D 很适合做跨代 NVIDIA GPU 验证；但这不能等同于跨厂商可移植性验证。
>
> 我会把资料和分析整理成仓库中的研究文档，使用 write-page 技能遵循现有 Markdown 格式。另外，当前目录继承的是 `D:/` 的 Git 仓库，我会为 report 建立独立仓库，避免提交其他课程文件。
>
> <details><summary>Ran a command, searched the web</summary>
>
> - Ran `Get-Content -LiteralPath 'C:/Users/qq275/.codex/plugins/cache/openai-curated-remote/pages/0.1.26/skills/write-page/SKILL.md'; git ls-remote https://github.com/feitianduowen/CS323_LLVM_IR_report.git; Write-Output "remote_exit=$LASTEXITCODE"; Get-ChildItem -Force -Recurse -File | Select-Object FullName,Length`
>
> Searched the web for `https://github.com/UoB-HPC/BabelStream`
>
> </details>
>
> 我们的选题可以不必只限定于gpu
>
> 可以，这样更适合突出 CS323 的编译器主题。我建议把主线改成“LLVM IR 中的信息如何影响异构计算优化”，以 CPU 向量化和 GPU offloading 为两组实验；昇腾 NPU 作为可选扩展，先确认其工具链能否提供可分析的 IR。
>
> 这样既能研究跨平台的共同机制，也能把创新集中在一个具体问题：同样的算法，哪些源代码信息会保留到 IR、触发什么优化，又在哪些硬件上有效。
>
> <details><summary>Ran 2 commands, searched the web</summary>
>
> Searched the web for `LLVM 2004 compilation framework lifelong program analysis transformation paper llvm.org ...`
>
> - Ran `Get-Content -LiteralPath 'C:/Users/qq275/.codex/plugins/cache/openai-curated-remote/pages/0.1.26/skills/write-page/writing_quality.md' -TotalCount 160; git config user.name; git config user.email`
>
> Searched the web for `https://llvm.org/docs/Vectorizers.html`
>
> - Ran `git init -b codex/research-plan`
>
> </details>
>
> Viewed an image
>
> Stream error
>
> Reconnecting 5/5
> stream disconnected before completion: Transport error: network error: error decoding response body
>
> System error
>
> stream disconnected before completion: Transport error: network error: error decoding response body
> </details>

> 注意提交到GitHub上不要把账号密码传上去了

<details><summary>4 previous messages</summary>

> 会的。`text/password` 会留在本地，并由真正生效的 `.gitignore` 排除；提交前还会检查暂存文件是否包含该文件里的账号、密码和连接地址。公开文档只保留硬件型号、数量及实验所需配置。
>
> <details><summary>Created 7 files, edited a file, deleted a file</summary>
>
> - Wrote `./.gitignore` (+57 -0)
> - Wrote `./README.md` (+13 -0)
> - Wrote `./code/README.md` (+5 -0)
> - Deleted `./gitignore` (+0 -1)
> - Wrote `./output/README.md` (+3 -0)
> - Wrote `./references/阅读与代码清单.md` (+37 -0)
> - Wrote `./text/实验计划.md` (+90 -0)
> - Wrote `./text/选题.md` (+9 -1)
> - Wrote `./text/难点与创新.md` (+63 -0)
>
> </details>
>
> 已把扩展后的方向写入文档：核心是 CPU 向量化与 GPU offloading 的机制分析，NPU 作为有时间再做的支线。计划估计核心工作需要 **48–86 人时**，覆盖环境准备、实验、IR 分析和报告；目前尚未远程运行，因此没有把这些估计当成实测结果。
>
> 接下来检查提交内容和敏感信息，再推送 GitHub。
>
> <details><summary>Ran 5 commands</summary>
>
> - Ran `git remote add origin https://github.com/feitianduowen/CS323_LLVM_IR_report.git; git check-ignore -v text/password; git add .gitignore README.md text/选题.md text/概念.md text/要求.md text/hints.png text/实验计划.md text/难点与创新.md references/阅读与代码清单.md code/README.md output/README.md; git diff --cached --check; git diff --cached --stat; git status --short`
> - Ran `@'
> import pathlib, re, subprocess
> root=pathlib.Path.cwd()
> private=(root/'text/password').read_text(encoding='utf-8-sig')
> needles=set(re.findall(r'\b(?:\d{1,3}\.){3}\d{1,3}\b', private))
> for line in private.splitlines():
>     if re.search(r'密码|账号|账户|用户名|password|passwd|username|token|secret',line,re.I):
>         parts=re.split(r'[:：=]',line,maxsplit=1)
>         if len(parts)>1 and parts[1].strip(): needles.add(parts[1].strip())
>     if 'ssh ' in line:
>         needles.update(re.findall(r'[\w.-]+@[\w.-]+',line))
> paths=subprocess.check_output(['git','diff','--cached','--name-only','-z']).decode().split('\0')
> fail=[]
> for name in filter(None,paths):
>     if name=='text/password': fail.append((name,'private file staged'))
>     data=subprocess.check_output(['git','show',':'+name])
>     if name.endswith('.png'): continue
>     content=data.decode('utf-8-sig')
>     if any(x in content for x in needles): fail.append((name,'private value match'))
>     if re.search(r'-----BEGIN (?:RSA |OPENSSH |EC )?PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}',content): fail.append((name,'secret signature'))
> print('Staged files checked:',len(list(filter(None,paths))))
> print('Private comparison values:',len(needles))
> print('Sensitive matches:',len(fail))
> for name,kind in fail: print(name,kind)
> raise SystemExit(bool(fail))
> '@ | python -; git diff --cached --numstat`
> - Ran `git commit -m "Add LLVM research sources, experiment plan, and private-file exclusions"`
> - Ran `git push -u origin codex/research-plan:main`
> - Ran `git status --porcelain; git ls-remote origin refs/heads/main; git rev-parse HEAD; git ls-tree -r --name-only HEAD -- text/password; git check-ignore text/password`
>
> </details>
> </details>

已提交到 [GitHub 仓库 main 分支](https://github.com/feitianduowen/CS323_LLVM_IR_report)，提交号 `2679100`。

**账号密码未上传**：`text/password` 已排除，提交前检查了 11 个文件，未发现提取的私密账号、密码或地址。

选题建议扩展为：**LLVM IR 中的语义信息与性能优化——CPU 向量化和 GPU Offloading 的实证研究**。

做好报告的主要难点是：

- **解释性能原因**：用源码、IR、优化诊断和实际耗时建立证据链。
- **控制实验变量**：区分编译优化、数据搬运、运行时和硬件差异。
- **保证比较公平**：统一算法、精度与计时范围，避免把语义变化误当优化。
- **控制范围**：CPU + A800 做核心，H200 验证；5090D、NPU 作为扩展。

最值得尝试的创新，是找出**优化生效与失效的边界**：为什么同一项优化在某些规模有效、某些规模无收益；进一步建立并验证 CPU/GPU 执行选择规则。这属于可实现的课程研究贡献，是否具有论文级新颖性还需实验与文献对照。

已整理：

- [论文与开源代码清单](./references/阅读与代码清单.md)
- [硬件与实验计划](./text/实验计划.md)
- [难点与创新分析](./text/难点与创新.md)

核心计划预计 **48–86 人时**，两人分工且资源顺畅约 **5–8 个工作日**。目前完成的是研究准备与计划，尚未远程验证环境或运行实验。

> 你试一下 [matmul.cu](code/matmul.cu) 在firmus上能跑吗，如果不行你就修改并给出另外一个版本，不要覆盖原文件。我想做一个四张卡，8张卡还有16张卡的

<details><summary>11 previous messages</summary>

> 我会先检查 `matmul.cu` 的实现和 Firmus 的连接配置，再验证编译与运行条件，并尝试 4、8、16 张卡的配置。需要修改时会另存新版本，保留原文件；连接凭据也不会写入代码或运行报告。
>
> <details><summary>Ran 4 commands</summary>
>
> - Ran `Get-Content -LiteralPath code/matmul.cu; Get-ChildItem -Force -Filter AGENTS.md; git status --short; Get-Command ssh,scp,python -ErrorAction SilentlyContinue | Select-Object Name,Source`
> - Ran `@'
> from pathlib import Path
> import re,importlib.util
> s=Path('text/password').read_text(encoding='utf-8-sig')
> for i,l in enumerate(s.splitlines()):
>  if l.strip():
>   if re.search('Firmus',l,re.I): print(i, l)
>   elif re.search(r'ssh|密码|password|用户名|账号|IP|端口|Host|User|Identity',l,re.I): print(i,re.sub(r'([:：=]).*',r'\1 [REDACTED]',l) if not 'ssh' in l else '[SSH COMMAND REDACTED]')
> print('paramiko:',bool(importlib.util.find_spec('paramiko')))
> p=Path.home()/'.ssh/config'
> print('ssh_config_exists:',p.exists())
> '@ | python -`
> - Ran `ssh -o BatchMode=yes -o ConnectTimeout=15 firmus 'command -v nvcc; command -v srun; command -v sbatch; command -v mpirun; command -v nvidia-smi; uname -s; nvidia-smi --query-gpu=index,name,memory.total --format=csv,noheader; sinfo -h -o "%P %a %l %D %G"'`
> - Ran `@'
> from pathlib import Path
> import paramiko, subprocess
> c=paramiko.SSHConfig(); c.parse((Path.home()/'.ssh/config').open())
> x=c.lookup('firmus')
> for k,v in x.items():
>  if k in ('hostname','user','port','proxycommand','proxyjump','identityfile'): print(k,'configured')
>  else: print(k,v)
> r=subprocess.run(['ssh','-vvv','-o','BatchMode=yes','-o','ConnectTimeout=15','firmus','true'],capture_output=True,text=True)
> for l in r.stderr.splitlines():
>  if any(w in l for w in ['Authentications that can continue','Authentication succeeded','Authenticated to','Offering public key','Server accepts key','Executing proxy','Connection established','kex_exchange_identification','identity file']):
>   print(next((w for w in ['Authentications that can continue','Authentication succeeded','Authenticated to','Offering public key','Server accepts key','Executing proxy','Connection established','kex_exchange_identification','identity file'] if w in l),'event'))
> print('exit',r.returncode)
> '@ | python -`
>
> </details>
>
> 没连上firmus就多试几次
>
> 连接在 SSH 握手阶段被关闭了，我会再试几次。代码本身也有两点需要调整：它包含 Windows 专用头文件，而且固定使用第 0 张 GPU，不能直接执行 4、8、16 卡实验。新版本会保留朴素和共享内存分块两种 kernel，并按矩阵行分配多卡计算。
>
> <details><summary>Created a file, ran 5 commands</summary>
>
> - Ran `@'
> import subprocess,time
> for i in range(5):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=10','firmus','command -v nvcc; command -v srun; command -v sbatch; command -v mpirun; uname -s; nvidia-smi --query-gpu=index,name,memory.total --format=csv,noheader; sinfo -h -o "%P %a %l %D %G"'],capture_output=True,text=True)
>  print('Attempt',i+1,'exit',r.returncode,flush=True)
>  if r.returncode==0 or r.stdout.strip():
>   print(r.stdout); break
>  print('SSH connection unavailable',flush=True)
>  time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess
> r=subprocess.run(['ssh','-vv','-o','ConnectTimeout=10','-o','BatchMode=yes','firmus','true'],capture_output=True,text=True)
> for l in r.stderr.splitlines():
>  if 'kex_exchange_identification:' in l: print(l)
> print('exit',r.returncode)
> '@ | python -; Get-Command nvcc,clang++,wsl -ErrorAction SilentlyContinue | Select-Object Name,Source; Get-ChildItem code -Force`
> - Ran `@'
> import subprocess
> r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=15','firmus','command -v nvcc; command -v srun; command -v sbatch; command -v mpirun; command -v nvidia-smi; uname -s; nvidia-smi --query-gpu=index,name,memory.total --format=csv,noheader; sinfo -h -o "%P %a %l %D %G"'],capture_output=True,text=True)
> print(r.stdout)
> print('exit',r.returncode)
> if r.returncode: print('Some probes unavailable')
> '@ | python -`
> - Ran `@'
> import subprocess,time
> cmd='command -v nvcc; command -v srun; command -v sbatch; command -v mpirun; uname -s; nvidia-smi --query-gpu=index,name,memory.total --format=csv,noheader; sinfo -h -o "%P %a %l %D %G"'
> for i in range(10):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if r.stdout.strip(): print(r.stdout,flush=True); print('exit',r.returncode); break
>  print('Retry',i+1,'connection closed',flush=True);time.sleep(2)
> '@ | python -`
> - Wrote `./code/matmul_firmus.cu` (+159 -0)
> - Ran `@'
> import subprocess,time
> for i in range(6):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus','command -v nvcc; command -v srun; command -v sbatch; command -v mpirun; uname -s; nvidia-smi --query-gpu=index,name,memory.total --format=csv,noheader; sinfo -h -o "%P %a %l %D %G"'],capture_output=True,text=True)
>  print('Attempt',i+1,'exit',r.returncode,flush=True)
>  if r.stdout.strip(): print(r.stdout,flush=True);break
>  time.sleep(2)
> '@ | python -`
>
> </details>
>
> 重试后已连上。Firmus 的资源是 **2 个节点，每节点 8 张 H200**，作业时限为 **17 分钟**，所以 16 卡实验需要跨节点运行。
>
> 我已另建 `matmul_firmus.cu`，采用 MPI 每进程控制一张 GPU：按行切分 A 和 C、各卡保留完整 B，并增加结果校验。接下来确认编译器模块和调度配置，提交短作业验证。
>
> <details><summary>Ran 7 commands</summary>
>
> - Ran `@'
> import subprocess,time
> cmd='bash -lc "module avail 2>&1; ls /usr/local; sinfo -h -o \'%P %a %l %D %G %t\'; scontrol show partition hpcai | head -20"'
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if r.returncode==0: print(r.stdout);break
>  print('Retry',i+1,flush=True);time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess,time
> cmd="ls /opt; ls /shared 2>/dev/null; ls /apps 2>/dev/null; srun --help | grep -A4 container; ls $HOME | head -20; srun --mpi=list 2>&1"
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if r.returncode==0: print(r.stdout);break
>  time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess,time
> cmd="find /mnt /opt /shared /apps /fsx /scratch -maxdepth 3 -name '*.sqsh' -o -name '*.squashfs' 2>/dev/null | head -15; find $HOME -maxdepth 2 -name '*.sqsh' -o -name '*.squashfs' 2>/dev/null | head -15; sinfo -h -o '%P %t'"
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if r.stdout: print(r.stdout);break
>  time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess,time
> script='''#!/bin/bash
> #SBATCH --job-name=cs323-probe
> #SBATCH --partition=shared
> #SBATCH --nodes=1
> #SBATCH --ntasks=1
> #SBATCH --gpus-per-node=1
> #SBATCH --time=00:03:00
> #SBATCH --output=probe.log
> set -eu
> srun bash -c 'command -v nvcc || true; command -v mpicxx || true; ls /usr/local; nvidia-smi --query-gpu=name,memory.total --format=csv,noheader'
> srun --container-image=/scratch/enroot-images/sglang-v0.5.20.sqsh bash -c 'command -v nvcc || true; command -v mpicxx || true; command -v mpirun || true; ls /usr/local/cuda/bin/nvcc; cat /etc/os-release | head -2'
> '''
> cmd='mkdir -p "$HOME/cs323-matmul-20261117" && cd "$HOME/cs323-matmul-20261117" && cat > probe.sbatch && if test -f probe.id; then cat probe.id; else sbatch --parsable probe.sbatch | tee probe.id; fi'
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],input=script,capture_output=True,text=True)
>  if r.returncode==0: print(r.stdout);break
>  print('Retry',i+1,flush=True);time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess,time,re
> cmd='echo PROBE_START; test -d "$HOME/cs323-matmul-20261117" && echo DIR_EXISTS; cat "$HOME/cs323-matmul-20261117/probe.id" 2>/dev/null; cat "$HOME/cs323-matmul-20261117/probe.log" 2>/dev/null; squeue --me -h -o "%i %j %T %M %D %R"'
> for i in range(10):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if 'PROBE_START' in r.stdout: print(r.stdout);break
>  print('Retry',i+1,'exit',r.returncode,flush=True);time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess,time,re,paramiko
> from pathlib import Path
> c=paramiko.SSHConfig();c.parse((Path.home()/'.ssh/config').open()); cfg=c.lookup('firmus')
> cmd='cd "$HOME/cs323-matmul-20261117"; wc -c probe.sbatch; sbatch --parsable probe.sbatch 2>&1'
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if r.stdout:
>   out=r.stdout
>   for k in ('user','hostname'): out=out.replace(cfg[k],'[private]')
>   print(out);break
>  time.sleep(2)
> '@ | python -`
> - Ran `@'
> import subprocess,time
> cmd="cd \"$HOME/cs323-matmul-20261117\" && sed -i 's/\r$//' probe.sbatch && sbatch --parsable probe.sbatch 2>&1"
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True)
>  if r.stdout: print(r.stdout.decode());break
>  time.sleep(2)
> '@ | python -`
>
> </details>
>
> 已确认 Firmus 使用 Slurm 调度，并找到了可用的 CUDA 容器镜像。环境探测作业已提交；新版本也已加入 GPU 分配检查，防止多个进程误用同一张卡。
>
> 4、8、16 卡会使用相同矩阵规模测强扩展。结果会分别报告驻留数据的计算时间、包含主机与设备传输的时间，以及跨节点广播 B 的时间，避免把它们混为一个加速比。
>
> <details><summary>Created a file, ran 5 commands</summary>
>
> - Ran `@'
> import subprocess,time
> cmd='echo STATUS; squeue -j 30287 -h -o "%i %T %M %R"; cat "$HOME/cs323-matmul-20261117/probe.log" 2>/dev/null'
> for i in range(8):
>  r=subprocess.run(['ssh','-o','BatchMode=yes','-o','ConnectTimeout=8','firmus',cmd],capture_output=True,text=True)
>  if 'STATUS' in r.stdout: print(r.stdout);break
>  time.sleep(2)
> '@ | python -`
> - Wrote `./output/firmus_remote.py` (+26 -0)
> - Ran `python output/firmus_remote.py 'echo STATUS; squeue -j 30287 -h -o "%i %T %M %R"; cat "$HOME/cs323-matmul-20261117/probe.log" 2>/dev/null'`
> - Ran `python output/firmus_remote.py 'squeue -h -o "%i %j %T %M %l %D %R" | head -20; ls /usr/share/doc | grep -E "mpi|cuda"; find /scratch -maxdepth 2 -type d -name "*mpi*" 2>/dev/null'`
> - Ran `python output/firmus_remote.py 'command -v unsquashfs; command -v enroot; command -v gcc; command -v g++; ls /scratch/enroot-images; command -v unsquashfs >/dev/null && unsquashfs -l /scratch/enroot-images/sglang-v0.5.20.sqsh 2>/dev/null | grep -E "/(nvcc|mpicxx|mpicc|mpirun)$" | head -12'`
> - Ran `Get-Command nvidia-smi -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source; nvidia-smi --query-gpu=name,memory.total --format=csv,noheader; Get-Item -LiteralPath 'D:/Program Files/Microsoft Visual Studio/2022/Community/VC/Auxiliary/Build/vcvars64.bat' -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName; Get-FileHash code/matmul.cu -Algorithm SHA256`
>
> </details>
>
> 环境探测作业目前在排队，两台节点都被已有作业占用，我会继续等资源，不会干预那些作业。
>
> 等待期间，我会先用本机 GPU 检查新 kernel 和数值校验逻辑，再准备好 Firmus 的运行脚本。这样排到资源后可以立即验证原文件的编译问题，以及 4、8、16 卡的新版本。
>
> <details><summary>Created a file, ran a command</summary>
>
> - Ran `python output/firmus_remote.py 'command -v unsquashfs; command -v enroot; command -v gcc; command -v g++; if command -v unsquashfs >/dev/null; then unsquashfs -l /scratch/enroot-images/sglang-v0.5.20.sqsh 2>/dev/null | grep -E "/(nvcc|mpicxx|mpicc|mpirun)$" | head -12; fi'`
> - Wrote `./code/run_firmus.sbatch` (+44 -0)
>
> </details>
> </details>

> 对于我们的research report来说，实验选择矩阵乘和向量积哪个更好

**对你们的 research report，我建议以向量点积为核心机制实验、矩阵乘法为多卡扩展实验。若只能选一个，取决于你们更想研究 LLVM 优化，还是 4/8/16 卡扩展。**

这里把“向量积”理解为点积：\(s=\sum_i a_i b_i\)。如果你指逐元素相乘，它没有归约过程，研究内容会少一些。

| 比较方面      | 向量点积                             | 矩阵乘法                                       |
| ------------- | ------------------------------------ | ---------------------------------------------- |
| LLVM 优化分析 | 容易观察向量化、浮点重排、归约与访存 | 涉及循环变换、分块、向量化、共享内存，变量更多 |
| 实验解释难度  | 较低，源码与 IR 容易对应             | 较高，算法实现和硬件特性容易掩盖编译器作用     |
| 性能特征      | 大规模通常受内存带宽限制             | 分块复用充分时可体现计算性能                   |
| 4/8/16 卡实验 | 单次计算较短，通信和调度容易占主导   | 更适合研究多卡扩展，但要有足够大的规模         |
| 工作量        | 小，适合先形成完整证据链             | 大，需仔细处理分块、数据分布和公平基线         |

**如果主线是“LLVM IR 如何影响优化”，向量点积更稳妥。**你们可以研究：

- 严格浮点语义与允许重排时，归约如何向量化，误差如何变化。
- 不同规模下，向量化收益何时被内存带宽限制。
- CPU 与 GPU 的性能交叉点，以及数据驻留能否改变这个交叉点。

注意，点积的两个输入都只读，**它不是研究 `restrict` 消除读写别名依赖的最佳案例**。要研究别名，另加一个 AXPY（`y[i] += a*x[i]`）会更合适。LLVM 官方文档也将归约、浮点语义和别名检查作为不同的向量化问题讨论。[LLVM 向量化文档](https://llvm.org/docs/Vectorizers.html)

**如果你们明确想突出 4、8、16 张 H200，矩阵乘法更合适。**但你们当前代码比较的是手写朴素 kernel 和共享内存分块 kernel，主要体现的是**程序员改变算法实现带来的收益**。仅比较这两个版本的耗时，还不足以说明 LLVM 的优化贡献；需要补上固定源码下的编译变体、IR 或目标代码证据。

我建议最终这样安排：

1. **向量点积：**CPU 与单 GPU，讲清向量化、归约和精度。
2. **矩阵乘法：**单卡朴素与分块实现，分析访存复用。
3. **矩阵乘法扩展：**固定同一全局矩阵规模，比较 1、4、8、16 卡，分开报告计算、传输与通信时间。

这样既有容易讲透的编译器案例，也能用上 Firmus 的多卡资源。**创新点应落在“解释优化为什么有效、何时失效”，而不是卡数本身。**

> 那暂定先不做多卡矩阵乘了，先只做axpy。这个代码怎么设计，我需要对比哪些变量，比如编译器的参数之类的

<details><summary>2 previous messages</summary>

> 先把范围收敛到 AXPY。我建议从 CPU 上的 LLVM 向量化实验开始，重点对比别名信息、向量化开关和数据规模；GPU offloading 留作后续扩展。我也会撤销之前为多卡矩阵乘提交的探测作业，避免继续占用资源。
>
> <details><summary>Ran a command, searched the web</summary>
>
> - Ran `python output/firmus_remote.py 'if squeue -h -j 30287 -o "%j" 2>/dev/null | grep -qx cs323-probe; then scancel 30287 && echo PROBE_CANCELLED; else echo PROBE_NOT_ACTIVE; fi'`
>
> Searched the web for `https://llvm.org/docs/Vectorizers.html`
>
> </details>
> </details>

建议先把 AXPY 做成一组**变量少、能解释到 LLVM IR 的实验**，从 CPU 单线程开始。核心研究问题可以定为：

> **别名信息和浮点运算规则如何影响 LLVM 的向量化？这些优化的收益如何随数据规模变化？**

AXPY 的计算是：

\[
y_i \leftarrow \alpha x_i+y_i
\]

它足够简单，适合把“源码 → IR → 汇编 → 性能”串起来。之前的 Firmus 探测作业已不在运行，没有继续提交多卡矩阵乘作业。

**1. 代码先设计两个版本**

两个函数仅在别名承诺上不同，其余完全一致：

```cpp
#include <cstddef>

// 编译器不能从函数接口确定 x 和 y 是否重叠。
void axpy_plain(std::size_t n, float alpha,
                const float* x, float* y)
{
    for (std::size_t i = 0; i < n; ++i)
        y[i] = alpha * x[i] + y[i];
}

// 调用者保证 x 和 y 访问的内存不重叠。
// __restrict 是 Clang 支持的 C++ 扩展。
void axpy_restrict(std::size_t n, float alpha,
                   const float* __restrict x,
                   float* __restrict y)
{
    for (std::size_t i = 0; i < n; ++i)
        y[i] = alpha * x[i] + y[i];
}
```

性能比较时，**两个版本都使用实际不重叠的数组**。差别只在于“是否把这个事实告诉编译器”。

普通版本也可能向量化：LLVM 可以生成运行时地址检查，再选择向量或标量路径。因此实验不能预设“加 `restrict` 才能向量化”。[LLVM 向量化文档](https://llvm.org/docs/Vectorizers.html)

文件建议分成：

```text
code/axpy/
    kernels.cpp       两个待测函数
    kernels.h         函数声明
    benchmark.cpp     输入、计时、结果校验、CSV 输出
    run.sh            编译并运行实验组合
    analyze.py        汇总数据、画图
```

`kernels.cpp` 和计时程序**分开编译，首轮不开 LTO**，避免编译器从调用位置推断出数组不重叠，让两个版本失去区别。

**2. 最值得对比的四个变量**

| 变量       | 建议取值                           | 想回答的问题                                   |
| ---------- | ---------------------------------- | ---------------------------------------------- |
| 别名信息   | 普通指针 / `__restrict`            | `noalias` 信息是否消除了检查、改变了生成代码？ |
| 向量化     | 默认允许 / 禁用 Loop 和 SLP 向量化 | SIMD 实际贡献了多少性能？                      |
| FMA 融合   | 禁止 / 允许                        | 乘加融合是否改变指令、速度和误差？             |
| 数据规模 N | 从缓存内到明显超过末级缓存         | 优化收益是否被内存带宽限制？                   |

前三个都是两个取值，合计 **8 种配置**；再扫描数据规模即可。这个规模已经足够形成报告，不需要开始就加入大量编译器和硬件。

其中 FMA 使用专门的 `-ffp-contract` 控制。不要一开始直接开 `-ffast-math`，因为它同时改变多种浮点规则，很难归因。[Clang 浮点选项说明](https://clang.llvm.org/docs/UsersManual.html#controlling-floating-point-behavior)

**3. 编译参数怎么安排**

首轮固定同一版本 Clang，并固定：

```sh
-O3 -march=native -fno-lto
```

在此基础上组合：

| 配置                 | 额外参数                                              |
| -------------------- | ----------------------------------------------------- |
| 允许向量化，禁止 FMA | `-ffp-contract=off`                                   |
| 禁止向量化，禁止 FMA | `-fno-vectorize -fno-slp-vectorize -ffp-contract=off` |
| 允许向量化，允许 FMA | `-ffp-contract=on`                                    |
| 禁止向量化，允许 FMA | `-fno-vectorize -fno-slp-vectorize -ffp-contract=on`  |

每种配置分别测普通和 `restrict` 函数。

需要注意：**允许某种优化，不代表它一定发生。**最终必须检查生成代码。例如目标 CPU 不支持 FMA，就无法用这一组参数研究硬件 FMA 的收益。

`-O2` 与 `-O3` 可以后续加一组。`-O0` 只适合辅助观察未经优化的 IR，不适合作为主要性能基线，因为它同时关闭了太多优化，无法说明具体机制。

也暂时不加入多线程、手写 SIMD、不同数据类型、不同编译器。这些都可以成为后续变量，但会扩大解释难度。

**4. 每次实验除了耗时，还应该保存什么**

编译时保存优化诊断：

```sh
clang++ -O3 -march=native -ffp-contract=off \
  -Rpass=loop-vectorize \
  -Rpass-missed=loop-vectorize \
  -Rpass-analysis=loop-vectorize \
  -fsave-optimization-record \
  -c kernels.cpp -o kernels.o
```

使用相同参数，再分别生成 IR 和汇编：

```sh
clang++ -O3 -march=native -ffp-contract=off \
  -S -emit-llvm kernels.cpp -o kernels.ll

clang++ -O3 -march=native -ffp-contract=off \
  -S kernels.cpp -o kernels.s
```

重点观察：

- `restrict` 版本的参数是否带有 `noalias`。
- 普通版本是否存在运行时内存重叠检查。
- 是否出现向量运算，以及向量宽度。
- 是否保留处理尾部元素的循环。
- 允许 FMA 后，最终汇编是否出现融合乘加指令。

不要只数 IR 指令数量；指令变少不必然意味着运行更快。

**5. 计时程序需要避免的几个坑**

- **输入不能全是 0 或 1。**使用固定种子的非恒定输入，`alpha` 作为运行时参数传入。
- **分配和初始化放在计时之外。**首轮测纯 AXPY，明确采用预热后的重复访问模式。
- **单线程固定 CPU 核心。**同一组实验保持 CPU、目标指令集和环境一致。
- **小数组采用批量计时。**一个批次执行多次，使总时间达到约 50–100 ms；采集 20–30 批，报告中位数和四分位区间。
- **注意 AXPY 会修改 y。**每批开始前恢复初始 y；批内重复则参考结果也必须执行相同次数，不能仍按一次 AXPY 校验。
- **不要给数组加 `volatile` 防止优化。**它会改变访存语义。采用独立编译的 kernel、关闭 LTO，并在计时外使用和校验结果。
- **检查正确性。**小规模全量校验，大规模至少抽样；用 FP64 参考记录误差，允许 FMA 后不要要求与未融合版本逐位相同。

性能规模可先选：

```text
N = 2^8, 2^12, 2^16, 2^20, 2^22, 2^24, 2^26
```

然后根据实际 CPU 缓存大小调整。两个 FP32 数组的工作集约为 **8N 字节**；另用 `257、4099` 之类非整齐长度检查尾部处理。

**6. 最终报告画三类图就够有内容**

| 图                        | 解释的问题                   |
| ------------------------- | ---------------------------- |
| N 与耗时或每元素耗时      | 不同配置在各规模的表现       |
| N 与“标量时间 / 向量时间” | 向量化收益何时明显、何时收敛 |
| N 与有效带宽              | 大数组是否进入带宽限制区间   |

AXPY 每元素逻辑上读取 x、读取 y、写回 y，FP32 可按：

\[
B_{\mathrm{effective}}=\frac{12N}{t}
\]

计算有效带宽，但必须标注为**逻辑字节数计算的有效带宽**，不能直接当成实际 DRAM 流量。

你们最值得验证的假设是：**`restrict` 可能主要减少检查开销，向量化可能主要改善缓存内计算，而大规模时这些收益会受到内存带宽限制。**这些是待验证假设；即使某项优化没有提速，只要有 IR、汇编和测量证据，也能成为有价值的报告结论。

> Response annotation
>
> > 默认允许 / 禁用 Loop 和 SLP 向量化	SIMD 实际贡献了多少性能？
> > FMA 融合	禁止 / 允许	乘加融合是否改变指令、速度和误差？
> > 数据规模 N	从缓存内到明显超过末级缓存	优化收益是否被内存带宽限制？
>
> User comment: 这个真的和我们编译原理这门课相关吗

:codex-annotation{index="1" id="254c09cd-2e91-44e7-93ac-2be6e4efc328"}

**相关，但我之前的方案确实偏重性能测试了。你们需要把主线改成“编译器如何判断优化是否合法、是否值得做”，把测速作为验证。**

你们课程的 `hints.png` 明确列出了 **Intermediate Representations (IR) and Optimization**，包括 LLVM IR 的设计、优缺点和应用。因此研究 LLVM 优化是切题的，但报告不能只比较几个编译参数的速度。

这些变量与编译原理的关联强弱不同：

| 实验内容              | 对应的编译原理问题                                           | 建议地位   |
| --------------------- | ------------------------------------------------------------ | ---------- |
| 普通指针与 `restrict` | **别名分析、内存依赖分析**：编译器如何证明不同迭代可以并行执行？ | 核心       |
| 标量与向量化          | **循环变换、优化合法性与代价模型**：什么时候能向量化，什么时候值得向量化？ | 核心       |
| FMA 开关              | **浮点语义与指令选择**：为什么不能随意把乘法、加法合成一条指令？ | 可选小案例 |
| 数据规模与缓存        | **优化收益的实际边界**：合法的优化是否一定更快？             | 辅助验证   |

**最适合你们讲透的是：为什么下面这个循环，编译器不能总是直接向量化？**

```cpp
for (size_t i = 0; i < n; ++i)
    y[i] = alpha * x[i] + y[i];
```

如果 `x` 和 `y` 不重叠，各次迭代可以独立计算。但如果：

```cpp
y = x + 1;
```

某次迭代写入的位置，会影响下一次迭代读取的数据，形成**循环携带依赖**。此时，把多个迭代同时执行可能改变程序结果。

这就引出了完整的编译器问题：

1. **分析：**编译器能否证明两个指针不重叠？
2. **表示：**`restrict` 提供的信息如何进入 LLVM IR，例如 `noalias` 属性？
3. **变换：**不能静态证明时，是否生成运行时检查，并保留标量、向量两条路径？
4. **代码生成：**向量 IR 如何变成目标机器的 SIMD 指令？
5. **验证：**生成代码发生了什么变化，性能是否随之改善？

注意，重叠输入只用于普通版本的独立正确性实验，不能传给承诺不重叠的 `restrict` 版本。

**因此，我建议把题目进一步收窄为：**

> **LLVM 中别名分析对循环向量化的影响：以 AXPY 为例**

实验也相应缩减：

- **核心：**普通指针 / `restrict` × 允许 / 禁止向量化，共四组。
- **证据：**优化诊断、IR 中的属性与控制流、最终汇编。
- **性能：**选几个代表性规模，验证优化收益。
- **暂缓：**FMA、多线程、多卡和大量硬件对比。

这样，报告最重要的结论就会是“**编译器如何利用语义信息保证变换正确，并选择生成代码**”，而测速负责说明这些决策的实际效果。这比单纯研究 AXPY 怎样跑得快，更贴合你们的编译原理课程。