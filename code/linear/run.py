"""Run in Linux/WSL: python3 code/linear/run.py NEW_RESULTS_DIRECTORY."""
import csv
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tempfile

from generate import generate

src = Path(__file__).resolve().parent
out = Path(sys.argv[1]).resolve()
out.mkdir(parents=True, exist_ok=False)
cpu = min(os.sched_getaffinity(0))
os.sched_setaffinity(0, {cpu})
flags = ["-O3", "-march=native", "-fno-fast-math", "-ffp-contract=off", "-fno-lto"]
manifest = dict(status="running", cpu_affinity=cpu, kernel=platform.release(),
                input_seed=117, cpu=next(l.split(":",1)[1].strip() for l in
                Path("/proc/cpuinfo").read_text().splitlines() if l.startswith("model name")),
                cache={p.name: (p/"size").read_text().strip() for p in
                       Path(f"/sys/devices/system/cpu/cpu{cpu}/cache").glob("index*")},
                versions={t:subprocess.check_output([t,"--version"],text=True).splitlines()[0]
                          for t in ["clang-18","g++"]},
                git_head=subprocess.check_output(["git","rev-parse","HEAD"],cwd=src,text=True).strip(),
                source_hashes={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in
                               [src/"driver.cpp",src/"generate.py",Path(__file__)]}, commands=[])

def save():
    (out/"manifest.json").write_text(json.dumps(manifest,indent=2))

def run(args, cwd, **kwargs):
    manifest["commands"].append(args)
    save()
    subprocess.run(args,cwd=cwd,check=True,**kwargs)

def experiment(build, smoke):
    generate(build, bk=1 if smoke else 32)
    shutil.copy(src/"driver.cpp",build)
    opts = ["-O1","-fsanitize=address","-fno-omit-frame-pointer","-ffp-contract=off"] if smoke else flags
    objects = []
    for source in sorted(build.glob("*.c")):
        name=source.stem
        run(["clang-18",*opts,"-c",source.name,"-o",name+".o"],build)
        objects.append(name+".o")
        if not smoke:
            for ext,extra in [("ll",["-emit-llvm"]),("s",[])]:
                run(["clang-18",*opts,"-fno-discard-value-names","-S",*extra,source.name,"-o",name+"."+ext],build)
    run(["g++","-std=c++17",*opts,"driver.cpp",*objects,"-o","bench"],build)
    with (build/"run.txt").open("w") as f:
        run(["./bench",*(["check"] if smoke else [])],build,stdout=f)
    checks=[]; times=[]
    for row in csv.reader((build/"run.txt").read_text().splitlines()):
        (checks if row[0]=="check" else times).append(row[1:])
    assert len(checks)==84
    for filename,header,rows in [
        ("checks-asan.csv" if smoke else "checks.csv","sample,M,K,N,group,max_Y_error,worst_Y_flat_index,activation_disagreements,max_T_error_if_dual",checks),
        ("timings.csv","M,K,N,batch,order,group,repeats,seconds",times)]:
        if rows:
            with (out/filename).open("w",newline="") as f:
                w=csv.writer(f);w.writerow(header.split(","));w.writerows(rows)
    if not smoke:
        assert len(times)==400
        dest=out/"generated";dest.mkdir()
        for p in build.iterdir():
            if p.suffix in {".ll",".s",".c",".json"}: shutil.copy(p,dest)

try:
    for smoke in [True, False]:
        with tempfile.TemporaryDirectory() as tmp:
            experiment(Path(tmp),smoke)
    manifest["status"]="passed"
finally:
    save()
