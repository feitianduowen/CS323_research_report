"""Summarize paired measurements and render the report figure (NumPy, Matplotlib)."""
import csv
from pathlib import Path
import sys
from collections import defaultdict
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

folder = Path(sys.argv[1])
groups = defaultdict(lambda: defaultdict(dict))
with (folder/"timings.csv").open() as f:
    for row in csv.DictReader(f):
        shape = tuple(int(row[k]) for k in ("M","K","N"))
        block = groups[shape][row["group"]]
        batch = int(row["batch"])
        assert batch not in block
        block[batch] = 1000*float(row["seconds"])/int(row["repeats"])

def write(name, columns, rows):
    with (folder/name).open("w",newline="",encoding="utf-8") as f:
        w=csv.writer(f); w.writerow(columns.split(",")); w.writerows(rows)

timings=[]; effects=[]
fig,axes=plt.subplots(1,2,figsize=(11,4.6),layout="constrained")
colors=["#48556a","#aa4d30","#28758a","#376733"]
for idx,(shape,blocks) in enumerate(groups.items()):
    v={}
    for g, times in blocks.items():
        assert set(times)==set(range(20))
        v[g]=np.array([times[i] for i in range(20)])
        l,m,h=np.percentile(v[g],[25,50,75])
        timings.append((*shape,g,l,m,h))
        if g in "ABCD":
            x=idx+("ABCD".index(g)-1.5)*0.12
            axes[0].errorbar(x,m,yerr=[[m-l],[h-m]],fmt="o",color=colors["ABCD".index(g)],
                             capsize=3,label=g if idx==0 else None)
    a,b,c,d=[v[g] for g in "ABCD"]
    quantities={"A/B":a/b,"C/D":c/d,"A/C":a/c,"B/D":b/d,
                "R":(c/d)/(a/b),"A-B_ms":a-b,"C-D_ms":c-d}
    if "C2" in v:
        quantities.update({"C2/D2":v["C2"]/v["D2"],
                           "dual_vs_single_fusion":(v["C2"]/v["D2"])/(c/d)})
    samples=np.random.default_rng(323).integers(0,20,(10000,20))
    for name,value in quantities.items():
        lo,hi=np.percentile(np.median(value[samples],axis=1),[2.5,97.5])
        med=np.median(value)
        effects.append((*shape,name,med,lo,hi))
        if name=="R":
            axes[1].errorbar(idx,med,yerr=[[med-lo],[hi-med]],fmt="o",capsize=4,color="#294664")
            axes[1].annotate(f"{med:.2f}",(idx,hi),xytext=(0,6),textcoords="offset points",ha="center")
labels=["×".join(map(str,s)) for s in groups]
for ax in axes:
    ax.set_xticks(range(len(labels)),labels,rotation=16,ha="right")
    ax.set_xlabel("M × K × N"); ax.grid(axis="y",alpha=.22)
axes[0].set_yscale("log"); axes[0].set_ylabel("Whole layer time (ms, log scale)")
axes[0].set_title("Median and interquartile range"); axes[0].legend(ncol=4,fontsize=8)
axes[1].set_ylabel("Interaction ratio  (C/D) / (A/B)")
axes[1].set_title("Paired median and 95% bootstrap interval")
axes[1].axhline(1,color="#777777",ls="--"); axes[1].margins(y=.22,x=.15)
fig.savefig(folder/"paired-results.png",dpi=175)
write("latency.csv","M,K,N,group,q25_ms,median_ms,q75_ms",timings)
write("effects.csv","M,K,N,contrast,median,ci025,ci975",effects)
