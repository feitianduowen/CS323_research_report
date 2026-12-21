"""Validate all batches; summarize device, host and clock64 measurements."""
import csv
import math
import sys
from pathlib import Path
from statistics import median

folder = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parents[3] / "analysis/models/cuda"
cases = {"add": ([1, 2, 32], ["direct", "A", "B", "C"]),
         "softmax": ([127, 128, 255, 256], ["generic", "dispatch"]),
         "host": ([0], ["generic", "dispatch"]),
         "wait": ([1, 2, 32], ["B", "C"])}
data = {}
for seed in range(601, 604):
    with (folder/f"checks-{seed}.csv").open() as stream:
        checks = list(csv.DictReader(stream))
    assert {(r["op"], int(r["shape"]), r["variant"]) for r in checks} == {
        (op,s,v) for op in ["add","softmax"] for s in cases[op][0] for v in cases[op][1]}
    assert len(checks) == 20
    for row in checks:
        shape = int(row["shape"])
        expected = 256*shape*512 + 509 if row["op"]=="add" else 256*shape
        assert int(row["valid_elements"]) == expected
        assert 0 <= float(row["max_row_sum_error"]) <= 1e-5
        assert 0 <= float(row["max_abs_error"]) <= (0 if row["op"]=="add" else 1.01e-5)
    for prefix in ["timings","wait"]:
        with (folder/f"{prefix}-{seed}.csv").open() as stream:
            reader = csv.reader(stream)
            if prefix == "timings":
                assert next(reader) == ["op","shape","seed","round","variant","us"]
            for op,shape,actual,index,variant,value in reader:
                key = (op,int(shape),seed,int(index),variant)
                assert key not in data and int(actual)==seed and math.isfinite(float(value)) and float(value)>0
                data[key] = float(value)
assert len(data)==2100
with (folder/"summary.csv").open("w", newline="") as stream:
    writer=csv.writer(stream)
    writer.writerow(["process","op","shape","variant","median","unit","baseline","median_paired_baseline_over_variant"])
    for run in [601,602,603,"all"]:
        for op,(shapes,variants) in cases.items():
            baseline="B" if op in ("add","wait") else "generic"
            for shape in shapes:
                for variant in variants:
                    keys=[(op,shape,s,r) for s in range(601,604) if run in (s,"all") for r in range(25)]
                    sample=[data[k+(variant,)] for k in keys]
                    ratios=[data[k+(baseline,)]/data[k+(variant,)] for k in keys]
                    unit={"wait":"cycles/tile","host":"ns"}.get(op,"us")
                    writer.writerow([run,op,shape,variant,round(median(sample)*(1000 if op=="host" else 1),4),
                                     unit,baseline,round(median(ratios),4)])
