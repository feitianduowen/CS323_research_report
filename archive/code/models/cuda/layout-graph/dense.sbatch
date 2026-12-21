#!/bin/bash
#SBATCH --job-name=cs323-reuse-grid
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
srun --container-image=/scratch/enroot-images/sglang-v0.5.20.sqsh --container-mounts="$PWD:/work" --container-workdir=/work bash -c '
    set -euo pipefail
    export PATH=/usr/local/cuda/bin:$PATH
    { nvidia-smi --query-gpu=name,driver_version,compute_cap --format=csv; nvcc --version; sha256sum layout-graph/graph.cu nz/bench.cu; } >results/environment.txt
    nvcc -O3 -std=c++17 -arch=sm_90 -lineinfo layout-graph/graph.cu -o graph
    for seed in 811 812 813; do
        ./graph dense "$seed" >results/timing-$seed.csv 2>results/checks-$seed.txt
    done
    echo COMPLETE
'
