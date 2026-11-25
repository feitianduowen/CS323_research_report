"""Choose a physical layout from legal def-use rewrites using seed 901 for calibration."""
import csv
import sys
from collections import defaultdict
from pathlib import Path
from statistics import median

def lower(uses):
    returns_nd = "return.nd" in uses
    for name, inputs, weights, convert in (
        ("A", "nd", ("nd",), False),
        ("B", "nz", ("nd",), True),
        ("C", "nz", ("nz", "nd") if returns_nd else ("nz",), False),
    ):
        available = set(weights)
        ops = ["%s = add(u.nd, v.nd)" % ", ".join("w."+w for w in weights)]
        if convert:
            ops.append("w.nz = pack(w.nd)")
            available.add("nz")
        assert inputs in available and (not returns_nd or "nd" in available)
        ops += ["y = %s(w.%s)" % (uses[0], inputs),
                "return y, w.nd" if returns_nd else "return y"]
        yield name, ops

def main(folder):
    costs = defaultdict(list)
    for row in csv.DictReader((folder / "timing-901.csv").open()):
        if row["test"] == "graph":
            costs[int(row["size"]), int(row["contract_or_r"]), row["path"]].append(float(row["device_us"]))
    with (folder / "plans.txt").open("w") as plans, (folder / "ir.txt").open("w") as ir:
        for size in (16, 512, 8192):
            for ret in (0, 1):
                uses = ["panel" if size == 8192 else "matmul"] + (["return.nd"] if ret else [])
                print(size, "logical: w = add(u,v); uses =", uses, file=ir)
                scores = []
                for path, ops in lower(uses):
                    samples = costs[size, ret, path]
                    if len(samples) != 25:
                        raise ValueError("incomplete calibration")
                    scores.append((median(samples), path))
                    print(path, round(median(samples), 4), "us", "; ".join(ops), file=ir)
                _, selected = min(scores)
                print("selected", selected, file=ir)
                print(size, ret, selected, file=plans)

if __name__ == "__main__":
    main(Path(sys.argv[1]))

