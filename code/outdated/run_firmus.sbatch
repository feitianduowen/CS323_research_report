#!/bin/bash
# Run from the directory containing both .cu files on Firmus.
#SBATCH --job-name=cs323-matmul
#SBATCH --partition=hpcai
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=8
#SBATCH --gpus-per-node=8
#SBATCH --cpus-per-task=2
#SBATCH --time=00:16:00
#SBATCH --output=matmul-%j.log
set -euo pipefail
IMAGE=${IMAGE:-/scratch/enroot-images/sglang-v0.5.20.sqsh}
ROOT=$SLURM_SUBMIT_DIR
mkdir -p "$ROOT/results"
container=(--container-image="$IMAGE" --container-mounts="$ROOT:/work" --container-workdir=/work)

# Compile on a compute node; capture the original's failure separately.
srun --nodes=1 --ntasks=1 --gpus-per-node=1 "${container[@]}" bash -lc '
  set -eu
  nvcc --version
  mpicxx --version | head -1
  if nvcc -O3 -std=c++17 -arch=sm_90 matmul.cu -o original_matmul >results/original-build.log 2>&1; then
    echo ORIGINAL_BUILD_PASS
  else
    echo ORIGINAL_BUILD_FAIL
    head -8 results/original-build.log
  fi
  nvcc -O3 -std=c++17 -arch=sm_90 -ccbin mpicxx matmul_firmus.cu -o matmul_firmus
'

# Explicit row partition, one rank per GPU; 16 GPUs spans two nodes.
# Open MPI in the image must support the site's PMIx launch interface.
for gpus in 1 4 8 16; do
  nodes=1; pernode=$gpus
  if ((gpus > 8)); then nodes=2; pernode=8; fi
  for kernel in naive tiled; do
    for size in 257 4096; do
      srun --mpi=pmix --nodes="$nodes" --ntasks="$gpus" --ntasks-per-node="$pernode" \
        --gpus-per-node="$pernode" --gpu-bind=none "${container[@]}" \
        ./matmul_firmus "$size" 5 "$kernel" "$gpus" \
        | tee "results/g${gpus}-n${size}-${kernel}.csv"
    done
  done
done
