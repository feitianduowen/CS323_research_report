"""Rebuild generated evidence from the saved run; never runs compiler experiments."""
import csv
import hashlib
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
RUN = REPO / 'output/ssa-validation-20261118'
CODE = REPO / 'code/ssa'
manifest = json.loads((RUN / 'manifest.json').read_text())
if manifest['status'] != 'passed':
    raise RuntimeError('Only a completed successful run can be analyzed')
for name, digest in manifest['sha256'].items():
    if hashlib.sha256((CODE / name).read_bytes()).hexdigest() != digest:
        raise RuntimeError('Source differs from recorded experiment: ' + name)

data = HERE / 'data'
evidence = HERE / 'evidence'
data.mkdir(exist_ok=True)
evidence.mkdir(exist_ok=True)
metrics = list(csv.DictReader((RUN / 'llvm_metrics.csv').open()))
checks = list(csv.DictReader((RUN / 'correctness.csv').open()))
assert len(metrics) == 88 and len(checks) == 121
assert all(row['result'].startswith('PASS ') for row in checks)
index = []

def section(path, heading):
    text = path.read_text(encoding='utf-8')
    # Remove absolute source/module paths; preserve function body and attributes.
    text = re.sub(r'^; ModuleID = .*$', '; ModuleID = [local path omitted]', text, flags=re.M)
    text = re.sub(r'^source_filename = .*$', 'source_filename = "[local path omitted]"', text, flags=re.M)
    relative = path.relative_to(REPO).as_posix()
    index.append({'source': relative, 'sha256': hashlib.sha256(path.read_bytes()).hexdigest()})
    return f'## {heading}\n\n原始文件：`{relative}`。\n\n```text\n{text.strip()}\n```\n\n'

for case in manifest['cases']:
    body = f'# {case} 的证据摘录\n\n由 `build_evidence.py` 从已完成运行生成。仅省略 LLVM 文件头中的绝对路径；保留实际阶段名称，不把不同流水线视为等价。\n\n'
    body += section(CODE / 'cases' / (case + '.c'), '源程序')
    for stage in ['01_ssa', '02_sccp', '03_cfg', '04_final', '05_adce_only', '06_gvn_only', '07_memory']:
        body += section(RUN / case / 'llvm' / (stage + '.ll'), 'LLVM ' + stage)
    mem = RUN / case / 'llvm/memoryssa-analysis.txt'
    if mem.exists(): body += section(mem, 'LLVM MemorySSA 分析')
    phases = ['gimple', 'ssa', 'ccp1', 'forwprop1', 'ethread', 'fre1', 'mergephi1', 'dse1', 'optimized']
    if case == '07_loop_fixed': phases += ['loopinit', 'sccp', 'ivcanon', 'copyprop3', 'cunroll']
    for phase in phases:
        files = list((RUN / case / 'gcc').glob('*t.' + phase))
        if len(files) != 1: raise RuntimeError(f'Expected one GCC dump: {case}/{phase}')
        body += section(files[0], 'GCC ' + files[0].name)
    (evidence / (case + '.md')).write_text(body, encoding='utf-8')

for name in ['llvm_metrics.csv', 'correctness.csv']:
    (data / name).write_bytes((RUN / name).read_bytes())
summary = {'status': manifest['status'], 'versions': manifest['versions'],
           'cases': len(manifest['cases']), 'llvm_stage_artifacts': len(metrics),
           'executable_checks': len(checks),
           'input_checks_including_repeats': sum(int(re.search(r'checks=(\d+)', r['result'])[1]) for r in checks),
           'source_sha256': manifest['sha256'],
           'run_manifest_sha256': hashlib.sha256((RUN / 'manifest.json').read_bytes()).hexdigest()}
(data / 'validation_summary.json').write_text(json.dumps(summary, indent=2), encoding='utf-8')
with (data / 'evidence_index.csv').open('w', newline='', encoding='utf-8') as f:
    writer = csv.DictWriter(f, fieldnames=['source', 'sha256'])
    writer.writeheader(); writer.writerows(index)
with (data / 'stage_counts.csv').open('w', newline='', encoding='utf-8') as f:
    stages = ['00_raw', '01_ssa', '02_sccp', '03_cfg', '04_final', '05_adce_only', '06_gvn_only', '07_memory']
    writer = csv.DictWriter(f, fieldnames=['case'] + stages); writer.writeheader()
    for case in manifest['cases']:
        row = {'case': case}
        row.update({r['stage']: r['instructions'] for r in metrics if r['case'] == case})
        writer.writerow(row)
print(f'Generated {len(manifest["cases"])} evidence files, {len(index)} source references; hashes verified.')
