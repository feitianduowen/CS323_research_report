"""Verify all tile-sweep checks and paired batches before reporting medians."""
import csv
from math import isfinite
from pathlib import Path
from statistics import median
import sys

folder = Path(sys.argv[1])
tiles = (32, 64, 128, 256)
seeds = (601, 602, 603)
samples = {}
for seed in seeds:
    with (folder / f"checks-{seed}.csv").open() as stream:
        checks = list(csv.DictReader(stream))
    assert len(checks) == 12
    assert {(int(r["shape"]), r["variant"]) for r in checks} == {
        (q, v) for q in tiles for v in ("A", "B", "C")}
    for row in checks:
        assert row["op"] == "add" and float(row["max_abs_error"]) == 0
        assert int(row["valid_elements"]) == 256 * 512 * int(row["shape"])
    lines = (folder / f"buffer-check-{seed}.txt").read_text().splitlines()
    assert [line for line in lines if line.startswith("PASS,")] == [
        f"PASS,{q},{p},{q*256*512}" for q in tiles for p in (0, 1)]
    for file, shape, variant, modes in [
        ("timings", "shape", "variant", ("A", "B", "C")),
        ("buffer", "tiles", "mode", ("full", "queue")),
    ]:
        with (folder / f"{file}-{seed}.csv").open() as stream:
            rows = list(csv.DictReader(stream))
        assert len(rows) == len(tiles) * 25 * len(modes)
        for row in rows:
            q, r, mode = int(row[shape]), int(row["round"]), row[variant]
            key = (seed, q, r, mode)
            assert int(row["seed"]) == seed and q in tiles and 0 <= r < 25
            assert mode in modes and key not in samples
            us = float(row["us"])
            assert isfinite(us) and us > 0
            samples[key] = us

with (folder / "summary.csv").open("w", newline="") as stream:
    writer = csv.writer(stream)
    modes = ("A", "B", "C", "full", "queue")
    writer.writerow(["tiles", *[f"{m}_us" for m in modes], "paired_B_over_C",
                     "C_wins", "paired_full_over_queue", "queue_wins"])
    for q in tiles:
        series = {m: [samples[s, q, r, m] for s in seeds for r in range(25)]
                  for m in modes}
        values = [round(median(series[m]), 6) for m in modes]
        for base, variant in [("B", "C"), ("full", "queue")]:
            ratios = [a / b for a, b in zip(series[base], series[variant])]
            values.extend([round(median(ratios), 7), sum(v > 1 for v in ratios)])
        writer.writerow([q, *values])
