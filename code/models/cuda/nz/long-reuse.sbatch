#!/bin/bash
#SBATCH --job-name=cs323-gpu-nz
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
srun --container-image=/scratch/enroot-images/sglang-v0.5.20.sqsh \
  --container-mounts="$PWD:/work" --container-workdir=/work bash -c '
    set -euo pipefail
    export PATH=/usr/local/cuda/bin:$PATH
    { nvidia-smi --query-gpu=name,compute_cap,driver_version,memory.total --format=csv; nvcc --version; sha256sum bench.cu; } > results/environment.txt
    nvcc -O3 -lineinfo -arch=sm_90 -std=c++17 bench.cu -o bench
    for seed in 801 802 803; do
        ./bench "$seed" extend-reuse >"results/timing-$seed.csv" 2>"results/checks-$seed.csv"
    done
    echo COMPLETE
'
