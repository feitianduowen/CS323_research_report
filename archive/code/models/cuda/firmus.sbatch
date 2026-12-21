#!/bin/bash
#SBATCH --job-name=cs323-models
#SBATCH --partition=shared
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --gpus-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=00:16:00
#SBATCH --output=job-%j.log
set -euo pipefail
cd "$SLURM_SUBMIT_DIR"
mkdir -p results
image=/scratch/enroot-images/sglang-v0.5.20.sqsh
srun --container-image="$image" --container-mounts="$PWD:/work" --container-workdir=/work bash -c '
  set -euo pipefail
  export PATH=/usr/local/cuda/bin:$PATH
  { nvidia-smi --query-gpu=name,driver_version,memory.total,compute_cap --format=csv; nvcc --version; g++ --version | head -1; sha256sum bench.cu; } > results/environment.txt
  nvcc -O3 -std=c++17 -arch=sm_90 -lineinfo bench.cu -o models
  for seed in 601 602 603; do
    ./models "$seed" "results/checks-$seed.csv" >"results/timings-$seed.csv" 2>"results/wait-$seed.csv"
  done
  nvcc -O3 -std=c++17 -arch=compute_90 -ptx bench.cu -o results/device.ptx
  cuobjdump --dump-sass models > all.sass
  grep -E "Function :|LDGSTS|DEPBAR|SR_CLOCKLO|LDS\.128|FADD|STG\.E|LDG\.E |ISETP\." all.sass > results/instructions.sass
  cuobjdump --dump-elf models > all.elf
  grep -E "PROGBITS.* \.text\._Z7softmax" all.elf > results/text-sections.txt
  if command -v ncu >/dev/null; then
    timeout 60 ncu --metrics smsp__warp_issue_stalled_long_scoreboard_per_warp_active.pct --csv ./models profile > results/ncu.txt 2>&1 || echo "ncu status $?" >> results/ncu.txt
  fi
  echo COMPLETE
'
