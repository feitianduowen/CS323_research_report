#!/bin/bash
#SBATCH --job-name=cs323-add-scale
#SBATCH --partition=shared
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --gpus-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=00:16:00
#SBATCH --output=job-%j.log
set -euo pipefail
mkdir -p results
srun --container-image=/scratch/enroot-images/sglang-v0.5.20.sqsh --container-mounts="$PWD:/work" --container-workdir=/work bash -ec '
  export PATH=/usr/local/cuda/bin:$PATH
  { nvidia-smi --query-gpu=name,driver_version,memory.total,compute_cap --format=csv; nvcc --version; sha256sum bench.cu; } > results/environment.txt
  nvcc -O3 -std=c++17 -arch=sm_90 -lineinfo bench.cu -o bench
  for seed in 601 602 603; do
    ./bench "$seed" "results/checks-$seed.csv" tile-sweep >"results/timings-$seed.csv" 2>"results/wait-$seed.csv"
  done
'
