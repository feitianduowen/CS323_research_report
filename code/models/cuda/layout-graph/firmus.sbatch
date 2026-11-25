#!/bin/bash
#SBATCH --job-name=cs323-layout-graph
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
    { nvidia-smi --query-gpu=name,driver_version,compute_cap --format=csv; nvcc --version; sha256sum layout-graph/graph.cu nz/bench.cu layout-graph/rewrite.py; } >results/environment.txt
    nvcc -O3 -std=c++17 -arch=sm_90 -lineinfo layout-graph/graph.cu -o graph
    for seed in 901 902 903; do
        ./graph "$seed" > results/timing-$seed.csv 2>results/checks-$seed.txt
    done
    python3 layout-graph/rewrite.py results
    ./graph replay results/plans.txt > /dev/null 2>results/replay-checks.txt
    timeout 120 ncu --profile-from-start off --metrics gpu__time_duration.sum --csv --page raw --log-file results/trace.csv ./graph trace > /dev/null 2>results/trace-stderr.txt
    echo COMPLETE
'
