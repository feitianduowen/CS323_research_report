"""Render the full and long-reduction views of the GPU and Ascend fusion sweeps."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

report = Path(__file__).resolve().parent
data = report.parent / "analysis" / "linear"
plt.rcParams.update({"font.family": "Noto Sans CJK JP", "font.size": 9,
                     "axes.spines.top": False, "axes.spines.right": False})
fig, axes = plt.subplots(2, 2, figsize=(7.2, 5.1))
fig.subplots_adjust(left=.09, right=.98, bottom=.10, top=.91, wspace=.32, hspace=.68)
for row, folder, device, color in [
    (0, "cuda/k-sweep", "RTX 5060 Ti", "#325e93"),
    (0, "firmus-h200/k-sweep", "H200", "#a14b26"),
    (1, "ascend/k-sweep/vector", "Vector", "#206a53"),
    (1, "ascend/k-sweep/cube", "Cube+Vector", "#813d79"),
]:
    full, zoom = axes[row]
    with (data / folder / "summary.csv").open() as stream:
        runs = [r for r in csv.DictReader(stream) if r["run"] == "all"]
    for contract, label, style, marker in [("single", "Y", "-", "o"),
                                          ("dual", "T, Y", "--", "x")]:
        points = sorted((int(r["k"]), float(r["paired_speedup"])) for r in runs
                        if r["outputs"] == contract)
        for ax, minimum in [(full, 16), (zoom, 512)]:
            x, y = zip(*[(k, v) for k, v in points if k >= minimum])
            ax.plot(x, y, color=color, linestyle=style, marker=marker, ms=5,
                    mfc="white", lw=1.2, label=f"{device}  ({label})")
for (full, zoom), prefix in zip(axes, ["GPU", "910B3"]):
    for ax, ticks, title in [(full, [16, 64, 256, 1024, 4096], "全范围"),
                             (zoom, [512, 1024, 2048, 4096], "长归约放大")]:
        ax.axhline(1, color="#555555", lw=.8, ls=":")
        ax.set_xscale("log", base=2)
        ax.set_xticks(ticks, labels=[str(k) for k in ticks])
        ax.set_xlabel("归约长度 K")
        ax.set_title(f"{prefix} · {title}", loc="left", fontsize=9)
        ax.grid(axis="y", color="#dddddd", lw=.5)
    full.set_ylabel("分开 / 融合耗时")
    full.legend(loc="lower left", bbox_to_anchor=(0, 1.12), ncol=4, frameon=False,
                columnspacing=1.3, fontsize=8)
fig.savefig(report / "figures" / "fusion-k.pdf", bbox_inches="tight", pad_inches=.05)
