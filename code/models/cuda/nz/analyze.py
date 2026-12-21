"""Recompute paired GPU layout comparisons from Firmus raw files."""
import argparse
import csv
from collections import defaultdict
from pathlib import Path
from statistics import median

SEEDS = [801, 802, 803]
GROUPS = [("col", 8192), ("row", 8192), ("gemm", 16), ("gemm", 512)]
REUSE = [1, 4, 16, 64]

def reuse_counts(op, pilot=False, extended=False):
    if op == "col" and not pilot:
        return REUSE + [128, 160, 192, 256, 512]
    return REUSE + ([256, 512] if extended else [])

def read(file):
    with file.open(encoding="utf-8-sig",newline="") as f:
        return list(csv.DictReader(f))

def write(file, columns, rows):
    with file.open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f)
        w.writerow(columns)
        w.writerows(rows)

def summarize(folder, pilot):
    output=[]
    seeds=[]
    pairs=defaultdict(dict)
    extra = folder / "long-reuse"
    extended = not pilot and extra.is_dir()
    for seed in SEEDS:
        checks=read(folder/f"checks-{seed}.csv")
        want={(name,p,1048576) for name in ["col_nd","col_nz","row_nd","row_nz"] for p in range(32)}
        want.update(("packed_weights",k,k*n) for k,n in [(16,512),(512,512),(8192,4096)])
        want.update((name,k,131072) for name in ["mm_nd","mm_nz"] for k in (16,512))
        assert len(checks)==len(want) and all(c["status"]=="pass" for c in checks)
        assert {(c["case"],int(c["phase_or_k"]),int(c["words"])) for c in checks}==want
        rows=read(folder/f"timing-{seed}.csv")
        assert len(rows)==25*sum(3*len(reuse_counts(op,pilot))+1 for op,_ in GROUPS)
        if extended:
            assert read(extra/f"checks-{seed}.csv") == checks
            more = read(extra/f"timing-{seed}.csv")
            assert len(more) == 3 * 2 * 25 * 3
            assert all(r["case"] != "col" and int(r["reuse"]) in (256,512) for r in more)
            rows.extend(more)
        for row in rows:
            op=row["case"]; size=int(row["size"]); r=int(row["reuse"]); phase=int(row["phase"])
            batches=int(row["batches"]); rd=int(row["round"]); mode=row["variant"]
            key=(op,size,r,seed,rd)
            assert (op,size) in GROUPS and r in reuse_counts(op,pilot,extended) and 0<=rd<25 and 0<=phase<32
            assert batches==(2 if r>1 else 32 if op=="gemm" else 8)
            assert mode not in pairs[key] and float(row["sequence_us"])>0
            pairs[key][mode]=float(row["sequence_us"])
            assert pairs[key].setdefault("phase",phase)==phase
    for op,size in GROUPS:
        for r in reuse_counts(op,pilot,extended):
            pooled=[]
            for seed in SEEDS:
                run=[pairs[op,size,r,seed,i] for i in range(25)]
                modes={"phase","nd","nz","pack_use"} | ({"pack"} if r==1 else set())
                assert all(set(v)==modes for v in run)
                pooled+=run
                seeds.append([op,size,r,seed,median(v["nd"]/v["nz"] for v in run),
                              median(v["nd"]/v["pack_use"] for v in run)])
            row=[op,size,r,len(pooled)]
            row += [median(v[m] for v in pooled) for m in ["nd","nz","pack_use"]]
            row += [median(v["pack"] for v in pooled) if r==1 else "",
                    median(v["nd"]/v["nz"] for v in pooled),
                    median(v["nd"]/v["pack_use"] for v in pooled),
                    sum(v["nd"]>v["pack_use"] for v in pooled)]
            output.append(row)
    write(folder/"summary.csv",["case","size","reuse","pairs","nd_us","nz_us","pack_use_us",
          "pack_us","packed_speedup","including_pack_speedup","including_pack_wins"],output)
    write(folder/"by-process.csv",["case","size","reuse","seed","packed_speedup","including_pack_speedup"],seeds)

def counters(folder):
    with (folder/"counters.csv").open(encoding="utf-8-sig") as f:
        rows=[r for r in csv.DictReader(l for l in f if l.startswith('"')) if r["ID"].isdigit()]
    assert len(rows)==8
    metrics=["l1tex__t_sectors_pipe_lsu_mem_global_op_ld.sum","l1tex__t_requests_pipe_lsu_mem_global_op_ld.sum",
             "lts__t_sectors_srcunit_tex_op_read.sum","dram__bytes_read.sum"]
    out=[]
    for i,r in enumerate(rows):
        op,size=GROUPS[i//2]
        mode=i%2
        kernel=f"mm<{mode}>" if op=="gemm" else f"gather<{mode}, {int(op=='col')}>"
        assert int(r["ID"])==i and kernel in r["Kernel Name"]
        values=[int(r[m].replace(",","")) for m in metrics]
        out.append([op,size,"nz" if mode else "nd",*values])
    write(folder/"counter-summary.csv",["case","size","layout","lsu_load_sectors","lsu_load_requests",
          "l2_tex_read_sectors","dram_read_bytes"],out)

def plot(folder):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    fig,axes=plt.subplots(1,2,figsize=(8.6,3.5),layout="constrained")
    data=read(folder/"summary.csv")
    for (op,k),label,marker,style in zip(GROUPS,["Column panels","Row bands","GEMM K=16","GEMM K=512"],["o","s","^","D"],["-","--","-.",":"]):
        rows=[r for r in data if r["case"]==op and int(r["size"])==k]
        for ax,field in zip(axes,["packed_speedup","including_pack_speedup"]):
            ax.plot([int(r["reuse"]) for r in rows],[float(r[field]) for r in rows],
                    marker=marker,label=label,lw=1.4,ms=5,linestyle=style,markerfacecolor="none",clip_on=False)
    for ax,title in zip(axes,["NZ already packed","One pack included"]):
        ticks=[1,4,16,64,256,512]
        ax.set_xscale("log",base=4);ax.set_xticks(ticks,[str(r) for r in ticks])
        ax.set_title(title);ax.set_xlabel("Uses of the same matrix");ax.axhline(1,ls="--",lw=1,color="0.5")
        ax.spines[["right","top"]].set_visible(False)
    axes[1].set_yscale("log",base=2)
    from matplotlib.ticker import FuncFormatter
    axes[1].yaxis.set_major_formatter(FuncFormatter(lambda v,pos:f"{v:g}"))
    axes[0].set_ylabel("Paired speedup over ND");axes[1].legend(fontsize=8,frameon=False)
    fig.savefig(folder/"reuse.png",dpi=180)
    fig.savefig(folder/"reuse.pdf")
    plt.close(fig)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("folder",type=Path);p.add_argument("--plot",action="store_true")
    p.add_argument("--pilot",action="store_true",help="validate the initial 1/4/16/64-use campaign")
    a=p.parse_args()
    summarize(a.folder,a.pilot);counters(a.folder)
    if a.plot: plot(a.folder)
