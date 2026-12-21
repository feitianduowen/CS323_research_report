"""Check completeness, then summarize per-process and pooled paired measurements."""
import csv
from math import isfinite
from pathlib import Path
from statistics import median
import sys

folder = Path(sys.argv[1])
values = {}
seeds = (323, 324, 325)
lengths = (16,64,256,512,1024,2048,4096) if sys.argv[2:] == ["k-sweep"] else (16,512)
for seed in seeds:
    checks = (folder/f"checks-{seed}.txt").read_text().splitlines()
    expected = [f"PASS,{k},{v},{out},131072" for k in lengths
                for v in ("single_split","single_fused","dual_split","dual_fused")
                for out in (("Y","T") if v.startswith("dual") else ("Y",))]
    assert [line for line in checks if line.startswith("PASS,")] == expected
    with (folder/f"timing-{seed}.csv").open() as f:
        rows = list(csv.DictReader(f))
    assert len(rows) == len(lengths) * 25 * 4
    for row in rows:
        k = int(row["k"])
        key = seed,k,int(row["round"]),row["variant"]
        assert key not in values and int(row["seed"]) == seed
        assert int(row["repeats"]) == (32 if k==16 else 4)
        values[key] = float(row["us"])
        assert isfinite(values[key]) and values[key] > 0
with (folder/"summary.csv").open("w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["run","k","outputs","batches","split_us","fused_us","paired_speedup"])
    for run in (*seeds, "all"):
        for k in lengths:
            for outputs in ("single","dual"):
                pairs = [(values[s,k,r,outputs+"_split"],values[s,k,r,outputs+"_fused"])
                         for s in seeds if run in (s,"all") for r in range(25)]
                split,fused = zip(*pairs)
                writer.writerow([run,k,outputs,len(pairs),round(median(split),3),
                                 round(median(fused),3),round(median(a/b for a,b in pairs),3)])
