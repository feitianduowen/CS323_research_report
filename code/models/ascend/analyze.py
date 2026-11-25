"""Validate the paired design and summarize the 910B3 measurements."""
import csv
import math
import sys
from pathlib import Path
from statistics import median

folder=Path(sys.argv[1])
cases={"add":([1,2,32],["A","B","C"],"B"),
       "softmax":([127,128,255,256],["generic","dispatch"],"generic"),
       "host":([0],["generic","dispatch"],"generic")}
values={}
for seed in (601,602,603):
    expected={(op,n,p) for op,(shapes,variants,_) in cases.items() if op!="host"
              for n in shapes for p in variants}
    with (folder/f"checks-{seed}.csv").open() as f:
        for r in csv.DictReader(f):
            op,n,p=r["op"],int(r["shape"]),r["variant"]
            expected.remove((op,n,p))
            assert int(r["valid_elements"])==256*n*(512 if op=="add" else 1)
            assert 0<=float(r["max_abs_error"])<=(0 if op=="add" else 1.01e-5)
            assert 0<=float(r["max_row_sum_error"])<=1e-5
    assert not expected
    for prefix in ("timings","host"):
        with (folder/f"{prefix}-{seed}.csv").open() as f:
            for r in csv.DictReader(f):
                key=(r["op"],int(r["shape"]),seed,int(r["round"]),r["variant"])
                assert key not in values and int(r["seed"])==seed
                values[key]=float(r["us"])
                assert math.isfinite(values[key]) and values[key]>0
assert len(values)==19*75
with (folder/"summary.csv").open("w",newline="") as f:
    w=csv.writer(f)
    w.writerow(["process","op","shape","variant","median","unit","paired_baseline_over_variant"])
    for run in (601,602,603,"all"):
        for op,(shapes,variants,baseline) in cases.items():
            for shape in shapes:
                for p in variants:
                    keys=[(op,shape,s,r) for s in (601,602,603) if run in (s,"all") for r in range(25)]
                    times=[values[k+(p,)] for k in keys]
                    ratios=[values[k+(baseline,)]/values[k+(p,)] for k in keys]
                    w.writerow([run,op,shape,p,round(median(times)*(1000 if op=="host" else 1),4),
                                "ns" if op=="host" else "us",round(median(ratios),4)])
