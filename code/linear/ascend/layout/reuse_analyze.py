"""Check the queued reuse experiment and compare whole-workload paired wall times."""
import csv
import json
import math
import sys
from pathlib import Path
from statistics import median

folder=Path(sys.argv[1])
event=json.loads((folder/"queue.jsonl").read_text().splitlines()[-1])
assert event["event"]=="completed" and event["returncode"]==0
sizes={16:(1,128,256),512:(1,32,64,96,112,128,160,256)}
seeds=(801,802,803)
values={}
for seed in seeds:
    checks=(folder/f"check-{seed}.txt").read_text().splitlines()
    assert [line for line in checks if line.startswith("PASS,")]==[
        f"PASS,{k},{p},33554432" for k in sizes for p in "ABC"]
    with (folder/f"timing-{seed}.csv").open() as f:
        for row in csv.DictReader(f):
            key=(seed,int(row["k"]),int(row["reuse"]),int(row["round"]),row["variant"])
            assert key not in values and int(row["seed"])==seed
            wall=float(row["wall_us"])
            assert wall>0 and math.isfinite(wall)
            assert 0<float(row["device_us"])<float("inf")
            values[key]=wall
assert len(values)==2475
with (folder/"summary.csv").open("w",newline="") as f:
    w=csv.writer(f)
    w.writerow(["run","k","reuse","A_us","B_us","C_us","paired_A_minus_B_us","paired_A_minus_C_us","B_wins","C_wins"])
    for run in (*seeds,"all"):
        for k,counts in sizes.items():
            for count in counts:
                a,b,c=([values[s,k,count,i,p] for s in seeds if run in (s,"all")
                        for i in range(25)] for p in "ABC")
                ab=[x-y for x,y in zip(a,b)]
                ac=[x-y for x,y in zip(a,c)]
                w.writerow([run,k,count,*[round(median(v),3) for v in (a,b,c,ab,ac)],
                            sum(x>0 for x in ab),sum(x>0 for x in ac)])
