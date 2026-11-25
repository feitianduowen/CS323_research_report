"""Summarize the independent short-reduction reuse sweep and draw both experiments."""
import csv
import sys
from collections import defaultdict
from pathlib import Path
from statistics import median

def analyze(folder):
    points=(1,4,8,16,32,48,64,80,96,112,128,160,256)
    out=[]
    with (folder/"dense/summary.csv").open("w", newline="") as stream:
        writer=csv.writer(stream)
        writer.writerow(["R","pairs","A_us","B_us","C_us","A_over_B","A_minus_B_us",
                         "B_wins_over_A","seed811_ratio","seed812_ratio","seed813_ratio"])
        batches=defaultdict(dict)
        for seed in (811,812,813):
            log=(folder/f"dense/checks-{seed}.txt").read_text().splitlines()
            assert {r for r in log if r.startswith("REUSE_PASS")}=={f"REUSE_PASS,16,{p},256" for p in "ABC"}
            with (folder/f"dense/timing-{seed}.csv").open() as f:
                rows=list(csv.DictReader(f));assert len(rows)==len(points)*75
            for row in rows:
                r=int(row["contract_or_r"]);rd=int(row["round"]);p=row["path"]
                assert int(row["seed"])==seed and row["test"]=="reuse" and row["size"]=="16"
                assert r in points and 0<=rd<25 and p in ("A","B","C")
                group=batches[r,seed,rd]
                assert p not in group
                group[p]=float(row["device_us"]);assert group[p]>0
        for r in points:
            runs=[[batches[r,s,i] for i in range(25)] for s in (811,812,813)]
            v=[b for run in runs for b in run]
            assert all(set(b)==set("ABC") for b in v)
            ratios=[median(b["A"]/b["B"] for b in run) for run in runs]
            pooled=median(b["A"]/b["B"] for b in v)
            writer.writerow([r,len(v),*[median(b[p] for b in v) for p in "ABC"],pooled,
                             median(b["A"]-b["B"] for b in v),sum(b["A"]>b["B"] for b in v),*ratios])
            out.append((r,pooled,min(ratios),max(ratios)))
    return out

def plot(folder,points):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    fig,(left,right)=plt.subplots(1,2,figsize=(9.3,3.5),layout="constrained")
    with (folder/"summary.csv").open() as f:
        rows=[r for r in csv.DictReader(f) if r["test"]=="graph"]
    for ret,label,shift,color in [(0,"Internal W",-.17,"#187a73"),(1,"Return W in ND",.17,"#c67532")]:
        vals=[float(r["A_over_C"]) for r in rows if int(r["contract_or_r"])==ret]
        pos=[i+shift for i in range(3)]
        left.bar(pos,vals,width=.31,color=color,label=label)
        for x,y in zip(pos,vals):left.text(x,y+.018,f"{y:.3f}",ha="center",fontsize=8)
    left.set_ylim(0,1.33);left.set_xticks(range(3),["GEMM 16","GEMM 512","Panels"])
    left.set_ylabel("ND / direct-write time");left.set_title("Dynamic weights");left.legend(fontsize=8,frameon=False)
    left.axhline(1,color=".35",lw=.8,ls="--")
    x,y,lo,hi=zip(*points)
    right.axhline(1,ls="--",color=".35",lw=.8)
    right.fill_between(x,lo,hi,alpha=.2,color="#187a73",label="Range of process medians")
    right.plot(x,y,"o-",color="#187a73",label="Pooled paired median",ms=4)
    right.set_xscale("log",base=2);right.set_xticks([1,4,16,64,256],["1","4","16","64","256"])
    right.set_title("Resident weights, GEMM K=16");right.set_xlabel("Number of GEMMs")
    right.set_ylabel("ND / (one pack + NZ GEMMs)");right.legend(fontsize=8,frameon=False)
    for ax in (left,right):ax.spines[["top","right"]].set_visible(False)
    fig.savefig(folder/"effects.png",dpi=180);plt.close(fig)

if __name__=="__main__":
    folder=Path(sys.argv[1]);points=analyze(folder)
    if "--plot" in sys.argv[2:]:plot(folder,points)
