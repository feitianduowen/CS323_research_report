"""Graph latency in microseconds, colored relative to ND within each contract."""
import csv
from pathlib import Path
from statistics import median

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap, Normalize
from matplotlib.patches import Rectangle
import numpy as np

report = Path(__file__).resolve().parent
data = report.parent / "analysis"
conditions = [(size, ret) for size in (16, 512, 8192) for ret in (0, 1)]
plt.rcParams.update({"font.family": "Noto Sans CJK JP", "font.size": 9})
cmap = LinearSegmentedColormap.from_list(
    "cost", [(0, "#84cbb7"), (1/6, "#f4f4ee"), (0.5, "#f4cc9b"), (1, "#c47853")])
# Color anchors are at 0.7x, 1x, 2x and 6x latency.
anchors = np.log([0.7, 1, 2, 6])
fig, axes = plt.subplots(1, 2, figsize=(7.15, 2.8), sharey=True, layout="constrained")
for ax, device, folder in zip(axes, ("H200", "910B3"), (
        data / "models/firmus-h200/layout-graph", data / "linear/ascend/layout/followup/results")):
    batches = {}
    for seed in (901, 902, 903):
        with (folder / f"timing-{seed}.csv").open() as stream:
            for r in csv.DictReader(stream):
                if r["test"] == "graph":
                    key = (int(r["size"]), int(r["contract_or_r"]), r["path"], seed, int(r["round"]))
                    assert int(r["seed"]) == seed and key not in batches
                    batches[key] = float(r["device_us"])
    values = np.array([[median(batches[k, ret, path, seed, rd]
                               for seed in (901, 902, 903) for rd in range(25))
                        for path in "ABC"] for k, ret in conditions])
    ratios = values / values[:, :1]
    pixels = np.interp(np.log(ratios), anchors, [0, 1/6, .5, 1])
    ax.set_xlim(-.5, 2.5)
    ax.set_ylim(5.5, -.5)
    for i, row in enumerate(values):
        for j, us in enumerate(row):
            ax.add_patch(Rectangle((j-.5, i-.5), 1, 1, color=cmap(pixels[i,j]), linewidth=0))
            ax.text(j, i, f"{us:.2f}", ha="center", va="center", fontsize=9)
    ax.set_title(device)
    ax.set_xticks(range(3), ["A 全程 ND", "B 转为 NZ", "C 直接写 NZ"], fontsize=8)
    ax.set_yticks(range(6), ["矩阵乘 K=16", "    + 返回 ND", "矩阵乘 K=512",
                             "    + 返回 ND", "窄列带读取", "    + 返回 ND"])
    for y in (1.5, 3.5):
        ax.axhline(y, color="white", lw=2)
    ax.tick_params(length=0)
    for spine in ax.spines.values():
        spine.set_visible(False)
bar = fig.colorbar(matplotlib.cm.ScalarMappable(norm=Normalize(0,1), cmap=cmap),
                   ax=axes, shrink=.88, pad=.025)
bar.set_ticks([0, 1/6, .5, 1], labels=["0.7×", "1×", "2×", "6×"])
bar.set_label("相对 A 的耗时")
fig.savefig(report / "figures/layout-contracts.pdf", bbox_inches="tight", pad_inches=.04)
