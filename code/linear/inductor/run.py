"""Archive the FX graphs, scheduler IR and wrapper for a CPU output-liveness experiment."""
import hashlib
import json
import multiprocessing
import os
from pathlib import Path
import platform
import re
import sys
import tempfile


def layer(x, w, bias, return_t):
    t = x @ w
    y = (t + bias).relu()
    return (t, y) if return_t else y


def run(out, work):
    # A fresh cache ensures even repeated runs emit all debug artifacts.
    os.environ["TORCHINDUCTOR_CACHE_DIR"] = str(work / "cache")
    os.environ["TORCHINDUCTOR_COMPILE_THREADS"] = "1"
    os.environ["TORCHINDUCTOR_FX_GRAPH_CACHE"] = "0"
    import torch

    torch.set_num_threads(1)
    torch.set_num_interop_threads(1)
    torch.set_float32_matmul_precision("highest")
    torch.set_grad_enabled(False)
    manifest = dict(torch=torch.__version__, torch_git=torch.version.git_version, python=platform.python_version(),
                    platform=platform.platform(), cpu_capability=torch.backends.cpu.get_cpu_capability(),
                    compiler_build=torch.__config__.show(), intraop_threads=torch.get_num_threads(),
                    interop_threads=torch.get_num_interop_threads(), matmul_precision=torch.get_float32_matmul_precision(),
                    driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), seed=117, cases=[])
    for k in (16, 512):
        m, n = 256, 512
        gen = torch.Generator(device="cpu").manual_seed(manifest["seed"])
        x, w, b = [torch.randint(-10000,10001, s, generator=gen).float()*0.0001 for s in [(m,k),(k,n),(n,)]]
        product = x.double() @ w.double()
        reference = {"T":product, "Y":(product + b.double()).relu()}
        scale = x.double().abs() @ w.double().abs()
        # A scale-sensitive bound remains meaningful near cancellation and ReLU zero.
        bounds = {"T":1e-6 + 2*(k+1)*2**-24*scale,
                  "Y":1e-6 + 2*(k+1)*2**-24*(scale+b.double().abs())}
        for return_t in (False, True):
            case = f"k{k}-" + ("dual" if return_t else "single")
            print(case, flush=True)
            trace = work / case
            compiled = torch.compile(layer, backend="inductor", fullgraph=True, dynamic=False,
                                     options={"trace.enabled":True, "trace.debug_dir":str(trace)})
            result = compiled(x,w,b,return_t)
            outputs = dict(zip(("T","Y"), result, strict=True)) if return_t else {"Y":result}
            errors = {}
            for name, tensor in outputs.items():
                assert tensor.shape == (m,n) and tensor.dtype == torch.float32
                err = (tensor.double() - reference[name]).abs()
                if not (torch.isfinite(tensor).all() and torch.all(err <= bounds[name])):
                    raise ValueError(f"{case} failed validation for {name}")
                errors[name] = err.max().item()
            if not return_t:
                single_y = outputs["Y"]
            else:
                paired_y_error = (single_y-outputs["Y"]).abs().max().item()
            post, = trace.rglob("ir_post_fusion.txt")
            dest = out / case
            dest.mkdir()
            for artifact in ("fx_graph_readable.py","fx_graph_transformed.py","ir_pre_fusion.txt",
                             "ir_post_fusion.txt","output_code.py"):
                data = (post.parent/artifact).read_text(encoding="utf-8")
                # Portable evidence copies omit machine-specific cache and source paths.
                data = re.sub(r'(?m)^(#include ")[^"\n]*[/\\]([^/"\\]+\.h")',r'\1\2',data)
                for path, label in [(Path(__file__).resolve(), "run.py"),(work,"<WORK>")]:
                    for spelling in (str(path),path.as_posix()):
                        data = data.replace(spelling,label)
                (dest/artifact).write_text(data,encoding="utf-8")
            info = dict(case=case, shape=[m,k,n], outputs=list(outputs), max_abs_error=errors,
                        elements_per_output=m*n)
            if return_t:
                info["max_abs_Y_difference_from_single"] = paired_y_error
            manifest["cases"].append(info)
    (out/"manifest.json").write_text(json.dumps(manifest,indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    out = Path(sys.argv[1]).resolve()
    out.mkdir(parents=True,exist_ok=False)
    with tempfile.TemporaryDirectory(prefix="cs323-linear-") as tmp:
        # Windows releases loaded Inductor libraries when the worker exits.
        worker = multiprocessing.get_context("spawn").Process(target=run,args=(out,Path(tmp)))
        worker.start()
        worker.join()
        if worker.exitcode:
            raise SystemExit(worker.exitcode)
