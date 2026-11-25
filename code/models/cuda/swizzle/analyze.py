"""Validate the matched measurements; summarize and plot H200 swizzle effects."""
import argparse
import csv
from collections import defaultdict
from pathlib import Path
from statistics import median

CASES = [("rowcopy", 1), ("transpose", 1), ("rowcopy", 15),
         ("transpose", 15), ("gemm", 16), ("gemm", 512)]
SEEDS = [701, 702, 703]

def read(path):
    with path.open(encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))

def summarize(folder):
    batches = defaultdict(dict)
    for seed in SEEDS:
        checked = read(folder / f"checks-{seed}.csv")
        assert len(checked) == 12
        assert {(r["case"], int(r["size"]), int(r["swizzle"])) for r in checked} == {
            (case, size, mode) for case, size in CASES for mode in [0, 1]}
        for r in checked:
            words = 256*512 if r["case"] == "gemm" else 512*16*8*8*4
            assert r["status"] == "pass" and int(r["checked_words"]) == words
        measured = read(folder / f"timing-{seed}.csv")
        assert len(measured) == 300
        for row in measured:
            key = (row["case"], int(row["size"]), seed, int(row["round"]))
            mode, value = int(row["swizzle"]), float(row["us"])
            assert mode not in batches[key] and value > 0
            batches[key][mode] = value
    summary = []
    all_ratios = []
    for op, size in CASES:
        groups = [[batches[op, size, seed, i] for i in range(25)] for seed in SEEDS]
        pairs = [pair for group in groups for pair in group]
        ratios = [[p[0]/p[1] for p in group] for group in groups]
        all_ratios.append(ratios)
        flat = [x for r in ratios for x in r]
        summary.append([op, size, len(pairs), median(p[0] for p in pairs),
                        median(p[1] for p in pairs), median(flat), *map(median, ratios)])
    with (folder / "summary.csv").open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["case","size","pairs","off_us","on_us","paired_off_over_on",
                         "seed701_ratio","seed702_ratio","seed703_ratio"])
        for row in summary:
            writer.writerow([*row[:3], *(round(x, 6) for x in row[3:])])
    return all_ratios

def plot(folder, groups):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    from matplotlib.lines import Line2D
    fig, ax = plt.subplots(figsize=(7.8, 3.65), layout="constrained")
    labels = ["Row copy, 1 pass", "Transpose, 1 pass", "Row copy, 15 passes",
              "Transpose, 15 passes", "GEMM, K=16", "GEMM, K=512"]
    for y, runs in enumerate(groups):
        flat = [v for run in runs for v in run]
        ax.text(1.01, y, f"{median(flat):.3f}×", transform=ax.get_yaxis_transform(),
                va="center", fontsize=8.5, color="#192e3f")
        ax.boxplot(flat, positions=[y], vert=False, widths=.43, whis=(10,90),
                   showfliers=False, manage_ticks=False, patch_artist=True,
                   boxprops={"facecolor":"#dbe6ec","edgecolor":"#375369"},
                   medianprops={"color":"#192e3f","linewidth":1.6})
        for i, run in enumerate(runs):
            ax.plot(median(run), y+(i-1)*.13, "o", color="#007769", ms=3.6)
    ax.axvline(1, color="#865b36", linestyle="--", linewidth=1)
    ax.set_yticks(range(len(labels)),labels)
    ax.invert_yaxis()
    ax.set_xlabel("Paired time ratio (TMA without swizzle / TMA with swizzle)")
    ax.legend(handles=[Line2D([],[],marker="o",color="#007769",ls="",label="Process median")],
              loc="lower right",fontsize=8,frameon=False)
    for side in ["top","right"]: ax.spines[side].set_visible(False)
    fig.savefig(folder/"paired-speedup.png",dpi=180)
    plt.close(fig)

def summarize_counters(folder):
    # NCU prints status messages before its CSV header and one units row.
    with (folder / "counters.csv").open(encoding="utf-8-sig") as f:
        rows = [r for r in csv.DictReader(line for line in f if line.startswith('"'))
                if r["ID"].isdigit()]
    captures = [("rowcopy", 1), ("transpose", 1), ("gemm", 16), ("gemm", 512)]
    assert len(rows) == 2 * len(captures)
    ld = "l1tex__data_bank_conflicts_pipe_lsu_mem_shared_op_ld.sum"
    st = "l1tex__data_bank_conflicts_pipe_lsu_mem_shared_op_st.sum"
    waves = "l1tex__data_pipe_lsu_wavefronts_mem_shared_op_st.sum"
    with (folder / "counter-summary.csv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["case", "size", "swizzle", "ld_bank_conflicts",
                         "st_bank_conflicts", "st_wavefronts"])
        for i, row in enumerate(rows):
            op, size = captures[i // 2]
            mode = i % 2
            kernel = (f"gemm<{mode}>" if op == "gemm" else
                      f"tile_move<{mode}, {int(op == 'transpose')}>")
            assert int(row["ID"]) == i and kernel in row["Kernel Name"]
            writer.writerow([op, size, mode, *(int(row[k].replace(",", "")) for k in (ld,st,waves))])

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("folder",type=Path)
    p.add_argument("--plot",action="store_true")
    args = p.parse_args()
    groups = summarize(args.folder)
    summarize_counters(args.folder)
    if args.plot: plot(args.folder,groups)
