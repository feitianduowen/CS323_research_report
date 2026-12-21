"""Check raw batches, result contracts and replay, summarize matched device times."""
import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path
from statistics import median

SIZES=(16,512,8192)
COMPONENTS=("produce_nd","produce_nz","produce_both","convert","read_nd","read_nz")
def counts(k):
    return (1,128,256) if k==16 else (1,32,64,96,112,128,160,256)

def write(file,cols,rows):
    with file.open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f);w.writerow(cols);w.writerows(rows)

def verify(folder):
    samples=defaultdict(dict)
    for seed in (901,902,903):
        checks=(folder/f"checks-{seed}.txt").read_text().splitlines()
        expected={f"GRAPH_PASS,{k},{ret},{slot},{p}" for k in SIZES for ret in (0,1)
                  for slot in range(4) for p in "ABC"}
        expected|={f"REUSE_PASS,{k},{p},256" for k in (16,512) for p in "ABC"}
        seen=[c for c in checks if c.startswith(("GRAPH_PASS","REUSE_PASS"))]
        assert len(seen)==len(expected) and set(seen)==expected
        with (folder/f"timing-{seed}.csv").open() as f:
            rows=list(csv.DictReader(f))
        assert len(rows)==1725
        for r in rows:
            test=r["test"]; k=int(r["size"]); arg=int(r["contract_or_r"])
            round_=int(r["round"]); val=float(r["device_us"]); p=r["path"]
            assert k in SIZES and 0<=round_<25 and val>0
            assert int(r["seed"])==(seed-100 if test=="reuse" else seed)
            if test=="graph": assert arg in (0,1)
            elif test=="component": assert arg==0
            else: assert test=="reuse" and k in (16,512) and arg in counts(k)
            key=(test,k,arg,seed,round_)
            assert p not in samples[key];samples[key][p]=val
    triples=[]; components=[]; processes=[]; heldout=[]
    plans={}
    for line in (folder/"plans.txt").read_text().splitlines():
        k,arg,p=line.split();plans[int(k),int(arg)]=p
    replay=[s for s in (folder/"replay-checks.txt").read_text().splitlines() if s.startswith("GRAPH_PASS")]
    assert len(replay)==24 and set(replay)=={f"GRAPH_PASS,{k},{ret},{slot},{plans[k,ret]}" for k in SIZES for ret in (0,1) for slot in range(4)}
    for test,k,arg in sorted(set(key[:3] for key in samples)):
        pooled=[]
        for seed in (901,902,903):
            batch=[samples[test,k,arg,seed,i] for i in range(25)]
            assert all(set(b)==set(COMPONENTS if test=="component" else "ABC") for b in batch)
            pooled+=batch
            if test!="component":
                speed=lambda p:median(b["A"]/b[p] for b in batch)
                processes.append([test,k,arg,seed-100 if test=="reuse" else seed,speed("B"),speed("C")])
            if test=="graph" and seed!=901:
                med={p:median(b[p] for b in batch) for p in "ABC"}
                best=min(med,key=med.get); selected=plans[k,arg]
                heldout.append([k,arg,seed,selected,best,100*(med[selected]/med[best]-1)])
        if test=="component":
            components.extend([[k,name,median(b[name] for b in pooled)] for name in COMPONENTS]);continue
        triples.append([test,k,arg,len(pooled),*[median(b[p] for b in pooled) for p in "ABC"],
                    *[median(b[x]/b[y] for b in pooled) for x,y in [("A","B"),("A","C"),("B","C")]],
                    median(b["A"]-b["B"] for b in pooled),sum(b["A"]>b["B"] for b in pooled),
                    sum(b["A"]>b["C"] for b in pooled)])
    write(folder/"summary.csv",["test","size","contract_or_r","pairs","A_us","B_us","C_us","A_over_B","A_over_C","B_over_C","A_minus_B_us","B_wins_over_A","C_wins_over_A"],triples)
    write(folder/"components.csv",["size","component","us"],components)
    write(folder/"processes.csv",["test","size","contract_or_r","seed","A_over_B","A_over_C"],processes)
    write(folder/"heldout.csv",["size","contract","seed","selected","fastest","regret_percent"],heldout)
    with (folder/"trace.csv").open() as f:
        rows=[r for r in csv.DictReader(l for l in f if l.startswith('"')) if r["ID"].isdigit()]
    records=[]; i=0
    for k in SIZES:
        for ret in (0,1):
            for path in "ABC":
                seq=["produce<1, 0>" if path!="C" else f"produce<{ret}, 1>"]
                if path=="B":seq.append("pack_nz")
                mode=int(path!="A")
                seq.append(f"gather<{mode}, 1>" if k==8192 else f"mm<{mode}>")
                for rank,sym in enumerate(seq,1):
                    name=rows[i]["Kernel Name"];assert sym in name and int(rows[i]["ID"])==i,(i,sym,name)
                    records.append([k,ret,path,rank,name]);i+=1
    assert i==len(rows)==42
    write(folder/"trace-summary.csv",["size","contract","path","position","kernel"],records)

if __name__=="__main__":
    verify(Path(sys.argv[1]))
