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
        ./bench "$seed" >"results/timing-$seed.csv" 2>"results/checks-$seed.csv"
    done
    metrics=l1tex__t_sectors_pipe_lsu_mem_global_op_ld.sum,l1tex__t_requests_pipe_lsu_mem_global_op_ld.sum,lts__t_sectors_srcunit_tex_op_read.sum,dram__bytes_read.sum
    ncu --version > results/ncu-version.txt
    timeout 120 ncu --profile-from-start off --cache-control all --kernel-name regex:"gather|mm" --metrics "$metrics" --page raw --csv --log-file results/counters.csv ./bench profile > /dev/null 2>results/profile-checks.txt
    echo COMPLETE
'
