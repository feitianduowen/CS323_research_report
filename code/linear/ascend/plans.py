import json
import sys
from pathlib import Path
from dataclasses import asdict

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from generate import GRAPH, rewrite

folder = Path(sys.argv[1])
folder.mkdir(parents=True, exist_ok=True)
plans, cases = [], []
for outputs in [("Y",), ("T", "Y")]:
    for fuse in [False, True]:
        graph = rewrite(GRAPH, outputs, fuse)
        if graph[0].op == "MatMulWithBiasReLU":
            launches = ["fused_ty" if "T" in outputs else "fused_y"]
        else:
            launches = ["product_only", "post"]
        lines = [f"case {len(plans)}:"]
        lines.extend(f"    {name}<<<32, nullptr, stream>>>(x,w,b,t,y,k);" for name in launches)
        cases.extend(lines + ["    break;"])
        plans.append(dict(graph=list(map(asdict, graph)), outputs=outputs, launches=launches))
(folder/"plans.inc").write_text("\n".join(cases)+"\n")
(folder/"plans.json").write_text(json.dumps(plans, indent=2)+"\n")
