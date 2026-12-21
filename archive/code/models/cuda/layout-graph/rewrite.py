"""Enumerate legal layout rewrites, select from a calibration run, emit executable plans."""
import csv
from collections import defaultdict
from pathlib import Path
from statistics import median
import sys

def lower(consumers, expose_nd):
    # The graph return is a layout-constrained use, as is the internal consumer.
    for consumer_layout in consumers:
        for propagate in ([False, True] if consumer_layout == "nz" else [False]):
            producer_outputs = {"nd"} if not propagate else {consumer_layout}
            if expose_nd:
                producer_outputs.add("nd")
            code = ["w." + ",".join(sorted(producer_outputs)) + " = add(u.nd, v.nd)"]
            available = set(producer_outputs)
            if consumer_layout not in available:
                code.append("w.nz = convert(w.nd)")
                available.add("nz")
            assert consumer_layout in available and (not expose_nd or "nd" in available)
            code += [f"y = consume(w.{consumer_layout})", "return " + ("y, w.nd" if expose_nd else "y")]
            path = "A" if consumer_layout == "nd" else ("C" if propagate else "B")
            yield path, code

def main(folder):
    times=defaultdict(list)
    with (folder/"timing-901.csv").open() as f:
        for r in csv.DictReader(f):
            if r["test"]=="graph":
                times[int(r["size"]),int(r["contract_or_r"]),r["path"]].append(float(r["device_us"]))
    with (folder/"plans.txt").open("w") as plans, (folder/"rewrite-ir.txt").open("w") as ir:
        for k in (16,512,8192):
            for expose in (0,1):
                print(f"case={k} expose_nd={expose}",file=ir)
                print("before: w = add(u.nd, v.nd); y = consume(w); return "+("y, w.nd" if expose else "y"),file=ir)
                scored=[]
                for path,code in lower(["nd","nz"],expose):
                    samples=times[k,expose,path]
                    assert len(samples)==25
                    value=median(samples)
                    print(f"{path} {value:.5f} us: "+"; ".join(code),file=ir)
                    scored.append((value,path,code))
                _,path,code=min(scored)
                print("selected "+path+": "+"; ".join(code)+"\n",file=ir)
                print(k,expose,path,file=plans)

if __name__=="__main__":
    main(Path(sys.argv[1]))
