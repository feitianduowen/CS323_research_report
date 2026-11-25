"""Validate and summarize paired ND/NZ timings downloaded from the layout job."""
import csv
import hashlib
import json
import math
import sys
from pathlib import Path
from statistics import median

folder = Path(sys.argv[1])
source = Path(__file__).resolve().parent
files = {"cube.asc": source.parent / "cube.asc", "bench.cpp": source / "bench.cpp",
         "job.sh": source / "job.sh"}
for line in (folder / "sources.sha256").read_text().splitlines():
    digest, name = line.split()
    assert hashlib.sha256(files.pop(name).read_bytes()).hexdigest() == digest, name
assert not files
events = [json.loads(line) for line in (folder/"queue.jsonl").read_text().splitlines()
          if line.startswith("{")]
assert events[-1]["event"] == "completed" and events[-1]["returncode"] == 0
with next(folder.glob("op_summary_*.csv")).open() as f:
    trace = list(csv.DictReader(f))
assert [r["Op Name"] for r in trace] == ["product_nd", "product_nz"] * 2
assert all(r["Task Type"] == "MIX_AIC" for r in trace)
values = {}
seeds = (701,702,703)
for s in seeds:
    assert [line for line in (folder/f"check-{s}.txt").read_text().splitlines()
            if line.startswith("PASS,")] == [
        f"PASS,{k},{p},131072" for k in (16,512) for p in ("ND","NZ")]
    with (folder/f"timing-{s}.csv").open() as f:
        for row in csv.DictReader(f):
            key = s, int(row["k"]), int(row["round"]), row["layout"]
            assert int(row["seed"]) == s and key not in values
            values[key] = float(row["us"])
            assert math.isfinite(values[key]) and values[key] > 0
assert len(values) == 450
with (folder/"summary.csv").open("w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["process","k","pairs","nd_us","nz_us","paired_nd_over_nz",
                     "paired_saved_us","host_pack_us","nz_faster_pairs","break_even_uses"])
    for group in (*seeds,"all"):
        for k in (16,512):
            keys = [(s,k,r) for s in seeds if group in (s,"all") for r in range(25)]
            nd,nz,pack = ([values[key+(p,)] for key in keys] for p in ("ND","NZ","host_pack"))
            savings = [a-b for a,b in zip(nd,nz)]
            saved = median(savings)
            consistent = all(median([v for key,v in zip(keys,savings) if key[0]==s])>0
                             for s in {key[0] for key in keys})
            writer.writerow([group,k,len(keys),round(median(nd),5),round(median(nz),5),
                             round(median(a/b for a,b in zip(nd,nz)),5),round(saved,5),
                             round(median(pack),5),sum(v>0 for v in savings),
                             math.ceil(median(pack)/saved) if consistent else ""])
