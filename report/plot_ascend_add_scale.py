"""Plot the two independent 910B3 Add tile-sweep comparisons."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

report = Path(__file__).resolve().parent
with (report.parent / "analysis/models/ascend/tile-sweep/summary.csv").open() as stream:
    rows = sorted(csv.DictReader(stream), key=lambda r: int(r["tiles"]))
tiles = [int(row["tiles"]) for row in rows]
plt.rcParams.update({"font.family": "Noto Sans CJK JP", "font.size": 10,
                     "axes.spines.top": False, "axes.spines.right": False})
fig, ax = plt.subplots(figsize=(7.1, 2.5))
for field, label, color, marker in [
    ("paired_B_over_C", "固定逐块屏障，串行 / 预取", "#365d97", "o"),
    ("paired_full_over_queue", "固定预取，全屏障 / 仅队列", "#217d6d", "s"),
]:
    values = [float(row[field]) for row in rows]
    ax.plot(tiles, values, marker=marker, color=color, lw=1.5, ms=5, label=label)
    for x, y in zip(tiles, values):
        ax.annotate(f"{y:.3f}", (x,y), xytext=(0,6), textcoords="offset points",
                    ha="center", fontsize=9, color=color)
ax.axhline(1, ls="--", lw=.9, color="#666666")
ax.set_xscale("log", base=2)
ax.set_xticks(tiles, labels=[str(x) for x in tiles])
ax.set_xlim(26,310)
ax.set_ylim(.91,1.72)
ax.set_yticks([1,1.2,1.4,1.6])
ax.set_xlabel("每任务块数")
ax.set_ylabel("配对耗时比")
ax.grid(axis="y", color="#dddddd", lw=.5)
ax.legend(loc="lower center", bbox_to_anchor=(.5,1.0), ncol=2, frameon=False)
fig.tight_layout()
fig.savefig(report / "figures/ascend-add-scale.pdf", bbox_inches="tight", pad_inches=.05)
