"""Summarize randomized paired batches in the supplied results directory."""
import csv
from pathlib import Path
from statistics import median
import sys

folder = Path(sys.argv[1])
values = {}
for path in sorted(folder.glob("timing-*.csv")):
    with path.open() as f:
        for row in csv.DictReader(f):
            key = int(row["seed"]), int(row["k"]), int(row["round"]), row["variant"]
            assert key not in values and int(row["repeats"]) == 64
            values[key] = float(row["us"])
seeds = sorted({key[0] for key in values})
assert seeds
with (folder / "summary.csv").open("w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["run", "k", "outputs", "batches", "split_us", "fused_us", "paired_speedup"])
    for run in [*seeds, "all"]:
        for k in sorted({key[1] for key in values}):
            for outputs in ["single", "dual"]:
                pairs = [(values[s,k,r,outputs+"_split"], values[s,k,r,outputs+"_fused"])
                         for s in seeds if run in (s, "all") for r in range(25)]
                split, fused = zip(*pairs)
                writer.writerow([run,k,outputs,len(pairs),round(median(split),3),
                                 round(median(fused),3),round(median(a/b for a,b in pairs),3)])
