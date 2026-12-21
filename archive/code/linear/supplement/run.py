"""Run from Linux with clang-18, g++, and an unused output directory."""
import csv
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import platform
import subprocess
import sys
import tempfile
import time

here = Path(__file__).resolve().parent
sources = here.parents[2] / "analysis/linear/results/generated"
out = Path(sys.argv[1]).resolve()
out.mkdir(parents=True, exist_ok=False)
asm = out / "generated"
asm.mkdir()
cpu = min(os.sched_getaffinity(0))
os.sched_setaffinity(0, {cpu})
flags = ["-O3", "-march=native", "-fno-fast-math", "-ffp-contract=off", "-fno-lto"]

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")

manifest = dict(cpu=next(line.split(":",1)[1].strip() for line in
                         Path("/proc/cpuinfo").read_text().splitlines() if line.startswith("model name")),
                logical_cpu=cpu, kernel=platform.release(), input_seed=117, batches=20,
                versions={t:subprocess.check_output([t,"--version"],text=True).splitlines()[0]
                          for t in ["clang-18","g++"]}, flags=flags, sha256={}, runs=[], commands=[])
def save():
    (out/"manifest.json").write_text(json.dumps(manifest,indent=2)+"\n")

def build(args, tmp):
    manifest["commands"].append(args)
    subprocess.run(args,cwd=tmp,check=True)

with tempfile.TemporaryDirectory() as tmpname:
    tmp=Path(tmpname)
    for name in ["A","C","D","C2","D2","A_off","C_off"]:
        variant=name.split("_")[0]
        file=variant+".c"
        (tmp/file).write_bytes((sources/file).read_bytes())
        manifest["sha256"][file]=digest(tmp/file)
        opts=flags+([f"-D{variant}={name}","-fno-vectorize","-fno-slp-vectorize"] if name.endswith("_off") else [])
        build(["clang-18",*opts,"-c",file,"-o",name+".o"],tmp)
        if variant in {"A","C"}:
            for ext, extra in [("s",[]),("ll",["-emit-llvm"])]:
                filename=name+"."+ext
                build(["clang-18",*opts,"-fno-discard-value-names","-S",*extra,file,"-o",filename],tmp)
                (asm/filename).write_bytes((tmp/filename).read_bytes())
    (tmp/"bench.cpp").write_bytes((here/"bench.cpp").read_bytes())
    build(["g++","-std=c++17",*flags,"bench.cpp",*sorted(p.name for p in tmp.glob("*.o")),"-o","bench"],tmp)
    for file in [tmp/"bench", tmp/"bench.cpp", Path(__file__)]:
        manifest["sha256"][file.name]=digest(file)
    save()
    with (out/"timings.csv").open("w",newline="") as tf, (out/"checks.csv").open("w",newline="") as cf:
        times,checks=csv.writer(tf),csv.writer(cf)
        times.writerow("run,K,batch,position,group,repeats,seconds".split(","))
        checks.writerow("run,K,group,max_Y_error,max_T_error_if_dual".split(","))
        for mode, window, seed in [("dual",1,813),("dual",1,919),("vector",1,1223),
                                   ("vector",2,1291),("dual",2,1427),("dual",2,1511)]:
            name=f"{mode}-{seed}"
            print(name,now(),flush=True)
            with subprocess.Popen(["./bench",mode,str(seed)],cwd=tmp,stdout=subprocess.PIPE,text=True) as proc:
                run=dict(name=name,window=window,seed=seed,start=now(),pid=proc.pid)
                manifest["runs"].append(run)
                save()
                count=0
                for kind,*row in csv.reader(proc.stdout):
                    if kind=="time":
                        times.writerow([name,*row])
                        count+=1
                    elif kind=="check":
                        checks.writerow([name,*row])
                    else:
                        raise ValueError(kind)
                if proc.wait() or count!=(160 if mode=="dual" else 80):
                    raise RuntimeError(name)
            tf.flush()
            cf.flush()
            run["end"]=now()
            save()
            if mode=="vector" and window==1:
                time.sleep(120)
    manifest["status"]="complete"
    save()
