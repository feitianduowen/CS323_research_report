"""Lower the existing graph rewrite to the four CUDA launch schedules."""
from dataclasses import asdict
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from generate import GRAPH, rewrite


def generate(folder):
    folder.mkdir(parents=True, exist_ok=True)
    plans, cases = [], []
    for outputs in [("Y",), ("T", "Y")]:
        for fuse in [False, True]:
            graph = rewrite(GRAPH, outputs, fuse)
            fused = graph[0].op == "MatMulWithBiasReLU"
            store_t = not fused or "T" in outputs
            flags = ", ".join(str(x).lower() for x in (fused, store_t))
            calls = [f"gemm<{flags}><<<grid, block>>>(x, w, b, t, y, k);"]
            if not fused:
                calls.append("post<<<M * N / 256, 256>>>(t, b, y);")
            cases.append(f"case {len(plans)}:\n    " + "\n    ".join(calls) + "\n    break;")
            plans.append(dict(outputs=outputs, graph=[asdict(n) for n in graph], launches=calls))
    (folder / "plans.inc").write_text("\n".join(cases) + "\n")
    (folder / "plans.json").write_text(json.dumps(plans, indent=2) + "\n")


if __name__ == "__main__":
    generate(Path(sys.argv[1]))
