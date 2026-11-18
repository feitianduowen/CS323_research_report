#!/usr/bin/env python3
"""Export SSA evidence and execute correctness tests. Standard library only."""
import argparse
import csv
import difflib
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parent
STAGES = [
    ("01_ssa", "00_raw", "mem2reg"),
    ("02_sccp", "01_ssa", "sccp"),
    ("03_cfg", "02_sccp", "simplifycfg"),
    ("04_final", "03_cfg", "adce"),
    ("05_adce_only", "01_ssa", "adce"),
    ("06_gvn_only", "01_ssa", "gvn"),
    ("07_memory", "01_ssa", "instcombine,gvn,adce"),
]

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--backend", choices=["all", "llvm", "gcc"], default="all")
    parser.add_argument("--clang", default="clang")
    parser.add_argument("--opt", default="opt")
    parser.add_argument("--gcc", default="gcc")
    parser.add_argument("--case", action="append", dest="cases",
                        help="Case stem, repeat to select multiple cases")
    parser.add_argument("--out", type=Path, help="New, non-existing output directory")
    args = parser.parse_args()
    cases = sorted((ROOT / "cases").glob("*.c"))
    if args.cases:
        unknown = set(args.cases) - {p.stem for p in cases}
        if unknown: parser.error("Unknown cases: " + ", ".join(sorted(unknown)))
        cases = [p for p in cases if p.stem in args.cases]
    names = ["clang", "opt"] if args.backend == "llvm" else ["gcc"]
    if args.backend == "all": names = ["clang", "opt", "gcc"]
    tools, versions = {}, {}
    for name in names:
        executable = shutil.which(getattr(args, name))
        if not executable: parser.error(f"Missing {name}; supply --{name} /path/to/{name}")
        tools[name] = str(Path(executable).resolve())
        versions[name] = subprocess.check_output([executable, "--version"], text=True)
    if "opt" in tools:
        def major(s):
            match = re.search(r"(?:clang|LLVM) version (\d+)", s)
            return match.group(1) if match else None
        if not major(versions["clang"]) or major(versions["clang"]) != major(versions["opt"]):
            parser.error("clang and opt must have matching detectable major versions")
    out = (args.out or ROOT.parents[1] / "output" / ("ssa-" + datetime.now().strftime("%Y%m%d-%H%M%S-%f"))).resolve()
    out.mkdir(parents=True, exist_ok=False)
    commands = []
    metrics, checks, gcc_index = [], [], []
    manifest = {"status": "running", "backend": args.backend, "versions": versions,
                "tools": tools, "utc": datetime.now(timezone.utc).isoformat(),
                "stages": STAGES, "cases": [p.stem for p in cases],
                "sha256": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest()
                           for p in [*cases, ROOT / "test_driver.c", ROOT / "run.py"]}}
    def save_manifest():
        (out / "manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    def run(cmd, cwd, log):
        cmd = [str(x) for x in cmd]
        commands.append({"argv": cmd, "cwd": str(cwd)})
        (out / "commands.json").write_text(json.dumps(commands, indent=2), encoding="utf-8")
        result = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=120)
        Path(log).write_text(result.stdout + result.stderr, encoding="utf-8")
        if result.returncode: raise RuntimeError(f"Command failed ({result.returncode}); see {log}")
        return result.stdout
    def validate(compiler, obj, folder, tag, case_id):
        driver = folder / "driver.o"
        if not driver.exists():
            run([compiler, "-std=c11", "-O0", f"-DCASE_ID={case_id}", "-c", ROOT / "test_driver.c", "-o", driver], folder, folder / "driver-build.log")
        exe = folder / (tag + (".exe" if os.name == "nt" else ".bin"))
        run([compiler, driver, obj, "-o", exe], folder, folder / (tag + "-link.log"))
        message = run([exe], folder, folder / (tag + "-test.log")).strip()
        if not message.startswith("PASS "): raise RuntimeError("Test did not report PASS")
        checks.append({"case": folder.parent.name, "backend": folder.name,
                       "stage": tag, "result": message})
    def inspect_ir(path, case):
        content = path.read_text(encoding="utf-8")
        # Counts are descriptive, not a cross-compiler quality score.
        instructions = []
        for line in content.splitlines():
            line = line.split(";", 1)[0].strip()
            if re.match(r"%[\w.]+\s*=", line): instructions.append(line.split("=", 1)[1].strip())
            elif re.match(r"(?:br|ret|store|call|unreachable)\b", line): instructions.append(line)
        row = {"case": case, "stage": path.stem, "instructions": len(instructions)}
        for op in ("alloca", "load", "store", "phi", "br", "add", "mul", "xor"):
            row[op] = sum(bool(re.match(op + r"\b", line)) for line in instructions)
        metrics.append(row)
        # CFG edges from branch instructions for this branch/loop-only case set.
        blocks, edges, current = [], [], None
        for line in content.splitlines():
            label = re.match(r"^([\w.]+):", line)
            if label:
                current = label.group(1); blocks.append(current)
            if current and re.match(r"\s*br\b", line):
                edges += [(current, target) for target in re.findall(r"label %([\w.]+)", line)]
        dot = ['digraph cfg {'] + [f'  "{b}";' for b in blocks]
        dot += [f'  "{a}" -> "{b}";' for a, b in edges]
        path.with_suffix(".dot").write_text("\n".join(dot + ["}"]) + "\n", encoding="utf-8")
    def write_csv(name, rows):
        if rows:
            with (out / name).open("w", newline="", encoding="utf-8") as stream:
                writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
                writer.writeheader(); writer.writerows(rows)
    save_manifest()
    try:
        for source in cases:
            case_id = int(source.stem[:2])
            if "clang" in tools:
                folder = out / source.stem / "llvm"; folder.mkdir(parents=True)
                raw = folder / "00_raw.ll"
                run([tools["clang"], "-std=c11", "-O0", "-Xclang", "-disable-O0-optnone",
                     "-fno-discard-value-names", "-S", "-emit-llvm", source, "-o", raw], folder, folder / "frontend.log")
                run([tools["opt"], "-passes=verify", "-disable-output", raw], folder, folder / "raw-verify.log")
                for stage, parent, passes in STAGES:
                    src, dst = folder / (parent + ".ll"), folder / (stage + ".ll")
                    run([tools["opt"], "-S", "-verify-each", "-passes=" + passes, src, "-o", dst], folder, folder / (stage + ".log"))
                    diff = difflib.unified_diff(src.read_text().splitlines(True), dst.read_text().splitlines(True), fromfile=src.name, tofile=dst.name)
                    dst.with_suffix(".diff").write_text("".join(diff), encoding="utf-8")
                for ir in sorted(folder.glob("*.ll")):
                    inspect_ir(ir, source.stem)
                    obj = ir.with_suffix(".o")
                    run([tools["clang"], "-O0", "-c", ir, "-o", obj], folder, ir.with_suffix(".build.log"))
                    validate(tools["clang"], obj, folder, ir.stem, case_id)
                if case_id in (9, 10):
                    run([tools["opt"], "-passes=print<memoryssa>", "-disable-output",
                         folder / "01_ssa.ll"], folder, folder / "memoryssa-analysis.txt")
            if "gcc" in tools:
                folder = out / source.stem / "gcc"; folder.mkdir(parents=True)
                for level in (0, 1, 2):
                    obj = folder / f"O{level}.o"
                    flags = ["-fdump-tree-all", "-fdump-tree-all-graph"] if level == 1 else []
                    run([tools["gcc"], "-std=c11", f"-O{level}", *flags, "-c", source, "-o", obj], folder, folder / f"O{level}-build.log")
                    validate(tools["gcc"], obj, folder, f"O{level}", case_id)
                for dump in sorted(folder.glob("O1.*t.*")):
                    gcc_index.append({"case": source.stem, "dump": str(dump.relative_to(out)),
                                      "phase": dump.name.split(".", 2)[-1]})
            print(f"PASS {source.stem}", flush=True)
        manifest["status"] = "passed"
    except Exception as exc:
        manifest["status"] = "failed"; manifest["error"] = str(exc)
        raise
    finally:
        write_csv("llvm_metrics.csv", metrics)
        write_csv("correctness.csv", checks)
        write_csv("gcc_dump_index.csv", gcc_index)
        save_manifest()
    print(f"Completed {len(checks)} executable checks. Artifacts: {out}")

if __name__ == "__main__":
    main()
