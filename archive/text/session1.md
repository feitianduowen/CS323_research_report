# 针对 选题.md 搜索我们可以参考和学习的论文以及开源的代码仓库 2. 你查看我们的已有的硬件 password 分析…

> 1. 针对 [选题.md](text/选题.md) 搜索我们可以参考和学习的论文以及开源的代码仓库  2. 你查看我们的已有的硬件 [password](text/password) 分析我们针对 [选题.md](text/选题.md) 可以开展哪些实验 ，给出一个可以实行的实验计划，以及预估耗时（范围）。3. 完成 [gitignore](gitignore) 并把 report文件夹提交到[https://github.com/feitianduowen/CS323_LLVM_IR_report](https://github.com/feitianduowen/CS323_LLVM_IR_report)

> 告诉我我们这篇报告想做好的难点在哪以及什么方面可以做出创新性

<details><summary>9 previous messages</summary>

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
> System error
>
> stream disconnected before completion: Transport error: network error: error decoding response body
</details>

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
</details>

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
> - Ran `Get-Command nvidia-smi -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source; nvidia-smi --query-gpu=name,memory.total --format=csv,noheader; Get-Item -LiteralPath 'D:/Program Files/Microsoft Visual Studio/2022/Community/VC/Auxiliary/Build/vcvars64.bat' -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName; Get-FileHash code/matmul.cu -Algorithm SHA256`
> - Ran `python output/firmus_remote.py 'command -v unsquashfs; command -v enroot; command -v gcc; command -v g++; ls /scratch/enroot-images; command -v unsquashfs >/dev/null && unsquashfs -l /scratch/enroot-images/sglang-v0.5.20.sqsh 2>/dev/null | grep -E "/(nvcc|mpicxx|mpicc|mpirun)$" | head -12'`
>
> </details>
>
> 环境探测作业目前在排队，两台节点都被已有作业占用，我会继续等资源，不会干预那些作业。
>
> 等待期间，我会先用本机 GPU 检查新 kernel 和数值校验逻辑，再准备好 Firmus 的运行脚本。这样排到资源后可以立即验证原文件的编译问题，以及 4、8、16 卡的新版本。
>
> <details><summary>Created a file, ran a command</summary>
>
> - Wrote `./code/run_firmus.sbatch` (+44 -0)
> - Ran `python output/firmus_remote.py 'command -v unsquashfs; command -v enroot; command -v gcc; command -v g++; if command -v unsquashfs >/dev/null; then unsquashfs -l /scratch/enroot-images/sglang-v0.5.20.sqsh 2>/dev/null | grep -E "/(nvcc|mpicxx|mpicc|mpirun)$" | head -12; fi'`
>
> </details>
</details>

> 对于我们的research report来说，实验选择矩阵乘和向量积哪个更好

**对你们的 research report，我建议以向量点积为核心机制实验、矩阵乘法为多卡扩展实验。若只能选一个，取决于你们更想研究 LLVM 优化，还是 4/8/16 卡扩展。**

这里把“向量积”理解为点积：\(s=\sum_i a_i b_i\)。如果你指逐元素相乘，它没有归约过程，研究内容会少一些。

| 比较方面 | 向量点积 | 矩阵乘法 |
|---|---|---|
| LLVM 优化分析 | 容易观察向量化、浮点重排、归约与访存 | 涉及循环变换、分块、向量化、共享内存，变量更多 |
| 实验解释难度 | 较低，源码与 IR 容易对应 | 较高，算法实现和硬件特性容易掩盖编译器作用 |
| 性能特征 | 大规模通常受内存带宽限制 | 分块复用充分时可体现计算性能 |
| 4/8/16 卡实验 | 单次计算较短，通信和调度容易占主导 | 更适合研究多卡扩展，但要有足够大的规模 |
| 工作量 | 小，适合先形成完整证据链 | 大，需仔细处理分块、数据分布和公平基线 |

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
</details>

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

| 变量 | 建议取值 | 想回答的问题 |
|---|---|---|
| 别名信息 | 普通指针 / `__restrict` | `noalias` 信息是否消除了检查、改变了生成代码？ |
| 向量化 | 默认允许 / 禁用 Loop 和 SLP 向量化 | SIMD 实际贡献了多少性能？ |
| FMA 融合 | 禁止 / 允许 | 乘加融合是否改变指令、速度和误差？ |
| 数据规模 N | 从缓存内到明显超过末级缓存 | 优化收益是否被内存带宽限制？ |

前三个都是两个取值，合计 **8 种配置**；再扫描数据规模即可。这个规模已经足够形成报告，不需要开始就加入大量编译器和硬件。

其中 FMA 使用专门的 `-ffp-contract` 控制。不要一开始直接开 `-ffast-math`，因为它同时改变多种浮点规则，很难归因。[Clang 浮点选项说明](https://clang.llvm.org/docs/UsersManual.html#controlling-floating-point-behavior)

**3. 编译参数怎么安排**

首轮固定同一版本 Clang，并固定：

```sh
-O3 -march=native -fno-lto
```

在此基础上组合：

| 配置 | 额外参数 |
|---|---|
| 允许向量化，禁止 FMA | `-ffp-contract=off` |
| 禁止向量化，禁止 FMA | `-fno-vectorize -fno-slp-vectorize -ffp-contract=off` |
| 允许向量化，允许 FMA | `-ffp-contract=on` |
| 禁止向量化，允许 FMA | `-fno-vectorize -fno-slp-vectorize -ffp-contract=on` |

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

| 图 | 解释的问题 |
|---|---|
| N 与耗时或每元素耗时 | 不同配置在各规模的表现 |
| N 与“标量时间 / 向量时间” | 向量化收益何时明显、何时收敛 |
| N 与有效带宽 | 大数组是否进入带宽限制区间 |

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

| 实验内容 | 对应的编译原理问题 | 建议地位 |
|---|---|---|
| 普通指针与 `restrict` | **别名分析、内存依赖分析**：编译器如何证明不同迭代可以并行执行？ | 核心 |
| 标量与向量化 | **循环变换、优化合法性与代价模型**：什么时候能向量化，什么时候值得向量化？ | 核心 |
| FMA 开关 | **浮点语义与指令选择**：为什么不能随意把乘法、加法合成一条指令？ | 可选小案例 |
| 数据规模与缓存 | **优化收益的实际边界**：合法的优化是否一定更快？ | 辅助验证 |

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

> [session2.md](text/session2.md) 按你的建议先设计好代码在 code文件夹中

<details><summary>10 previous messages</summary>

> 我会先读 `session2.md`，按其中确定的实验范围在 `code` 下实现 AXPY、编译配置和测试脚本，并检查正确性与运行流程。原有矩阵乘代码会保留。
>
> <details><summary>Ran a command</summary>
>
> - Ran `Get-Content -Raw text/session2.md; rg --files -g AGENTS.md -g '!output/**'; Get-ChildItem code -Recurse -File | Select-Object FullName; git status --short; Get-Command clang,clang++,bash,wsl -ErrorAction SilentlyContinue | Select-Object Name,Source`
>
> </details>
>
> `session2.md` 已把主线改为“SSA 如何支持优化：LLVM 与 GCC 的比较”，所以这次按 SSA 实验设计，不再实现 AXPY。我会准备 10 个小案例，覆盖分支合流、条件常量传播、死代码、循环和内存别名，并提供逐阶段 IR 导出与正确性检查脚本。
>
> <details><summary>Created 12 files, ran 4 commands, searched the web</summary>
>
> - Ran `Get-ChildItem 'C:/Program Files/LLVM/bin','D:/Program Files/LLVM/bin','D:/msys64/ucrt64/bin','D:/msys64/mingw64/bin','C:/Program Files/Git/bin' -ErrorAction SilentlyContinue | Where-Object {$_.Name -match '^(clang(-[0-9]+)?|opt|gcc|bash)(\.exe)?$'} | Select-Object FullName; Get-Content code/README.md; Get-ChildItem D:/AGENTS.md,D:/comp_sci/AGENTS.md,D:/comp_sci/CS323/AGENTS.md -ErrorAction SilentlyContinue | ForEach-Object {Get-Content $_.FullName}; python --version`
>
> Searched the web for `https://llvm.org/docs/Passes.html`
>
> - Ran `Get-ChildItem 'D:/mingw64/bin','D:/msys64','D:/Program Files/Microsoft Visual Studio/2022/Community/VC/Tools/Llvm/bin','C:/Program Files/LLVM','D:/DevTools' -ErrorAction SilentlyContinue | Where-Object {$_.Name -match 'clang|opt|gcc|llvm|ucrt|mingw'} | Select-Object FullName; & C:/Windows/System32/wsl.exe --list --quiet`
>
> - Ran `& C:/Windows/System32/wsl.exe -d Ubuntu -- bash -lc 'command -v clang; command -v opt; command -v gcc; command -v python3; ls /usr/bin/clang-* /usr/bin/opt-* 2>/dev/null'`
>
> - Ran `& C:/Windows/System32/wsl.exe -d Ubuntu -- bash -lc 'id -u; ls /usr/lib/llvm-*/bin/opt 2>/dev/null; apt-cache policy clang-18 llvm-18 | head -16'`
>
> - Wrote `./code/ssa/cases/01_phi_same.c` (+6 -0)
> - Wrote `./code/ssa/cases/02_phi_different.c` (+6 -0)
> - Wrote `./code/ssa/cases/03_known_edge.c` (+8 -0)
> - Wrote `./code/ssa/cases/04_unknown_edge.c` (+8 -0)
> - Wrote `./code/ssa/cases/05_dead_chain.c` (+6 -0)
> - Wrote `./code/ssa/cases/06_live_chain.c` (+6 -0)
> - Wrote `./code/ssa/cases/07_loop_fixed.c` (+5 -0)
> - Wrote `./code/ssa/cases/08_loop_runtime.c` (+5 -0)
> - Wrote `./code/ssa/cases/09_memory_alias.c` (+5 -0)
> - Wrote `./code/ssa/cases/10_memory_restrict.c` (+6 -0)
> - Wrote `./code/ssa/cases/11_redundant.c` (+5 -0)
> - Wrote `./code/ssa/test_driver.c` (+57 -0)
>
> </details>
>
> 案例已设计成 11 个，其中包括“不应被化简”的对照组。脚本会从同一份 SSA IR 分别运行 SCCP、ADCE 和 GVN，便于判断变化由哪个 pass 引起。
>
> 本机 WSL 有 GCC，但缺少 Clang 和 `opt`。我会补齐匹配的 LLVM 工具链，实际验证各阶段 IR 和程序结果。
>
> <details><summary>Created 2 files, edited 2 files, ran 3 commands</summary>
>
> - Wrote `./code/ssa/run.py` (+156 -0)
> - Ran `& C:/Windows/System32/wsl.exe -d Ubuntu -u root -- bash -lc 'apt-get install -y --no-install-recommends clang-18 llvm-18 > /tmp/cs323-llvm-install.log 2>&1; result=$?; tail -8 /tmp/cs323-llvm-install.log; exit $result'`
> - Wrote `./code/README.md` (+5 -2)
> - Wrote `./code/ssa/README.md` (+105 -0)
> - Wrote `./code/ssa/run.py` (+3 -0)
> - Ran `git diff --check; python code/ssa/run.py --help; Get-Content output/ssa-validation-20261118/manifest.json -TotalCount 12; Get-ChildItem output/ssa-validation-20261118 -Directory | Select-Object -ExpandProperty Name`
> - Ran `Get-Content output/ssa-validation-20261118/01_phi_same/llvm/01_ssa.ll; Get-Content output/ssa-validation-20261118/01_phi_same/llvm/02_sccp.ll; Get-ChildItem output/ssa-validation-20261118/01_phi_same/gcc -Filter '*ssa*' | Select-Object -ExpandProperty Name`
>
> </details>
>
> 第一个案例已验证：`mem2reg` 生成了 PHI，SCCP 将返回值推导为 14，但仍保留分支结构，随后由 `simplifycfg` 清理。这能直接展示不同 pass 的分工。
>
> 其余案例正在跑完整检查；每份 LLVM 阶段 IR 都会单独编译运行，GCC 则检查 O0、O1、O2 的产物。
>
> <details><summary>Edited a file, ran 2 commands</summary>
>
> - Ran `Get-ChildItem output/ssa-validation-20261118 -Directory | Select-Object -ExpandProperty Name; git status --short; git check-ignore output/ssa-validation-20261118/manifest.json; python -m py_compile code/ssa/run.py`
> - Ran `@'
> from pathlib import Path
> p=Path('output/ssa-validation-20261118/05_dead_chain/llvm')
> for name in ['01_ssa.ll','05_adce_only.ll']:
>  f=p/name
>  if f.exists():
>   text=f.read_text()
>   start=text.index('define '); end=text.index('\n}',start)+2
>   print(name);print(text[start:end])
> '@ | python -`
> - Wrote `./code/ssa/README.md` (+6 -0)
>
> </details>
>
> 分支、常量传播、死代码和固定循环案例都已通过检查。死代码案例中，单独运行 ADCE 后，未使用的加法、乘法和异或链被删除；对应的活代码案例保留了正确结果。
>
> 目前生成的 IR、差异文件、控制流图和日志都在被 Git 忽略的 `output/` 中，`code/ssa/` 只保留源码、脚本和说明。
>
> <details><summary>Created a file, ran 4 commands</summary>
>
> - Ran `@'
> from pathlib import Path
> base=Path('output/ssa-validation-20261118')
> for case in ['07_loop_fixed','08_loop_runtime']:
>  f=base/case/'llvm/04_final.ll'
>  if f.exists():
>   s=f.read_text(); start=s.index('define ');end=s.index('\n}',start)+2
>   print(case); print(s[start:end])
> '@ | python -`
> - Ran `@'
> from pathlib import Path
> for name in ['09_memory_alias','10_memory_restrict']:
>  p=Path('output/ssa-validation-20261118')/name/'llvm/07_memory.ll'
>  if p.exists():
>   s=p.read_text(); start=s.index('define ');end=s.index('\n}',start)+2
>   print(name);print(s[start:end])
> '@ | python -`
> - Ran `& C:/Windows/System32/wsl.exe -d Ubuntu -- bash -lc 'cd /mnt/d/comp_sci/CS323/report && python3 code/ssa/run.py --clang clang-18 --opt opt-18 --gcc gcc --out output/ssa-validation-20261118'`
> - Ran `@'
> import csv,json,re
> from pathlib import Path
> p=Path('output/ssa-validation-20261118')
> m=json.loads((p/'manifest.json').read_text())
> checks=list(csv.DictReader((p/'correctness.csv').open()))
> print('status',m['status'],'executables',len(checks),'inputs',sum(int(re.search(r'checks=(\d+)',r['result']).group(1)) for r in checks))
> print('llvm metrics',len(list(csv.DictReader((p/'llvm_metrics.csv').open()))))
> for r in csv.DictReader((p/'llvm_metrics.csv').open()):
>  if r['case']=='11_redundant' and r['stage'] in ('01_ssa','06_gvn_only'): print(r)
> print('GCC dumps',len(list(csv.DictReader((p/'gcc_dump_index.csv').open()))))
> '@ | python -; git diff --check; git status --short`
> - Wrote `./code/ssa/VALIDATION.md` (+22 -0)
>
> </details>
</details>

已按 `session2.md` 的 **SSA 与 LLVM/GCC 对比**方向完成代码，放在 `code/ssa/`。

包含：

- **11 个 C 案例**：分支合流、常量传播、死代码、循环、内存别名与冗余计算。
- **自动实验脚本**：导出逐阶段 LLVM IR、差异、控制流图和 GCC GIMPLE。
- **正确性检查**：验证返回值与内存副作用。

已在 WSL 上用 LLVM 18.1.3、GCC 13.3.0 验证：**121 个可执行产物全部通过，共 70,356 次输入检查**。

入口文件：

- [操作说明](./code/ssa/README.md)
- [实验脚本](./code/ssa/run.py)
- [验证记录与初步观察](./code/ssa/VALIDATION.md)

原有矩阵乘代码未修改。本次尚未提交 GitHub。

> 你现在做分析，写在文件夹 [analysis](analysis/) 中

<details><summary>6 previous messages</summary>

> 我会分析这次运行生成的 LLVM IR、GCC GIMPLE 和正确性记录，把逐案例结论、编译器对比及实验局限写入 `analysis/`，并为每项结论标明对应证据。
>
> <details><summary>Ran 4 commands, searched the web</summary>
>
> - Ran `Get-ChildItem analysis -Force -ErrorAction SilentlyContinue; Get-Content code/ssa/VALIDATION.md; Get-Content output/ssa-validation-20261118/llvm_metrics.csv; Get-Content output/ssa-validation-20261118/manifest.json -TotalCount 65; git status --short; rg --files -g AGENTS.md`
>
> - Ran `@'
> from pathlib import Path
> b=Path('output/ssa-validation-20261118')
> for d in sorted(b.glob('*/gcc')):
>  print('\n###',d.parent.name)
>  for suffix in ['gimple','ssa','ccp1','fre1','dse1','cddce1','optimized']:
>   files=list(d.glob('*t.'+suffix))
>   if files:
>    f=files[0]; print('\nFILE',f.name);print(f.read_text())
> '@ | python -`
>
> Searched the web for `https://gcc.gnu.org/onlinedocs/gccint/SSA.html`
>
> - Ran `@'
> from pathlib import Path
> b=Path('output/ssa-validation-20261118')
> for case in ['05_dead_chain','11_redundant']:
>  print('\n###',case)
>  for f in sorted((b/case/'gcc').glob('*t.*')):
>   if f.suffix=='.dot': continue
>   n=int(f.name.split('.')[2][:-1])
>   if 21<=n<=43: print(f.name, ' | '.join(l.strip() for l in f.read_text().splitlines() if '=' in l and not l.startswith(';;')))
> for case in ['07_loop_fixed','08_loop_runtime']:
>  print('\n###',case)
>  for suffix in ['ssa','ccp1','optimized']:
>   f=next((b/case/'gcc').glob('*t.'+suffix)); print(f.name); print(f.read_text())
> for case in ['02_phi_different','03_known_edge','04_unknown_edge']:
>  print('\n###',case)
>  for s in ['01_ssa','02_sccp','03_cfg']:
>   text=(b/case/'llvm'/f'{s}.ll').read_text();start=text.index('define ');end=text.index('\n}',start)+2
>   print(s);print(text[start:end])
> for case in ['09_memory_alias','10_memory_restrict']:
>  print(case);print((b/case/'llvm/memoryssa-analysis.txt').read_text())
> '@ | python -`
>
> - Ran `@'
> from pathlib import Path
> import re
> b=Path('output/ssa-validation-20261118')
> for case in ['05_dead_chain','11_redundant']:
>  print('\n###',case)
>  for f in sorted((b/case/'gcc').glob('*')):
>   m=re.search(r'\.(\d+)t\.([^.]+)$',f.name)
>   if m and 21<=int(m[1])<=43: print(f.name, ' | '.join(l.strip() for l in f.read_text().splitlines() if '=' in l and not l.startswith(';;')))
> for case in ['07_loop_fixed','08_loop_runtime']:
>  print('\n###',case)
>  for suffix in ['ssa','ccp1','optimized']:
>   f=next((b/case/'gcc').glob('*t.'+suffix)); print(f.name); print(f.read_text())
> for case in ['02_phi_different','03_known_edge','04_unknown_edge']:
>  print('\n###',case)
>  for s in ['01_ssa','02_sccp','03_cfg']:
>   text=(b/case/'llvm'/f'{s}.ll').read_text();start=text.index('define ');end=text.index('\n}',start)+2
>   print(s);print(text[start:end])
> for case in ['09_memory_alias','10_memory_restrict']:
>  print(case);print((b/case/'llvm/memoryssa-analysis.txt').read_text())
> '@ | python -`
>
> </details>
>
> 已有两点值得写进报告：SCCP 在一个案例中没有减少指令数，却给乘法增加了 `nuw/nsw` 属性；另一个案例在 GVN 后返回值已变成零，但仍留着无用加法。这说明仅看指令数量或最终结果，会遗漏优化过程。
>
> 内存案例也有直接证据：加上 `restrict` 后，MemorySSA 中 load 的依赖从第二次写入转向第一次写入。我会把这些 IR 片段和局限一起保存到 `analysis/`。
>
> <details><summary>Created 3 files, ran 4 commands, searched the web</summary>
>
> - Ran `@'
> from pathlib import Path
> import re,json,hashlib
> b=Path('output/ssa-validation-20261118')
> m=json.loads((b/'manifest.json').read_text())
> for name,h in m['sha256'].items():
>  assert hashlib.sha256((Path('code/ssa')/name).read_bytes()).hexdigest()==h,name
> print('All recorded source hashes match')
> fs=sorted(f for f in (b/'07_loop_fixed/gcc').glob('*') if re.search(r'\.\d+t\.[^.]+$',f.name))
> for i,f in enumerate(fs):
>  if 'return 6;' in f.read_text():
>   for g in fs[max(0,i-1):i+1]:print(g.name);print(g.read_text())
>   break
> '@ | python -`
>
> - Ran `@'
> from pathlib import Path
> import re
> fs=sorted(f for f in Path('output/ssa-validation-20261118/07_loop_fixed/gcc').glob('*') if re.search(r'\.\d+t\.[^.]+$',f.name))
> for i,f in enumerate(fs):
>  if re.search(r'(?:=|return) 6;',f.read_text()):
>   for g in fs[max(0,i-1):i+1]: print(g.name); print(g.read_text())
>   break
> '@ | python -`
>
> Searched the web for `site.gcc.gnu.org "sccp" "pass_scev_cprop" ...`
>
> - Ran `Get-Content C:/Users/qq275/.codex/plugins/cache/openai-curated-remote/pages/0.1.26/skills/write-page/SKILL.md -TotalCount 25`
>
> Searched the web for `https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-13.3.0/gcc/tree-ssa-loop.cc`
>
> - Ran `@'
> from pathlib import Path
> import re
> fs=sorted(f for f in Path('output/ssa-validation-20261118/07_loop_fixed/gcc').glob('*') if re.search(r'\.\d+t\.[^.]+$',f.name))
> for i,f in enumerate(fs):
>  t=f.read_text()
>  if 'return 6;' in t and '# ' not in t and 'if (' not in t:
>   print('first loop-free return6',f.name)
>   print('preceding',fs[i-1].name)
>   break
> '@ | python -`
>
> - Wrote `./analysis/README.md` (+37 -0)
> - Wrote `./analysis/build_evidence.py` (+72 -0)
> - Wrote `./analysis/案例分析.md` (+105 -0)
>
> </details>
>
> GCC 的循环案例还发现了一个容易误读的细节：它名为 `sccp` 的阶段实际做的是基于标量演化的最终值替换，与 LLVM 的 SCCP 不是同一种算法。我已核对 GCC 13.3 源码，会在对比文档中明确区分。
>
> 分析正文会覆盖全部 11 个案例，并附上可独立阅读的证据快照，方便之后写报告和复核。
>
> <details><summary>Created 2 files, ran 2 commands</summary>
>
> - Wrote `./analysis/研究结论与局限.md` (+71 -0)
> - Wrote `./analysis/编译器对比.md` (+60 -0)
> - Ran `python analysis/build_evidence.py`
> - Ran `@'
> from pathlib import Path
> import re,csv,json
> root=Path('analysis')
> errors=[]
> for f in root.rglob('*.md'):
>  for dest in re.findall(r'\]\(([^)]+)\)',f.read_text(encoding='utf-8')):
>   if '://' not in dest and not dest.startswith('#') and not (f.parent/dest.split('#')[0]).exists(): errors.append((str(f),dest))
> assert not errors,errors
> rows=list(csv.DictReader((root/'data/stage_counts.csv').open()))
> md=(root/'案例分析.md').read_text(encoding='utf-8')
> tables=[l for l in md.splitlines() if re.match(r'\| \d\d ',l)]
> assert len(tables)==len(rows)==11
> for line,row in zip(tables,rows):
>  nums=[int(x.strip()) for x in line.split('|')[2:-1]]
>  assert nums==[int(v) for k,v in row.items() if k!='case'],row['case']
> b=Path('output/ssa-validation-20261118')
> assert 'mul nuw nsw' in (b/'02_phi_different/llvm/02_sccp.ll').read_text()
> assert 'MemoryUse(2)' in (b/'09_memory_alias/llvm/memoryssa-analysis.txt').read_text()
> assert 'MemoryUse(1)' in (b/'10_memory_restrict/llvm/memoryssa-analysis.txt').read_text()
> assert 'load i32' not in (b/'10_memory_restrict/llvm/06_gvn_only.ll').read_text()
> print('Local links, 11 numeric rows, and selected key IR claims verified.')
> print('Files:',sum(1 for p in root.rglob('*') if p.is_file()))
> print('Bytes:',sum(p.stat().st_size for p in root.rglob('*') if p.is_file()))
> '@ | python -; git diff --check; git status --short; rg -n '(/mnt/|[A-Z]:\\|/home/|password|PRIVATE KEY)' analysis`
>
> </details>
</details>

分析已写入 [analysis/README.md](./analysis/README.md)。

包含：

- [逐案例分析](./analysis/案例分析.md)：覆盖全部 11 个案例。
- [LLVM 与 GCC 对比](./analysis/编译器对比.md)：比较表示、优化阶段和实现差异。
- [研究结论与局限](./analysis/研究结论与局限.md)：报告可用论点及建议补充实验。

同时保存了证据快照和数据汇总，已核对源码哈希、表格数值和文件链接。分析特别区分了**实际观察、原理解释和待验证假设**，并指出 GCC 与 LLVM 的同名 `sccp` 并非同一种算法。

尚未提交 GitHub。

> 我们现在的研究方向想改为“Graph-level versus operator-level optimizations in deep learning compilers.”并且想看看能不能做算子方向相关的，你现在提供可以研究的方向，需要和编译原理相关"D:\comp_sci\CS323\CS323_编译原理-教学大纲.pdf"

<details><summary>2 previous messages</summary>

> 我会用 PDF 技能读教学大纲，核对课程要求，再结合你们的硬件和深度学习编译器的一手资料，给出几个偏算子的选题，并说明每个方向能用什么实验回答编译原理问题。
>
> <details><summary>Ran 2 commands, searched the web</summary>
>
> - Ran `Get-Content 'C:/Users/qq275/.codex/plugins/cache/openai-primary-runtime/pdf/26.1116.12010/skills/pdf/SKILL.md' -TotalCount 150; Get-Item 'D:/comp_sci/CS323/CS323_编译原理-教学大纲.pdf'; Get-Command pdftotext -ErrorAction SilentlyContinue; python -c "import importlib.util as u; print([(m,bool(u.find_spec(m))) for m in ('pypdf','fitz','pdfplumber')])"`
>
> Searched the web for `TVM automated end to end optimizing compiler deep learning tensor graph operator optimization OSDI 2018 TVM dlight relax FuseOps official ...`
>
> - Ran `$env:PYTHONIOENCODING='utf-8'; @'
> import fitz
> from pathlib import Path
> p=next(Path('..').glob('CS323_*.pdf')); d=fitz.open(p)
> for i,pg in enumerate(d):
>  print('PAGE',i+1,pg.get_text()[:6500])
> '@ | python -`
>
> Searched the web for `https://triton-lang.org/main/getting-started/tutorials/02-fused-softmax.html`
>
> </details>
</details>

**可以偏算子，而且我最推荐你们研究线性层 `Y = ReLU(XW + b)`。** 这个题目能把 *Graph-level versus operator-level optimizations* 变成一个可以用实验回答的问题：**编译器把 BiasAdd 和 ReLU 融入 MatMul 后，这些计算可以放到哪一层循环里？矩阵分块又会怎样改变融合的收益？**

它和 CS323 有直接对应。教学大纲第 3–4 页的第 5 章讲**中间表示与表达式翻译**，第 7 章讲**目标代码中的地址、基本块和代码生成**，第 8 章讲**数据流分析与循环处理**。你们可以在同一个例子里展示张量图如何表示依赖、编译器如何判断变换合法，以及最后生成了怎样的循环和访存代码。:codex-file-citation{path="D:/comp_sci/CS323/CS323_编译原理-教学大纲.pdf" purpose="source"}

| 可选方向 | 图级研究什么 | 算子级研究什么 | 适合你们的原因 |
|---|---|---|---|
| **① MatMul + BiasAdd + ReLU** | 哪些节点可以融合？中间张量若还有第二个使用者，能否省掉它？ | 沿 M、N、K 分块时，偏置和激活应放在哪层循环？ | **首选。** 有清楚的合法性反例，CPU 即可完成，MLIR 官方教程有接近的实现起点。[MLIR Transform 教程](https://mlir.llvm.org/docs/Tutorials/transform/Ch1/) |
| **② Softmax 融合与并行归约** | 将逐行最大值、减法、指数、求和、除法组合后，哪些中间数组可以省掉？ | 一行由一个线程块处理，还是拆成多个块？行宽变化时，归约与同步成本如何变化？ | **最适合想深入 GPU 算子的团队。** 单张 GPU 即可。已有教程覆盖整行适合片上存储的情况，你们可以研究这一条件的边界。[Triton Fused Softmax](https://triton-lang.org/main/getting-started/tutorials/02-fused-softmax.html) |
| **③ Transpose + ReduceSum 的布局优化** | 编译器能否把转置吸收到下游归约的轴和索引映射里，省去一次显式转置？ | 归约变成跨步访存后，如何选择循环次序和线程映射？ | **最适合研究两层优化之间的权衡。** 图上少了一个节点，生成的访问模式却可能变差，两种效果可以分别检验。[XLA:GPU 代码生成文档](https://openxla.org/xla/emitters) |

**方向①最值得写的是“融合的合法位置”。** 对某个输出元素，MatMul 要先沿 K 维完成累加，再加偏置并执行 ReLU。假设两个 K 分块对该元素的贡献分别是 `−2` 和 `3`，偏置为零。正确结果是 `ReLU(−2 + 3) = 1`。如果对每个分块先做 ReLU 再相加，就会得到 `0 + 3 = 3`。因此，编译器可以在**一个输出块完成全部 K 归约之后**立即执行激活并写回，从而省去完整中间矩阵；把激活移入部分和的计算则会改变程序含义。这个反例同时给出了**数据依赖、合法变换和正确性测试**。MLIR 的结构化算子正好保留了区分并行维度与归约维度所需的信息。[MLIR 结构化算子教程](https://mlir.llvm.org/docs/Tutorials/transform/Ch0/)

实验建议用 **同一份 FP32 输入图、同一 CPU 后端、四种配置**。将图级变量具体定义为“BiasAdd/ReLU 是否与 MatMul 共同生成输出”，将算子级变量定义为“MatMul 是否采用指定的循环分块”。

| 配置 | 融合 | MatMul 分块 | 这组比较能回答什么 |
|---|---|---|---|
| A | 关 | 关 | 基线的中间张量与循环是什么样？ |
| B | 开 | 关 | B 对 A：单独融合省去了哪些写回和重读？ |
| C | 关 | 开 | C 对 A：保持图边界时，分块如何改变访问顺序和数据复用？ |
| D | 开 | 开 | D 对 C，再与 B 对 A 比较：分块后，融合带来的收益是否变化？ |

每组保留三份证据就够写出一节完整分析：**变换前后的张量 IR**，标出生产者、消费者和中间结果；**生成的循环或低层 IR**，标出分配、写回以及 ReLU 相对 K 循环的位置；**数值校验与耗时**，覆盖可整除和不可整除的矩阵尺寸。四组使用同一后端和相同的其余优化，并从实际 IR 确认配置确实不同。MLIR 教程里的融合变换可能借助分块来表达，因此要特别核对 B 有没有同时改变 MatMul 的分块；如果变了，那组数据就不能用来估计单独融合的贡献。[MLIR Transform 教程](https://mlir.llvm.org/docs/Tutorials/transform/Ch1/)

你们可以把**“中间结果多一个消费者”**作为自己的小扩展。原图只返回 `Y`，对照图同时返回 `T = XW` 和 `Y = ReLU(T + b)`。第二张图中，`T` 对调用者可见，编译器仍可融合部分计算，却必须交付 `T`。比较两张图中究竟还需写出哪些张量，就能复用你们之前 SSA 实验里已经掌握的**定义—使用关系**，也能解释为什么同一种融合在两张图上的收益可能不同。

我会把题目定为 **《深度学习编译器中算子融合与循环分块的交互：以含 ReLU 的线性层为例》**。如果组员更想把主要精力投入 GPU 归约和线程映射，就选方向②，题目收窄为 **《行宽如何影响 Softmax 的融合与归约策略》**。两者都能偏算子，前者与现有编译原理基础衔接得更好。

> Graph-level 和operator-level optimizations分别是什么

**Graph-level optimization（图级优化）**把一段计算表示成一张图：节点是算子，边表示一个算子的输出被另一个算子使用。编译器观察**多个算子之间的关系**，决定哪些计算可以合并、哪些重复计算可以消除、哪些中间张量需要保留。

**Operator-level optimization（算子级优化）**关注**一个算子内部怎样执行**。给定算子的数学定义，编译器选择循环顺序、分块大小、向量指令或 GPU 线程分工，生成适合目标硬件的代码。

用你们考虑的线性层 `Y = ReLU(XW + b)`，最容易看出区别：

| | 图级优化 | 算子级优化 |
|---|---|---|
| **编译器看到什么** | `MatMul → BiasAdd → ReLU` 三个相连的节点 | `MatMul` 内部沿 M、N、K 三个维度进行的循环计算 |
| **具体做什么** | 如果矩阵乘积只供后面两步使用，可以将三步融合。每个输出块算完后直接加偏置、做 ReLU，再写出 Y | 把矩阵划成小块，调整循环顺序，使加载的一块 X 或 W 能参与多次乘加 |
| **为什么可能更快** | 省去完整中间矩阵的写回和重读，在 GPU 上还可能减少 kernel 启动次数 | 提高缓存或共享内存中的数据复用，让执行单元更有效地工作 |
| **编译原理联系** | 中间表示、定义—使用关系、数据依赖与等价变换 | 循环变换、地址计算、向量化与目标代码生成 |

两层会在生成代码时相遇。**融合**决定 ReLU 能否随 MatMul 一起计算，**算子内部的调度**决定 ReLU 具体放在哪层循环。对每个输出元素，必须先完成整个 K 维的累加，才能执行 ReLU。假如两个部分和是 `−2` 和 `3`，正确结果是 `ReLU(−2 + 3) = 1`；如果每个部分和先做 ReLU 再相加，就变成 `0 + 3 = 3`。

所以读一项优化时，可以问两个问题：**它改变了算子之间的组合与数据流吗？它改变了算子内部的循环、访存或指令吗？** 第一问对应图级，第二问对应算子级，同一次编译可以同时涉及两者。[MLIR 结构化算子教程](https://mlir.llvm.org/docs/Tutorials/transform/Ch0/)

> Response annotation
>
> > MatMul + BiasAdd + ReLU
>
> User comment: 现在选择这个写一个完整的实验方案

<details><summary>3 previous messages</summary>

> Stream error
>
> Reconnecting 5/5
> request timed out
>
> 我会把完整方案写进仓库，重点写清四组对照怎样实现、怎样从 IR 确认融合与分块确实独立，以及正确性和性能数据分别能回答什么问题。
>
> <details><summary>Created a file, ran 3 commands, searched the web</summary>
>
> Searched the web for `https://mlir.llvm.org/docs/Tutorials/transform/Ch1/`
>
> - Ran `Get-Location; rg --files -g '*.md' -g '!analysis/evidence/**' -g '!output/**' | Select-Object -First 75; git status --short; wsl -d Ubuntu -- bash -lc 'for t in mlir-opt-18 mlir-translate-18 clang-18 opt-18; do command -v "$t"; done'`
>
> - Ran `Get-Content -Encoding utf8 -LiteralPath text/算子方向.md -TotalCount 90; Get-ChildItem -Name -Force; Get-ChildItem text -Name`
>
> - Wrote `./text/线性层融合与分块实验方案.md` (+123 -0)
>
> - Ran `Get-Item 'text/线性层融合与分块实验方案.md' | Select-Object Name,Length; rg -n '^## |核心合计|2 MiB' 'text/线性层融合与分块实验方案.md'; git status --short`
>
> </details>
</details>

:codex-annotation{index="1" id="cdbc4e8a-7b37-4e5a-8f98-7b93c5d89545"}

完整方案已写入 [《线性层融合与分块实验方案》](./text/线性层融合与分块实验方案.md)。

**核心研究问题是：对 `Y = ReLU(XW + b)`，编译器可以在哪一层循环融合偏置和激活？矩阵乘法分块后，融合的收益会放大还是缩小？**

方案采用**单机 CPU、单线程、FP32**。从同一张张量图生成四个版本，用 Clang 导出 LLVM IR 和汇编，核对两项变换实际改变了哪些循环和访存。

| | MatMul 不分块 | MatMul 分块 |
|---|---|---|
| **不融合** | A：先写出乘积，再分别执行 BiasAdd、ReLU | C：分块计算乘积，沿用 A 的后处理 |
| **融合** | B：每个元素完成 K 维累加后，直接计算并写出 Y | D：每个输出块完成全部 K 维累加后，直接计算并写出 Y |

报告可以围绕两个具体结果展开：

- **合法性。** 若两个 K 分块的部分和为 `−2` 和 `3`，正确输出是 `ReLU(−2+3)=1`，提前对每块做 ReLU 会得到 `3`。这个反例能解释为什么激活必须放在完整归约之后，并可直接用作正确性测试。
- **收益与交互。** 固定 `M=256、N=512`，把 K 从 16 增至 512。若两个完整中间张量的写入和读回都被消除，两种形状都预计省去 **2 MiB 的逻辑读写**，但乘加工作量相差 32 倍。比较 `A/B` 与 `C/D`，就能检验同样的图级变换在不同算子调度下是否产生不同收益。

文档还给出了四种输入形状、尾块与数值校验、配对计时方法，以及让中间乘积 `T` 成为第二个输出的扩展实验。**核心工作预计 24–41 人时**，双输出扩展另需 4–8 人时。当前交付为实验方案，性能结果待运行取得。

> 那你现在完成实验

<details><summary>6 previous messages</summary>

> 我会按方案实现同一张图的四种编译配置，在本机 CPU 上完成正确性检查、计时和双输出扩展，并把代码、原始数据和结论放回仓库。
>
> <details><summary>Created 3 files, ran 4 commands</summary>
>
> - Ran `Get-Location; git status --short; rg --files code analysis text | Select-Object -First 85; wsl -d Ubuntu -- bash -lc 'pwd; echo $PATH; command -v clang-18; command -v opt-18; lscpu | head -25; taskset -pc $$; python3 --version; ls /sys/devices/system/cpu/cpu0/cache/index*/size'`
> - Ran `wsl -d Ubuntu --exec python3 -c "import shutil,os,importlib.util as u;print(shutil.which('clang-18'),os.sched_getaffinity(0),u.find_spec('numpy'),u.find_spec('matplotlib'))"; python -c "import matplotlib; print(matplotlib.__version__)"; Get-Content .gitignore`
> - Wrote `./code/linear/generate.py` (+85 -0)
> - Wrote `./code/linear/driver.cpp` (+120 -0)
> - Wrote `./code/linear/run.py` (+77 -0)
> - Ran `wsl -d Ubuntu --cd /mnt/d/comp_sci/CS323/report --exec python3 code/linear/run.py analysis/linear/results`
> - Ran `Get-ChildItem analysis/linear/results; Get-Content analysis/linear/results/manifest.json -Tail 16; Get-Command python; git status --short`
>
> </details>
>
> 六个版本已生成，包括返回中间乘积的 C2、D2。`BK=1` 的 AddressSanitizer 构建已通过 84 组数值与内存检查，覆盖了跨块抵消和偏置重复累加的反例。正式构建正在用 `BK=32` 运行配对计时。
>
> <details><summary>Created a file, ran 4 commands</summary>
>
> - Wrote `./code/linear/analyze.py` (+64 -0)
> - Ran `Get-Content analysis/linear/results/manifest.json -TotalCount 25; wsl -d Ubuntu --exec sh -c 'ls -t /tmp/tmp*/run.txt 2>/dev/null | head -1 | xargs -r tail -3'`
> - Ran `wsl -d Ubuntu --exec sh -c 'for f in /tmp/tmp*/[ABCD]*.ll; do echo "$f"; head -8 "$f" | tail -2; done'; Get-Content analysis/linear/results/checks-asan.csv -Tail 4`
> - Ran `python code/linear/analyze.py analysis/linear/results; Get-Content analysis/linear/results/effects.csv; Get-Content analysis/linear/results/latency.csv; Get-Content analysis/linear/results/checks.csv -Tail 6; rg -c 'vmulps|vfmadd' analysis/linear/results/generated/*.s`
> - Ran `@'
> from pathlib import Path
> import csv,collections,re
> p=Path('analysis/linear/results')
> for fn in sorted((p/'generated').glob('*.s')):
>  s=fn.read_text();print(fn.name, {op:len(re.findall(r'\b'+op+r'\b',s)) for op in ('vmulss','vmulps','vaddps','vmaxps','vfmadd231ps')})
> r=list(csv.DictReader((p/'checks.csv').open()));print('maxerr=',max(float(x['max_Y_error']) for x in r),'activation flips',sum(int(x['activation_disagreements']) for x in r),'T worst',max(float(x['max_T_error_if_dual']) for x in r))
> r=list(csv.DictReader((p/'timings.csv').open()));print('below50ms',sum(float(x['seconds'])<.05 for x in r),'min',min(float(x['seconds']) for x in r));print('order & repeats',set((x['M'],x['K'],x['N'],x['repeats']) for x in r))
> for g in 'ABCD':
>  ir=(p/'generated'/f'{g}.ll').read_text().splitlines();print(g,[(i+1,l.strip()) for i,l in enumerate(ir) if 'fmul <' in l or ('fmul float' in l)][:3]);print([(i+1,l.strip()) for i,l in enumerate(ir) if 'ptr %t,' in l or 'ptr %u,' in l][:3])
> '@ | python -`
>
> </details>
>
> 四种形状的 400 条计时记录已采完。短归约形状中，单输出融合加速比从未分块的 1.045× 提高到分块后的 1.178×；同一形状改为同时返回矩阵乘积后，融合加速比降到了 0.953×。我会把这个反转与实际 IR 中保留的写入放在一起分析。
>
> <details><summary>Created a file, ran 2 commands</summary>
>
> - Ran `Get-Content analysis/linear/results/generated/D.c; Get-Content analysis/linear/results/generated/D2.c; rg -n 'readnone %u|vmulps' analysis/linear/results/generated/D2.ll analysis/linear/results/generated/D.s | Select-Object -First 5; wsl -d Ubuntu --exec sh -c 'ls /sys/devices/system/cpu/cpu0/topology/thread_siblings_list && cat /sys/devices/system/cpu/cpu0/topology/thread_siblings_list'; git check-ignore analysis/linear/results/generated/A.s`
> - Wrote `./analysis/linear/README.md` (+50 -0)
> - Ran `@'
> import csv,re,json,hashlib
> from pathlib import Path
> root=Path('analysis/linear'); res=root/'results'; m=json.loads((res/'manifest.json').read_text());assert m['status']=='passed';assert all(hashlib.sha256((Path('code/linear')/n).read_bytes()).hexdigest()==h for n,h in m['source_hashes'].items()); assert all((root/t).exists() for t in re.findall(r'\]\(([^)]+)\)',(root/'README.md').read_text(encoding='utf8'))); print('Hashes and report links verified')
> '@ | python -; git status --short`
>
> </details>
</details>

已完成 `MatMul + BiasAdd + ReLU` 的四组对照和双输出扩展。在 i9-14900HX 单线程上，6 个实现通过了逐元素正确性检查，共采集 400 条配对计时记录。代码、生成的 LLVM IR、汇编和原始数据均已保存。[完整实验报告](./analysis/linear/README.md) · [原始计时](./analysis/linear/results/timings.csv)

**最值得写进报告的发现是，中间乘积 `T=XW` 是否还要返回给调用者，可以改变融合收益的方向。** 在 `256×16×512` 的分块计算中，只返回 `Y` 时，融合加速 **1.178×**；同时返回 `T` 和 `Y` 时，融合反而慢了约 **4.9%**。LLVM IR 显示，单输出融合完全消除了对 `T` 和偏置中间数组 `U` 的访问。双输出融合仍能消除 `U`，但必须写出 `T`。实验确认了这项存储差异，具体减速原因仍需硬件计数器验证。[单输出 IR](./analysis/linear/results/generated/D.ll) · [双输出 IR](./analysis/linear/results/generated/D2.ll)

| 输入形状 M×K×N | 未分块时的融合加速比 | 分块后的融合加速比 |
|---|---:|---:|
| 256×16×512 | 1.045× | **1.178×** |
| 256×512×512 | 0.998× | **1.021×** |
| 1×512×512 | 0.997× | 1.017× |
| 127×259×193，含尾块 | 0.990× | **1.046×** |

前两行的输出大小相同，融合都省去了 **2 MiB 的中间数组逻辑读写**。当 K 从 16 增至 512，分块后的融合加速比从 1.178× 降至 1.021×。单行输入的交互区间覆盖 1，本次测量无法分辨分块是否改变了融合收益。[配对统计与 95% 区间](./analysis/linear/results/effects.csv)

实现采用固定模式的图改写生成器，经 C 循环交给 Clang 18 编译。代码生成还有一项直接可见的差异：基础循环使用标量乘法，分块版本沿连续输出列生成了 8 路 FP32 向量乘法。因此，报告中的**分块收益**对应分块、循环次序和向量化共同构成的调度效果。[图与循环生成器](./code/linear/generate.py) · [实验图表](./analysis/linear/results/paired-results.png)

> 是否需要进行下一步实验

<details><summary>3 previous messages</summary>

> Stream error
>
> Reconnecting... waiting for network
> Connection failed: error sending request
>
> Stream error
>
> Reconnecting... waiting for network
> Connection failed: error sending request
>
> Stream error
>
> Reconnecting... waiting for network
> Connection failed: error sending request
</details>

**现有实验已经足够回答课程报告的主问题。** 你们有融合开关 × 分块开关的四组对照、有正确性反例、有 LLVM IR 和汇编，也测到了融合加速、减速和效果不明显的情形。**如果准备把“双输出使融合收益反转”写成报告的主要发现，我建议再做一轮独立复测。** 这是目前最值得补的一步。

原因在于，`256×16×512` 是整篇报告里最有辨识度的一组结果。同样的输入和分块策略，只返回 `Y` 时，融合加速 **1.178×**；要求同时返回 `T=XW` 和 `Y` 后，融合反而慢了约 **4.9%**。IR 已经解释了为什么必须多写一份 `T`，但当前 20 个配对批次都来自同一次 WSL 会话。独立复测能回答一个更直接的问题：**这个反转能否稳定复现？** [配对结果与区间](./analysis/linear/results/effects.csv)

| 补充实验 | 具体做法 | 在报告中能回答什么 |
|---|---|---|
| **优先做：复测双输出反转** | 只选 `256×16×512` 和 `256×512×512`，测 C、D、C2、D2。分 3–5 次独立启动进程，至少跨两个时间段。保持编译产物、绑定核心和输入一致，每次改变组间执行顺序的随机种子。 | 分别列出每次运行的 `C/D` 和 `C2/D2`。若短 K 下持续出现前者大于 1、后者小于 1，就可以写成可重复观察；若方向波动，报告波动本身，并保留已确定的 IR 结论。 |
| **时间充裕再做：检验向量化的作用** | 固定 `256×512×512`，沿用 A、C，额外编译一组关闭 LLVM Loop 和 SLP 向量化的版本。比较开关向量化前后的 `A/C`，并核对 **MatMul 乘加循环**中的向量指令。 | 目前 A/C 同时改变了分块、访问次序和向量化机会。这个对照能检验分块调度的优势有多少依赖自动向量化；由于开关也作用于后处理，不能直接把时间差当作 MatMul 的纯 SIMD 贡献。 |

**我的取舍是先做第一项，然后开始写正文。** 如果你们希望把报告重心进一步放到算子级代码生成，再加第二项。前者增强最有意思的实测结论，后者加深与编译原理的联系；现阶段都比增加更多矩阵尺寸或 GPU 型号更有价值。

> 你现在完成两个补充实验

<details><summary>9 previous messages</summary>

> 我会用上一轮保存的代码完成两项补测：先在多个独立进程中复测双输出反转，再用相同输入和配对计时比较 A、C 开关自动向量化的结果，并核对乘加循环的汇编。
>
> <details><summary>Ran a command</summary>
>
> - Ran `Get-Location; git status --short; Get-Content code/linear/driver.cpp; Get-Content code/linear/run.py; Get-Content analysis/linear/results/manifest.json -TotalCount 30; rg --files -g AGENTS.md`
>
> </details>
>
> Context compaction
>
> Source: automatic
> Status: completed
>
> <details><summary>Created 3 files, ran 12 commands</summary>
>
> - Ran `rg --files analysis/linear code/linear | Select-Object -First 110`
> - Ran `Get-Content -Encoding utf8 code/linear/driver.cpp`
> - Ran `git status --short; wsl -d Ubuntu --exec sh -c 'which clang-18 g++ python3'`
> - Ran `Get-Content -Encoding utf8 analysis/linear/README.md | Select-Object -Last 60; Get-Content analysis/linear/results/generated/C.c`
> - Ran `Get-Content -Encoding utf8 code/linear/run.py | Select-Object -First 160`
> - Wrote `./code/linear/supplement/bench.cpp` (+80 -0)
> - Wrote `./code/linear/supplement/run.py` (+91 -0)
> - Ran `wsl -d Ubuntu --cd /mnt/d/comp_sci/CS323/report --exec python3 code/linear/supplement/run.py analysis/linear/supplement/results`
> - Ran `Get-Content -Encoding utf8 code/linear/analyze.py | Select-Object -First 100; Get-Content analysis/linear/results/generated/A.c`
> - Ran `Get-ChildItem analysis/linear/supplement/results/generated -Name; python -c "import numpy; print(numpy.__version__)"`
> - Ran `Get-Content -Encoding utf8 analysis/linear/supplement/results/manifest.json | Select-Object -First 30; Get-Content -Encoding utf8 analysis/linear/results/effects.csv | Select-String 'C2/D2|,A/C,'`
> - Ran `rg -n 'fmul |vmulps|vmulss' analysis/linear/supplement/results/generated | Select-Object -First 75`
> - Wrote `./code/linear/supplement/analyze.py` (+54 -0)
> - Ran `(Get-Content -Raw analysis/linear/supplement/results/manifest.json | ConvertFrom-Json).runs | Format-Table; Get-Content analysis/linear/supplement/results/checks.csv | Select-Object -Last 6; rg -n -m 6 'vaddps|vmaxps' analysis/linear/supplement/results/generated/A.s; rg -n -m 6 'vaddps|vmaxps|vaddss' analysis/linear/supplement/results/generated/C.s`
> - Ran `@'
> import csv,collections,statistics
> from pathlib import Path
> folder=Path("analysis/linear/supplement/results")
> runs=collections.defaultdict(lambda:collections.defaultdict(dict))
> for r in csv.DictReader((folder/"timings.csv").open()):
>  runs[r["run"],r["K"]][r["batch"]][r["group"]]=float(r["seconds"])/int(r["repeats"])
> for key, blocks in runs.items():
>  dual=key[0].startswith("dual")
>  pairs=[("C","D"),("C2","D2")] if dual else [("A","C"),("A_off","C_off"),("A_off","A"),("C_off","C")]
>  print(key,[(p,round(statistics.median(b[p[0]]/b[p[1]] for b in blocks.values()),3)) for p in pairs])
> '@ | python -`
>
> </details>
>
> 第一轮两次独立复测中，短归约都出现了同一方向的变化：只输出 Y 时融合更快，同时输出乘积 T 和 Y 时融合略慢。向量化对照也已跑完一轮，汇编确认只有分块版本的矩阵乘内层生成了 8 路浮点乘法。第二个采样窗口将检验这些结果能否重复。
>
> <details><summary>Created a file, edited 2 files, ran 5 commands</summary>
>
> - Ran `Get-Date -Format o; Get-ChildItem analysis/linear/supplement/results/generated | Select-Object Name,Length; Get-ChildItem analysis/linear/results/generated/A.s,analysis/linear/supplement/results/generated/A.s,analysis/linear/results/generated/C.s,analysis/linear/supplement/results/generated/C.s | Get-FileHash | Select-Object Hash, @{n='file'; e={Split-Path $_.Path -Leaf}}`
> - Wrote `./code/linear/supplement/analyze.py` (+27 -0)
> - Wrote `./code/linear/supplement/analyze.py` (+1 -1)
> - Wrote `./analysis/linear/supplement/README.md` (+26 -0)
> - Ran `Get-Date -Format o; (Get-Content -Raw analysis/linear/supplement/results/manifest.json | ConvertFrom-Json).runs | Format-Table; (Get-FileHash analysis/linear/results/generated/C.s).Hash -eq (Get-FileHash analysis/linear/supplement/results/generated/C.s).Hash; (Get-FileHash analysis/linear/results/generated/A.s).Hash -eq (Get-FileHash analysis/linear/supplement/results/generated/A.s).Hash`
> - Ran `@'
> import csv,collections,numpy as np
> from pathlib import Path
> p=Path("analysis/linear/supplement/results"); idx=np.random.default_rng(323).integers(0,20,(10000,20))
> runs=collections.defaultdict(lambda:collections.defaultdict(dict))
> for r in csv.DictReader((p/"timings.csv").open()):
>  runs[r["run"],r["K"]][r["batch"]][r["group"]]=float(r["seconds"])/int(r["repeats"])
> for key, blocks in runs.items():
>  dual=key[0].startswith("dual")
>  pairs=[("C","D"),("C2","D2")] if dual else [("A","C"),("A_off","C_off"),("A_off","A"),("C_off","C")]
>  for a,b in pairs:
>   t=np.array([z[a]/z[b] for z in blocks.values()])
>   print(key,a,b,np.round([np.median(t),*np.percentile(np.median(t[idx],axis=1),[2.5,97.5])],3))
> '@ | python -`
> - Wrote `./analysis/linear/README.md` (+4 -0)
> - Ran `@'
> from pathlib import Path
> import re
> p=Path("analysis/linear/supplement/README.md")
> print([(ref,(p.parent/ref).exists()) for ref in re.findall(r'\]\(([^)]+)\)',p.read_text(encoding="utf8"))])
> '@ | python -`
> - Ran `python code/linear/supplement/analyze.py analysis/linear/supplement/results; if ($LASTEXITCODE -eq 0) { Get-Content analysis/linear/supplement/results/effects.csv }`
>
> </details>
>
> 六次独立进程都已跑完，800 条计时记录和 40 项输出校验均已核对。短归约的双输出融合在四次复测中都略慢，其中一次的区间跨过持平线；我会在报告里保留这一区别，并列出每次复测的结果。
>
> Viewed an image
>
> <details><summary>Edited a file, ran 2 commands</summary>
>
> - Ran `Get-Content analysis/linear/supplement/results/latency.csv | Select-String 'vector'; Get-Content analysis/linear/supplement/results/checks.csv | Select-Object -First 10`
> - Wrote `./analysis/linear/supplement/README.md` (+32 -0)
> - Ran `@'
> from pathlib import Path
> import re, csv, json, hashlib
> p=Path("analysis/linear/supplement")
> m=json.loads((p/"results/manifest.json").read_text())
> assert m["status"]=="complete" and len({r["pid"] for r in m["runs"]})==6
> for f in [p/"README.md", p.parent/"README.md"]:
>  for ref in re.findall(r'\]\(([^)]+)\)',f.read_text(encoding="utf8")):
>   assert (f.parent/ref).exists(),ref
> for f in [Path("code/linear/supplement/bench.cpp"),Path("code/linear/supplement/run.py")]:
>  assert hashlib.sha256(f.read_bytes()).hexdigest()==m["sha256"][f.name]
> for name,n in [("timings",800),("checks",40),("effects",34),("latency",40)]:
>  with (p/"results"/(name+".csv")).open() as f:
>   assert sum(1 for _ in csv.DictReader(f))==n
> print("Validated all links, source hashes, 6 processes, 800 measurements, 40 checks, 34 effects and 40 latency summaries.")
> '@ | python -`
>
> </details>
</details>

两项补充实验都已完成。在 i9-14900HX 单核上，6 个独立进程共采集了 800 条计时记录，40 项逐元素正确性检查全部通过。[完整实验报告](./analysis/linear/supplement/README.md)

**实验一：保留矩阵乘积 T，会削弱短归约上的融合收益。** 对 `MatMul + BiasAdd + ReLU`，当形状为 `256×16×512`、只输出激活值 Y 时，四次复测中融合均加速 **1.142–1.196 倍**。同时输出 T 和 Y 时，四次的融合耗时均上升，幅度为 **2.1%–4.5%**。其中一次的 95% 区间包含持平点，但四次都能清楚区分单输出与双输出的融合收益。将 K 增至 512 后，没有观察到稳定反转。因此，报告应把这一结论限定在短归约形状。:codex-annotation{index="1" id="cdbc4e8a-7b37-4e5a-8f98-7b93c5d89545"} [逐次结果与区间](./analysis/linear/supplement/results/effects.csv)

**实验二：分块改变了编译器能够向量化的循环。** 在 `256×512×512` 上，默认开启 LLVM 自动向量化时，分块版本 C 比朴素版本 A 快 **5.80–6.23 倍**；同时关闭 Loop 和 SLP 向量化后，优势缩至 **2.05–2.07 倍**。汇编解释了差异：A 沿 K 顺序累加同一个输出，乘法保持标量；C 的内层更新相邻输出列，编译器生成了一条可同时处理 8 个 FP32 值的 `vmulps`。这直接对应编译原理中的**循环依赖分析、循环变换和指令选择**。计时覆盖整层，向量化开关也影响偏置和激活，因此不能把全部时间差都归给矩阵乘内层。:codex-annotation{index="1" id="254c09cd-2e91-44e7-93ac-2be6e4efc328"} [默认汇编](./analysis/linear/supplement/results/generated/C.s) · [关闭向量化后的汇编](./analysis/linear/supplement/results/generated/C_off.s)

这两项结果可以作为报告的两条主线：**图级优化看哪些中间值必须保留，算子级优化看哪些输出能够并行计算。** 两个采样窗口均来自同一台机器的同一次 WSL 会话，数值结论应限定在本次平台和形状内。

<details><summary>2 previous messages</summary>

> 我会核对 `1.196` 对应的原始计时、每批调用次数和统计区间，区分计时器能记录多少位，以及实验结果能支持多少位。
>
> <details><summary>Ran 2 commands</summary>
>
> - Ran `@'
> import csv, pathlib, statistics as s
> p=pathlib.Path('analysis/linear/supplement/results')
> r=[x for x in csv.DictReader((p/'timings.csv').open()) if x['run']=='dual-813' and x['K']=='16' and x['group'] in ('C','D')]
> a={g:{int(x['batch']):float(x['seconds']) for x in r if x['group']==g} for g in ['C','D']}
> v=[a['C'][i]/a['D'][i] for i in range(20)]
> print(r[:2],set(x['repeats'] for x in r),min(v),max(v),s.median(v),sorted(v)[9:11])
> for x in csv.DictReader((p/'effects.csv').open()):
>  if x['run']=='dual-813' and x['K']=='16' and x['contrast']=='C/D':print(x)
> '@ | python -`
> - Ran `Get-Content -Encoding utf8 code/linear/supplement/bench.cpp | Select-String 'chrono|repeats|printf' ; Get-Content -Encoding utf8 analysis/linear/supplement/README.md | Select-Object -First 19`
>
> </details>
</details>

你标出的 **1.196 倍**是一次独立运行得到的加速比中位数，**95% 区间为 1.182–1.213 倍**。表格保留三位小数是为了方便核对；正文写成“约 **1.20 倍**”更合适。:codex-annotation{index="1"}

这次运行分为 **20 个批次**。每批分别连续调用未融合版本 C 和融合版本 D 各 **344 次**，记录两组总耗时，再计算 C/D。20 个比值的中位数是 `1.196398…`。原始总耗时以秒记录到小数点后 9 位，末位代表 **1 纳秒**；实验没有逐次计时，因此无法据此估计单次算子调用的计时误差。上述区间描述的是这一次进程内中位数的不确定性。[原始计时](./analysis/linear/supplement/results/timings.csv) · [统计区间](./analysis/linear/supplement/results/effects.csv)

> 所以计时是很多次重复的运算然后÷N吗

对。**每次前后只读两次计时器，中间连续执行 \(N\) 次相同的运算；总耗时除以 \(N\)，就是这一批里每次调用的平均耗时。**

你标出的那次实验里，\(N=344\)。每个批次分别测未融合版本 C 和融合版本 D，各运行 344 次。因为两者的重复次数相同，这一批的加速比可以直接用 **C 的总耗时 ÷ D 的总耗时**。

这样测了 **20 个批次**，最后取 20 个加速比的**中位数**，得到表里的 **1.196 倍**。

> Response annotation
>
> > 两项补充实验都已完成。在 i9-14900HX 单核上，6 个独立进程共采集了 800 条计时记录，40 项逐元素正确性检查全部通过。
>
> User comment: 是否需要进行下一步实验

**按这篇编译原理课程报告目前的目标，可以结束实验，开始写作。** 现有结果已经能回答两个研究问题，而且都有代码和测量数据支撑。:codex-annotation{index="1" id="73e69472-1149-4fb8-828c-513b5f680a1b"}

- **图级优化在什么条件下有收益？** 在短归约形状上，只输出 Y 时，四次复测都观察到融合加速。要求同时输出 T 和 Y 后，四次的融合收益都下降。长归约上没有观察到稳定反转。这样既能讲清楚计算图中间值的用途如何约束融合，也能交代结论适用的形状。
- **算子级调度为什么会影响性能？** 在 `256×512×512` 上，分块版本相对朴素版本的加速比，开启向量化时为 **5.80–6.23 倍**，关闭后为 **2.05–2.07 倍**。源代码、LLVM IR 和汇编能串起这条因果链：改变内层循环次序，使相邻输出列可以独立更新，编译器因而能生成 SIMD 乘加序列。

**唯一值得决定的是报告的结论范围。** 现有实验由你们的生成器选择融合与分块，再由 Clang/LLVM 生成机器码。这足以写成 *MatMul + BiasAdd + ReLU 的 CPU 案例研究*。如果报告还想回答“真实深度学习编译器会不会自动选择同样的融合”，才值得补一项实验：把单输出和双输出两张图交给课程选定的框架编译器，检查优化后的 IR 是否保留 T、是否融合后处理。以当前课程目标，我建议采用案例研究的范围，把篇幅留给图改写的合法性和生成代码的解释。

> Response annotation
>
> > 还想回答“真实深度学习编译器会不会自动选择同样的融合”，才值得补一项实验：把单输出和双输出两张图交给课程选定的框架编译器，检查优化后的 IR 是否保留 T、是否融合后处理。
>
> User comment: 现在完成

<details><summary>4 previous messages</summary>

> 我会把单输出和双输出两张图交给真实框架编译器，在与原实验相同的 CPU 形状上运行并校验，再用优化后的 IR 和生成代码确认两个问题：T 是否保留，以及 BiasAdd、ReLU 最终在哪里执行。
>
> <details><summary>Ran 7 commands, searched the web</summary>
>
> - Ran `git status --short; rg -n '指定|必须使用|TVM|Inductor|XLA|框架' text -g '*.md' | Select-Object -First 60`
>
> - Ran `Get-Location; rg --files analysis/linear code/linear text -g '!password' | Select-Object -First 110`
>
> - Ran `python -c "import importlib.util as u, sys; print(sys.version); print({m:bool(u.find_spec(m)) for m in ['torch','jax','jaxlib','tensorflow','onnxruntime','numpy']})"; wsl -d Ubuntu --exec python3 -c "import importlib.util as u, sys;print(sys.version);print({m:bool(u.find_spec(m)) for m in ['torch','jax','jaxlib','tensorflow','onnxruntime','numpy']})"`
>
> Searched the web for `https://openxla.org/xla/hlo_dumps`
>
> - Ran `Get-Content -Encoding utf8 text/要求.md | Select-Object -First 35; Get-Command uv,cl,clang-cl -ErrorAction SilentlyContinue | Select-Object Name,Source`
>
> - Ran `python -c "import torch;print(torch.__version__);print(torch.__config__.show())"; if (Test-Path "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe") { & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath }`
>
> - Ran `$tmpProbe = Join-Path ([IO.Path]::GetTempPath()) ("cs323-inductor-" + [guid]::NewGuid().ToString('N'))
> New-Item -ItemType Directory -Path $tmpProbe | Out-Null
> Push-Location -LiteralPath $tmpProbe
> Import-Module 'D:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\Microsoft.VisualStudio.DevShell.dll'
> Enter-VsDevShell -VsInstallPath 'D:\Program Files\Microsoft Visual Studio\2022\Community' -SkipAutomaticLocation -DevCmdArguments '-arch=x64 -host_arch=x64'
> $env:TORCHINDUCTOR_CACHE_DIR=Join-Path $tmpProbe "cache"
> $env:TORCH_COMPILE_DEBUG="1"
> $env:TORCHINDUCTOR_COMPILE_THREADS="1"
> $env:VSLANG="1033"
> Get-Command cl | Select-Object Name
> python -c "import torch;torch.set_num_threads(1); f=torch.compile(lambda x,w,b:torch.relu(x@w+b),backend='inductor',fullgraph=True,dynamic=False); print(f(torch.ones(256,16),torch.ones(16,512),torch.ones(512))[0,0])"
> Pop-Location`
>
> - Ran `$probeDir = (Get-ChildItem -Path $env:TEMP -Directory -Filter cs323-inductor-* | Sort-Object LastWriteTime -Descending | Select-Object -First 1).FullName
> $irDir = (Get-ChildItem -LiteralPath $probeDir -Recurse -Filter ir_post_fusion.txt | Select-Object -First 1).Directory.FullName
> Get-ChildItem -LiteralPath $irDir -Name
> Get-Content (Join-Path $irDir 'ir_post_fusion.txt')
> Get-Content (Join-Path $irDir 'output_code.py') | Select-Object -First 100
> Get-Content (Join-Path $irDir 'fx_graph_readable.py') | Select-Object -First 40`
>
> </details>
>
> 本机的 PyTorch 2.7.1 CPU 后端已成功编译并执行测试图。初步生成代码显示，单输出图把矩阵乘和偏置交给 `addmm`，随后单独执行 ReLU。我会用正式的两种形状检查双输出图，并逐元素验证返回的 T 和 Y。
>
> <details><summary>Created 2 files, edited 2 files, ran 6 commands</summary>
>
> - Wrote `./code/linear/inductor/run.py` (+87 -0)
> - Ran `Import-Module 'D:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\Microsoft.VisualStudio.DevShell.dll'
> Enter-VsDevShell -VsInstallPath 'D:\Program Files\Microsoft Visual Studio\2022\Community' -SkipAutomaticLocation -DevCmdArguments '-arch=x64 -host_arch=x64'
> $env:VSLANG='1033'
> python code/linear/inductor/run.py analysis/linear/inductor/results
> exit $LASTEXITCODE`
> - Ran `rg -n 'def forward|extern_kernels|return ' analysis/linear/inductor -g 'fx_graph_transformed.py' -g 'ir_post_fusion.txt'; Get-CimInstance Win32_Processor | Select-Object -ExpandProperty Name; Get-Content -Encoding utf8 code/linear/inductor/run.py | Select-String 're.sub'`
> - Ran `Get-Content analysis/linear/inductor/results/manifest.json | Select-Object -Skip 11; Get-Content analysis/linear/inductor/results/k16-dual/ir_post_fusion.txt; Get-Content analysis/linear/inductor/results/k16-single/fx_graph_transformed.py; rg -n 'cpp_fused|extern_kernels\.|return \(buf|empty_strided_cpu\(\(' analysis/linear/inductor/results/k16-dual/output_code.py; rg -il 'Users[/\\]|AppData|D:[/\\]|qq275' analysis/linear/inductor/results`
> - Wrote `./code/linear/inductor/run.py` (+7 -1)
> - Ran `Import-Module 'D:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\Microsoft.VisualStudio.DevShell.dll'
> Enter-VsDevShell -VsInstallPath 'D:\Program Files\Microsoft Visual Studio\2022\Community' -SkipAutomaticLocation -DevCmdArguments '-arch=x64 -host_arch=x64'
> $env:VSLANG='1033'
> $verifiedRun = Join-Path $env:TEMP ("cs323-verified-" + [guid]::NewGuid().ToString('N'))
> python code/linear/inductor/run.py $verifiedRun
> if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
> Get-ChildItem -LiteralPath $verifiedRun | Copy-Item -Destination 'analysis/linear/inductor/results' -Recurse -Force`
> - Ran `$cases=Get-ChildItem analysis/linear/inductor/results -Directory
> foreach ($caseDir in $cases) {
>  $pre=(Get-FileHash (Join-Path $caseDir.FullName ir_pre_fusion.txt)).Hash
>  $post=(Get-FileHash (Join-Path $caseDir.FullName ir_post_fusion.txt)).Hash
>  Write-Output "$($caseDir.Name) pre/post equal $($pre -eq $post)"
> }
> rg -n 'extern_kernels\.(mm|addmm)\(|return \(buf|# reuse|cpp_fused_\w+\(buf' analysis/linear/inductor/results/k512-*/output_code.py`
> - Wrote `./analysis/linear/README.md` (+2 -0)
> - Wrote `./analysis/linear/inductor/README.md` (+32 -0)
> - Ran `@'
> from pathlib import Path
> import hashlib,json,re
> p=Path('analysis/linear/inductor')
> m=json.loads((p/'results/manifest.json').read_text())
> assert hashlib.sha256(Path('code/linear/inductor/run.py').read_bytes()).hexdigest()==m['driver_sha256']
> for case in m['cases']:
>  f=p/'results'/case['case']
>  assert len(list(f.glob('*')))==5
>  ir=(f/'ir_post_fusion.txt').read_bytes()
>  assert ir==(f/'ir_pre_fusion.txt').read_bytes()
>  code=(f/'output_code.py').read_text()
>  dual='dual' in case['case']
>  assert ('cpp_fused_add_relu_0(buf0, arg2_1, buf1)' in code and 'return (buf0, buf1, )' in code and 'extern_kernels.mm(' in code) if dual else ('extern_kernels.addmm(' in code and 'buf1 = buf0;' in code and 'cpp_fused_relu_0(buf1)' in code)
>  print(case['case'],case['max_abs_error'])
> for f in [p/'README.md',p.parent/'README.md']:
>  for ref in re.findall(r'\]\(([^)]+)\)',f.read_text(encoding='utf8')):
>   assert ref.startswith('https://') or (f.parent/ref).exists(),ref
> '@ | python -`
>
> </details>
</details>

**TorchInductor 会自动融合，但融合边界取决于矩阵乘积 T 是否也要作为输出。** 我在 i9-14900HX 上用 PyTorch 2.7.1 CPU 实测了 `256×16×512` 和 `256×512×512` 两个形状，两者都得到以下结果。:codex-annotation{index="1" id="0ef0fac6-a90b-42fe-9d59-9a8b8e75d19f"}

| 图输出 | 编译器实际生成的执行顺序 | T 如何处理 |
|---|---|---|
| 只返回 Y | 用 `addmm` 一次调用计算 `XW+b`，再在同一缓冲区上执行 ReLU | 生成代码无需单独保存原始乘积 T。[单输出代码](./analysis/linear/inductor/results/k16-single/output_code.py) |
| 同时返回 T 和 Y | 用 `mm` 计算 `T=XW`，再用一个循环完成 BiasAdd 和 ReLU | T 保留在第一个缓冲区，Y 写入第二个。调度 IR 明确列出 T 的两个使用者：后处理节点和图输出。[双输出 IR](./analysis/linear/inductor/results/k16-dual/ir_post_fusion.txt) |

这给报告补上了一个可验证的编译原理结论：**仅改变图的返回值，就足以改变同一后端选择的融合方式。** 原实验的 D、D2 都把偏置和激活放在矩阵乘输出块末尾，而 TorchInductor 在四个案例中都生成了两个执行步骤。因此，原实验的加速比仍应归于原生成器。

四个案例均已实际执行，每个返回张量的 131,072 个 FP32 元素全部通过 FP64 参考校验。本次验证的是融合结构与正确性，未测量 TorchInductor 延迟。[完整实验报告](./analysis/linear/inductor/README.md) · [复现脚本](./code/linear/inductor/run.py)
