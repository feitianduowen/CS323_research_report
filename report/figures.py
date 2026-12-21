"""Rebuild the report's vector figures from timings and control estimates."""
import csv
from pathlib import Path
from statistics import median

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.patches import Rectangle
from matplotlib.colors import TwoSlopeNorm, LinearSegmentedColormap
import numpy as np

HERE = Path(__file__).resolve().parent
DATA = HERE.parent / "analysis"
OUT = HERE / "figures"
OUT.mkdir(exist_ok=True)
for path in [Path("/mnt/c/Windows/Fonts/simhei.ttf"), Path("C:/Windows/Fonts/simhei.ttf")]:
    if path.is_file():
        font_manager.fontManager.addfont(str(path))
fontnames = {font.name for font in font_manager.fontManager.ttflist}
preferred = ["SimHei","Noto Sans CJK SC","Noto Sans CJK JP","Microsoft YaHei"]
chinese_font = next((font for font in preferred if font in fontnames), None)
if not chinese_font:
    raise RuntimeError("Install Noto Sans CJK before rebuilding the figures")
plt.rcParams.update({"font.family":"sans-serif","font.sans-serif":[chinese_font,"DejaVu Sans"],
                     "pdf.fonttype":42,"font.size":9,"axes.spines.top":False,
                     "axes.spines.right":False,"axes.unicode_minus":False})
devices = ["RTX 5060 Ti", "H200", "910B3"]
folders = ["cuda", "firmus-h200", "ascend"]
colors = ["#365d97", "#217d6d", "#ac572a"]
markers = ["o","s","^"]

def read_pairs(root, glob, selector, baseline, variant):
    samples = []
    for path in sorted(root.glob(glob)):
        with path.open(encoding="utf-8-sig", newline="") as f:
            batches = {}
            for row in csv.DictReader(f):
                if selector(row):
                    batches.setdefault(int(row["round"]), {})[row["variant"]] = float(row["us"])
        assert set(batches)==set(range(25))
        samples.append([v[baseline]/v[variant] for v in batches.values()])
    assert len(samples)==3
    return samples

def model_pairs(folder, op, shape, a, b):
    return read_pairs(DATA/"models"/folder,"timings-*.csv",
                      lambda row: row["op"]==op and int(row["shape"])==shape,a,b)

def finish(fig, name):
    fig.savefig(OUT/(name+".pdf"),bbox_inches="tight",pad_inches=0.06)
    plt.close(fig)

fig, axes = plt.subplots(1,3,figsize=(7.3,2.65),sharey=True,layout="constrained")
for ax,folder,label,color in zip(axes,folders,devices,colors):
    sizes = (1, 2, 32, 64, 128, 256)
    for j, t in enumerate(sizes, 1):
        source = Path(folder) if t < 32 else Path(folder) / "tile-sweep"
        runs = model_pairs(source, "add", t, "B", "C")
        ax.boxplot(np.ravel(runs),positions=[j],widths=.52,whis=(10,90),showfliers=False,
                   patch_artist=True,boxprops=dict(facecolor=color,alpha=.25),
                   medianprops=dict(color="black"),manage_ticks=False)
        ax.scatter([j-.16,j,j+.16],[median(r) for r in runs],color=color,s=8,zorder=3)
    ax.axhline(1,ls="--",lw=.9,color="#58646a")
    ax.set_xticks(range(1,7),list(map(str,sizes)),fontsize=8)
    ax.set_xlim(.45,6.55)
    ax.set_ylim(.79,1.41)
    ax.set_title(label); ax.set_xlabel("每任务 tile 数")
axes[0].set_ylabel("双缓冲串行耗时 / 预取耗时")
finish(fig,"add")

fig, ax=plt.subplots(figsize=(6.8,2.45),layout="constrained")
for d,(folder,label,color,marker) in enumerate(zip(folders,devices,colors,markers)):
    for i,n in enumerate([127,128,255,256]):
        runs=model_pairs(folder,"softmax",n,"generic","dispatch")
        x=i+(d-1)*.20
        vals=[median(r) for r in runs]
        ax.vlines(x,min(vals),max(vals),color=color,lw=1.3)
        ax.scatter(x,median(np.ravel(runs)),s=30,c=color,marker=marker,label=label if i==0 else None)
ax.axhline(1,ls="--",color="#657278",lw=.9); ax.set_xticks(range(4),["127","128","255","256"])
ax.set_ylabel("通用耗时 / 分派耗时"); ax.set_xlabel("逻辑行宽（物理步长均为 256）")
ax.legend(loc="lower left",ncol=3,fontsize=8,frameon=False,bbox_to_anchor=(0,1.0))
finish(fig,"softmax")

matrix=[]
for folder in ["cuda","firmus-h200","ascend","ascend/cube"]:
    cell=[]
    for k,output in [(16,"single"),(16,"dual"),(512,"single"),(512,"dual")]:
        runs=read_pairs(DATA/"linear"/folder,"timing-*.csv",lambda r:int(r["k"])==k,
                        output+"_split",output+"_fused")
        cell.append(median(np.ravel(runs)))
    matrix.append(cell)
fig,ax=plt.subplots(figsize=(6.8,2.35),layout="constrained")
cmap=LinearSegmentedColormap.from_list("speed",["#e8a782","#f6f5f1","#79baad"])
norm=TwoSlopeNorm(vmin=.84,vcenter=1,vmax=1.7)
ax.set_xlim(-.5,3.5); ax.set_ylim(3.5,-.5)
for r in range(4):
    for c in range(4):
        ax.add_patch(Rectangle((c-.5,r-.5),1,1,facecolor=cmap(norm(matrix[r][c])),
                               edgecolor="white",linewidth=1))
        ax.text(c,r,f"{matrix[r][c]:.3f}×",ha="center",va="center",color="#172935")
ax.set_xticks(range(4),["16 · Y","16 · T, Y","512 · Y","512 · T, Y"])
ax.set_xlabel("归约长度 K · 返回值"); ax.set_yticks(range(4),["RTX 5060 Ti","H200","910B3 Vector","910B3 Cube + Vector"])
ax.tick_params(length=0); [sp.set_visible(False) for sp in ax.spines.values()]
finish(fig,"fusion")

with (DATA / "linear/cuda/controls/intervals.csv").open(encoding="utf-8-sig") as f:
    intervals = {(int(r["k"]), r["output"], r["effect"]): r for r in csv.DictReader(f)}
fig, axes = plt.subplots(2, 2, figsize=(7.0, 3.7), sharex=True, layout="constrained")
effect_names = ["总差值", "空启动", "强制读写", "剩余差额"]
for ax, (k, output) in zip(axes.flat, [(16,"single"),(16,"dual"),(512,"single"),(512,"dual")]):
    for y, effect in enumerate(["total","launch","memory","residual"]):
        r = intervals[k, output, effect]
        point, lo, hi = [float(r[key]) for key in ("estimate_us", "bootstrap_low_us", "bootstrap_high_us")]
        ax.errorbar(point, y, xerr=[[point-lo], [hi-point]], fmt="o", capsize=3,
                    ms=4, lw=1.3, color=["#304f73","#217d6d","#ac572a","#675d80"][y])
    ax.axvline(0, lw=.8, color="#657278", ls="--")
    ax.set_yticks(range(4), effect_names)
    ax.set_ylim(3.55,-.55)
    ax.set_xticks([-2,0,2,4,6])
    ax.set_xlim(-2.2,7.25)
    ax.set_title(f"K = {k}  ·  " + ("Y" if output == "single" else "T, Y"), fontsize=10)
for ax in axes[-1]:
    ax.set_xlabel("延迟差（μs）")
finish(fig, "effects")
