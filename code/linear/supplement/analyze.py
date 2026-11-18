"""Summarize the two follow-ups, preserving process, shape and batch pairing."""
import csv
import json
from pathlib import Path
import sys

import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

folder = Path(sys.argv[1])
manifest = json.loads((folder/"manifest.json").read_text())
assert manifest["status"] == "complete"
size = manifest["batches"]
resamples = np.random.default_rng(323).integers(0, size, (10000, size))
with (folder/"timings.csv").open() as file:
    timing_rows = list(csv.DictReader(file))
with (folder/"checks.csv").open() as file:
    check_rows = list(csv.DictReader(file))
assert len(timing_rows) == 800 and len(check_rows) == 40

with (folder/"effects.csv").open("w", newline="") as ef, (folder/"latency.csv").open("w", newline="") as lf:
    effects, latency = csv.writer(ef), csv.writer(lf)
    effects.writerow(["window","run","K","contrast","median","ci025","ci975"])
    latency.writerow(["window","run","K","group","q25_ms","median_ms","q75_ms"])
    for run in manifest["runs"]:
        name = run["name"]
        dual = name.startswith("dual-")
        groups = ["C","D","C2","D2"] if dual else ["A","C","A_off","C_off"]
        for k in ([16,512] if dual else [512]):
            def select(rows):
                return [r for r in rows if r["run"]==name and int(r["K"])==k]
            assert sorted(r["group"] for r in select(check_rows)) == sorted(groups)
            rows = select(timing_rows)
            assert len(rows) == size * len(groups)
            samples = {g:np.empty(size) for g in groups}
            for batch in range(size):
                block = [r for r in rows if int(r["batch"]) == batch]
                assert sorted(r["group"] for r in block) == sorted(groups)
                assert sorted(int(r["position"]) for r in block) == list(range(len(groups)))
                assert len({r["repeats"] for r in block}) == 1
                for r in block:
                    ms = 1000 * float(r["seconds"]) / int(r["repeats"])
                    assert np.isfinite(ms) and ms>0
                    samples[r["group"]][batch] = ms
            for group, data in samples.items():
                latency.writerow([run["window"],name,k,group,*np.percentile(data,[25,50,75])])
            a,b,c,d = (samples[g] for g in groups)
            if dual:
                metrics = {"C/D":a/b, "C2/D2":c/d, "(C2/D2)/(C/D)":(c/d)/(a/b)}
            else:
                metrics = {"A/C_on":a/b, "A/C_off":c/d, "A_off/A_on":c/a, "C_off/C_on":d/b,
                           "(A/C_on)/(A/C_off)":(a/b)/(c/d)}
            for metric, data in metrics.items():
                interval = np.percentile(np.median(data[resamples],axis=1),[2.5,97.5])
                effects.writerow([run["window"],name,k,metric,np.median(data),*interval])

# Use separate x scales so that small changes near parity remain visible.
with (folder/"effects.csv").open() as ef:
    effect_rows = list(csv.DictReader(ef))
fig, axes = plt.subplots(1,3,figsize=(12,3.6),layout="constrained")
for ax, (k, contrasts, title) in zip(axes, [
        (16, ["C/D","C2/D2"], "Fusion, short reduction"),
        (512, ["C/D","C2/D2"], "Fusion, long reduction"),
        (512, ["A/C_on","A/C_off"], "Scheduling, long reduction")]):
    labels = {"C/D":"Y only","C2/D2":"T and Y","A/C_on":"Vectorizers on","A/C_off":"Vectorizers off"}
    for index, contrast in enumerate(contrasts):
        rows = [r for r in effect_rows if r["contrast"]==contrast and int(r["K"])==k]
        centers, lo, hi = np.array([[float(r[c]) for c in ["median","ci025","ci975"]] for r in rows]).T
        positions = np.arange(len(rows)) + (index-0.5)*0.25
        ax.errorbar(centers,positions,xerr=[centers-lo,hi-centers],fmt=["o","s"][index],
                    color=["#178477","#a14d27"][index],capsize=3,label=labels[contrast])
    ax.set_yticks(range(len(rows)),[f"W{r['window']} · {r['run'].split('-')[1]}" for r in rows])
    ax.invert_yaxis()
    ax.axvline(1,ls="--",color="0.55",lw=1)
    ax.grid(axis="x",alpha=0.2)
    ax.set_title(title)
    ax.set_xlabel("Paired speedup")
    ax.legend(fontsize=8,loc="upper center",bbox_to_anchor=(0.5,-0.19),ncol=2,frameon=False)
fig.savefig(folder/"paired-runs.png",dpi=180)
