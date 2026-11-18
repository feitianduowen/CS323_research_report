"""Lower a fixed, typed linear-layer graph to inspectable C schedules."""
from dataclasses import asdict, dataclass
import json
from pathlib import Path


@dataclass(frozen=True)
class Node:
    value: str
    op: str
    args: tuple
    shape: str


GRAPH = (
    Node("T", "MatMul", ("X", "W"), "MxN"),
    Node("U", "BiasAddColumns", ("T", "b"), "MxN"),
    Node("Y", "ReLU", ("U",), "MxN"),
)
INPUTS = {"X": "MxK", "W": "KxN", "b": "N"}


def rewrite(graph, outputs, fuse):
    if not fuse:
        return list(graph)
    # This restricted matcher accepts exactly the typed, pure operations above.
    assert tuple(graph) == GRAPH and outputs in (("Y",), ("T", "Y"))
    users = {n.value: [v.op for v in graph if n.value in v.args]
             + ["Return" for v in outputs if v == n.value] for n in graph}
    assert users["U"] == ["ReLU"]
    assert users["T"] in (["BiasAddColumns"], ["BiasAddColumns", "Return"])
    return [Node(",".join(outputs), "MatMulWithBiasReLU", ("X", "W", "b"), "MxN")]


def kernel(name, graph, outputs, tiled, bk):
    fused = graph[0].op == "MatMulWithBiasReLU"
    epilogue = "t[o] = v;"
    if fused:
        epilogue = ("t[o] = v; " if "T" in outputs else "") + (
            "float z = v + b[col]; y[o] = z > 0.0f ? z : 0.0f;")
    if tiled:
        loop = f"""
    for (int ii=0; ii<m; ii+=8) for (int jj=0; jj<n; jj+=32) {{
        float acc[8][32] = {{0}};
        int h = m-ii < 8 ? m-ii : 8, width = n-jj < 32 ? n-jj : 32;
        for (int kk=0; kk<k; kk+={bk})
            for (int i=0; i<h; ++i)
                for (int r=kk; r<k && r<kk+{bk}; ++r)
                    for (int j=0; j<width; ++j)
                        acc[i][j] += x[(ii+i)*k+r] * w[r*n+jj+j];
        for (int i=0; i<h; ++i) for (int j=0; j<width; ++j) {{
            int col=jj+j, o=(ii+i)*n+col;
            float v=acc[i][j]; {epilogue}
        }}
    }}"""
    else:
        loop = f"""
    for (int i=0; i<m; ++i) for (int col=0; col<n; ++col) {{
        float v=0.0f;
        for (int r=0; r<k; ++r) v += x[i*k+r]*w[r*n+col];
        int o=i*n+col; {epilogue}
    }}"""
    if not fused:
        loop += """
    for (int i=0; i<m; ++i) for (int j=0; j<n; ++j)
        u[i*n+j] = t[i*n+j] + b[j];
    for (int o=0; o<m*n; ++o) y[o] = u[o] > 0.0f ? u[o] : 0.0f;"""
    return f"""void {name}(int m, int k, int n, const float *restrict x,
    const float *restrict w, const float *restrict b, float *restrict t,
    float *restrict u, float *restrict y) {{{loop}
}}
"""


def generate(folder: Path, bk=32):
    plans = {}
    for name in ("A", "B", "C", "D", "C2", "D2"):
        outputs = ("T", "Y") if name.endswith("2") else ("Y",)
        graph = rewrite(GRAPH, outputs, name.startswith(("B", "D")))
        tiled = name.startswith(("C", "D"))
        plans[name] = dict(inputs=INPUTS, before=list(map(asdict, GRAPH)),
                           after=list(map(asdict, graph)), outputs=outputs,
                           tile=[8, 32, bk] if tiled else None)
        (folder / (name + ".c")).write_text(kernel(name, graph, outputs, tiled, bk))
    (folder / "graphs.json").write_text(json.dumps(plans, indent=2))
