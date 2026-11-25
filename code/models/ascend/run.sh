#!/usr/bin/env bash
# Execute in a fresh experiment directory containing model.h, kernels.asc and bench.cpp.
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
bisheng --npu-arch=dav-2201 -O2 -I. -I"$ASCEND_HOME_PATH/include" -save-temps \
    -c kernels.asc -o kernels.o
g++ -std=c++17 -O2 bench.cpp kernels.o -I"$ASCEND_HOME_PATH/include" \
    -L"$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries \
    -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa -o bench
for seed in 601 602 603; do
    ./bench check "$seed" > "results/checks-$seed.csv"
    ./bench time "$seed" > "results/timings-$seed.csv"
    ./bench host "$seed" > "results/host-$seed.csv"
done
msprof --application="./bench trace 0" --output=profile > profile.log 2>&1
cp profile/PROF_*/mindstudio_profiler_output/op_summary_*.csv results/
npu-smi info > results/environment.txt
bisheng --version >> results/environment.txt
head -1 "$ASCEND_HOME_PATH/compiler/version.info" >> results/environment.txt
