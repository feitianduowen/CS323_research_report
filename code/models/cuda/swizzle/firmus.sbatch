#!/bin/bash
#SBATCH --job-name=cs323-swizzle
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
    nvcc -O3 -std=c++17 -arch=sm_90 -lineinfo bench.cu -L/usr/local/cuda/lib64/stubs -lcuda -o bench
    for seed in 701 702 703; do
        ./bench "$seed" >"results/timing-$seed.csv" 2>"results/checks-$seed.csv"
    done
    cuobjdump --dump-sass bench > all.sass
    grep -E "Function :|UTMA|UTMALDG|UTMASTG|LDS\.|STS\.|MBARRIER|FFMA" all.sass >results/instructions.sass
    metrics=l1tex__data_bank_conflicts_pipe_lsu_mem_shared_op_ld.sum,l1tex__data_bank_conflicts_pipe_lsu_mem_shared_op_st.sum,l1tex__data_pipe_lsu_wavefronts_mem_shared_op_st.sum
    ncu --version > results/ncu-version.txt
    timeout 120 ncu --kernel-name regex:"tile_move|gemm" --metrics "$metrics" --page raw --csv --log-file results/counters.csv ./bench profile > /dev/null 2>results/profile-checks.txt
    echo COMPLETE
'
