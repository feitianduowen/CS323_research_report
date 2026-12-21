"""Plot the two GPU Add tile sweeps from their per-device summaries."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

report = Path(__file__).resolve().parent
data = report.parent / "analysis" / "models"
plt.rcParams.update({"font.family": "Noto Sans CJK JP", "font.size": 10,
                     "pdf.fonttype": 42, "axes.spines.top": False, "axes.spines.right": False})
fig, (speed, cost) = plt.subplots(1, 2, figsize=(7.1, 2.75))
fig.subplots_adjust(left=.09, right=.99, top=.77, bottom=.2, wspace=.28)
for folder, label, color, marker, dy in [
    ("cuda", "RTX 5060 Ti", "#365d97", "o", -12),
    ("firmus-h200", "H200", "#217d6d", "s", 6),
]:
    with (data / folder / "tile-sweep" / "summary.csv").open() as stream:
        rows = sorted(csv.DictReader(stream), key=lambda r: int(r["tiles"]))
    tiles = [int(r["tiles"]) for r in rows]
    assert tiles == [32, 64, 128, 256]
    ratios = [float(r["paired_B_over_C"]) for r in rows]
    ps = [float(r["C_us"]) * 1e6 / (256 * 512 * q) for r, q in zip(rows, tiles)]
    for ax, values in [(speed, ratios), (cost, ps)]:
        ax.plot(tiles, values, color=color, marker=marker, lw=1.5, ms=5, label=label)
    for q, ratio, value, row in zip(tiles, ratios, ps, rows):
        speed.annotate(f'{row["wins"]}/75', (q, ratio), xytext=(0, dy),
                       textcoords="offset points", ha="center", color=color, fontsize=8)
        cost.annotate(f"{value:.2f}", (q, value), xytext=(0, 6),
                      textcoords="offset points", ha="center", color=color, fontsize=8)
for ax, title in [(speed, "预取加速比（B/C）"), (cost, "预取版耗时（皮秒/元素）")]:
    ax.set_title(title, loc="left", fontsize=10)
    ax.set_xscale("log", base=2)
    ax.set_xlim(26, 310)
    ax.set_xticks(tiles, labels=[str(x) for x in tiles])
    ax.set_xlabel("每任务块数")
    ax.set_axisbelow(True)
    ax.grid(axis="y", color="#dddddd", linewidth=.5)
speed.axhline(1, ls="--", color="#505050", lw=1)
speed.set_ylim(.977, 1.044)
speed.set_yticks([.98, 1, 1.02, 1.04])
cost.set_ylim(0, 41)
fig.legend(*speed.get_legend_handles_labels(), loc="upper center", ncol=2, frameon=False)
fig.savefig(report / "figures" / "add-scale.pdf", bbox_inches="tight", pad_inches=.05)
