"""Factorial latency contrasts from process medians, in microseconds."""
import csv
import sys
import random
from collections import defaultdict
from pathlib import Path
from statistics import mean, median

folder = Path(sys.argv[1])
records = []
for path in sorted(folder.glob("timing-*.csv")):
    batches = defaultdict(dict)
    with path.open(encoding="utf-8-sig") as stream:
        for row in csv.DictReader(stream):
            seed = int(row["seed"])
            assert path.stem == f"timing-{seed}" and int(row["repeats"]) == 64
            batch = batches[int(row["k"]), row["variant"]]
            index = int(row["round"])
            assert index not in batch and float(row["us"]) > 0
            batch[index] = float(row["us"])
    assert len(batches) == 16 and all(set(b) == set(range(25)) for b in batches.values())
    for k in [16, 512]:
        latency = {name: median(batch.values()) for (size,name),batch in batches.items() if size == k}
        for output in ["single", "dual"]:
            base = latency[output+"_fused"]
            empty = latency[output+"_empty"]
            reload = latency["reload"]
            both = latency["reload_empty"]
            split = latency[output+"_split"]
            launch = ((empty-base) + (both-reload))/2
            memory = ((reload-base) + (both-empty))/2
            records.append(dict(seed=seed, k=k, output=output, fused=base, empty=empty,
                                reload=reload, both=both, split=split, total=split-base,
                                launch=launch, memory=memory, residual=split-both,
                                interaction=(both-reload)-(empty-base)))

assert records
fields = list(records[0])
with (folder/"effects.csv").open("w", newline="") as stream:
    writer = csv.DictWriter(stream, fields)
    writer.writeheader()
    writer.writerows(records)
    for k in [16,512]:
        for output in ["single","dual"]:
            group = [r for r in records if (r["k"], r["output"]) == (k,output)]
            summary = {f: round(mean(r[f] for r in group),4) for f in fields[3:]}
            writer.writerow(dict(seed="mean", k=k, output=output, **summary))

# Resample whole processes to keep the randomized conditions paired.
rng = random.Random(323)
with (folder/"intervals.csv").open("w", newline="") as stream:
    writer = csv.writer(stream)
    writer.writerow(["k","output","effect","estimate_us","bootstrap_low_us","bootstrap_high_us"])
    for k in [16,512]:
        for output in ["single","dual"]:
            group = [r for r in records if (r["k"],r["output"]) == (k,output)]
            draws = [rng.choices(group,k=len(group)) for _ in range(10000)]
            for effect in ["total","launch","memory","residual"]:
                samples = sorted(sum(r[effect] for r in draw)/len(draw) for draw in draws)
                writer.writerow([k,output,effect,round(mean(r[effect] for r in group),3),
                                 round(samples[249],3),round(samples[9749],3)])
