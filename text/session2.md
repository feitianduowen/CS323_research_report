# 针对 选题.md 搜索我们可以参考和学习的论文以及开源的代码仓库 2. 你查看我们的已有的硬件 password 分析…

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
> <details><summary>Created 3 files, ran 11 commands</summary>
>
> - Ran `Get-Content -Encoding utf8 code/linear/driver.cpp`
> - Ran `rg --files analysis/linear code/linear | Select-Object -First 110`
> - Ran `git status --short; wsl -d Ubuntu --exec sh -c 'which clang-18 g++ python3'`
> - Ran `Get-Content -Encoding utf8 analysis/linear/README.md | Select-Object -Last 60; Get-Content analysis/linear/results/generated/C.c`
> - Ran `Get-Content -Encoding utf8 code/linear/run.py | Select-Object -First 160`
> - Wrote `./code/linear/supplement/bench.cpp` (+80 -0)
> - Wrote `./code/linear/supplement/run.py` (+91 -0)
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
> <details><summary>Created a file, edited 2 files, ran 6 commands</summary>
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
> - Ran `wsl -d Ubuntu --cd /mnt/d/comp_sci/CS323/report --exec python3 code/linear/supplement/run.py analysis/linear/supplement/results`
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
> - Ran `Get-Content -Encoding utf8 code/linear/supplement/bench.cpp | Select-String 'chrono|repeats|printf' ; Get-Content -Encoding utf8 analysis/linear/supplement/README.md | Select-Object -First 19`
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
> - Ran `Get-Location; rg --files analysis/linear code/linear text -g '!password' | Select-Object -First 110`
>
> - Ran `git status --short; rg -n '指定|必须使用|TVM|Inductor|XLA|框架' text -g '*.md' | Select-Object -First 60`
>
> - Ran `python -c "import importlib.util as u, sys; print(sys.version); print({m:bool(u.find_spec(m)) for m in ['torch','jax','jaxlib','tensorflow','onnxruntime','numpy']})"; wsl -d Ubuntu --exec python3 -c "import importlib.util as u, sys;print(sys.version);print({m:bool(u.find_spec(m)) for m in ['torch','jax','jaxlib','tensorflow','onnxruntime','numpy']})"`
>
> - Ran `python -c "import torch;print(torch.__version__);print(torch.__config__.show())"; if (Test-Path "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe") { & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath }`
>
> - Ran `Get-Content -Encoding utf8 text/要求.md | Select-Object -First 35; Get-Command uv,cl,clang-cl -ErrorAction SilentlyContinue | Select-Object Name,Source`
>
> Searched the web for `https://openxla.org/xla/hlo_dumps`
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
