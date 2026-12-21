"""Validate and summarize the Add tile-sweep output in the supplied directory."""
import csv
import sys
from pathlib import Path
from statistics import median

folder = Path(sys.argv[1])
sizes = (32, 64, 128, 256)
variants = ("direct", "A", "B", "C")
seeds = (601, 602, 603)
samples = {}
for seed in seeds:
    with (folder / f"checks-{seed}.csv").open() as stream:
        checks = list(csv.DictReader(stream))
    assert len(checks) == len(sizes) * len(variants)
    assert {(int(r["shape"]), r["variant"]) for r in checks} == {(q,v) for q in sizes for v in variants}
    for row in checks:
        assert int(row["valid_elements"]) == 256 * 512 * int(row["shape"]) + 509
        assert float(row["max_abs_error"]) == 0
    with (folder / f"timings-{seed}.csv").open() as stream:
        for row in csv.DictReader(stream):
            key = int(row["shape"]), seed, int(row["round"]), row["variant"]
            assert row["op"] == "add" and int(row["seed"]) == seed and key not in samples
            samples[key] = float(row["us"])
            assert samples[key] > 0
assert len(samples) == len(sizes) * len(seeds) * 25 * len(variants)
with (folder / "summary.csv").open("w", newline="") as stream:
    out = csv.writer(stream)
    out.writerow(["tiles","direct_us","A_us","B_us","C_us","C_ns_per_output","paired_B_over_C","wins","ratio_601","ratio_602","ratio_603"])
    for q in sizes:
        times = [median(samples[q,s,r,v] for s in seeds for r in range(25)) for v in variants]
        ratios = [samples[q,s,r,"B"]/samples[q,s,r,"C"] for s in seeds for r in range(25)]
        values = [*times,times[-1]*1000/(256*512*q),median(ratios)]
        out.writerow([q,*[round(v,7) for v in values],sum(v>1 for v in ratios),
                      *[round(median(ratios[i:i+25]),7) for i in (0,25,50)]])
