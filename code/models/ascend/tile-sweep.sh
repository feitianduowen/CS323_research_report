#!/usr/bin/env bash
# Run in a fresh directory with the Add benchmark and followup/buffer.{asc,cpp}.
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
inc=(-I. "-I$ASCEND_HOME_PATH/include")
libs=("-L$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa)
{ npu-smi info; echo "$ASCEND_HOME_PATH"; bisheng --version; sha256sum bench.cpp model.h kernels.asc followup/buffer.{asc,cpp}; } >results/environment.txt
bisheng --npu-arch=dav-2201 -O2 "${inc[@]}" -c kernels.asc -o kernels.o
g++ -std=c++17 -O2 bench.cpp kernels.o "${inc[@]}" "${libs[@]}" -o bench
bisheng --npu-arch=dav-2201 -O2 "${inc[@]}" -c followup/buffer.asc -o buffer.o
g++ -std=c++17 -O2 followup/buffer.cpp buffer.o "${inc[@]}" "${libs[@]}" -o buffer
for seed in 601 602 603; do
    ./bench check "$seed" tile-sweep >"results/checks-$seed.csv"
    ./bench time "$seed" tile-sweep >"results/timings-$seed.csv"
    ./buffer "$seed" tile-sweep >"results/buffer-$seed.csv" 2>"results/buffer-check-$seed.txt"
done
