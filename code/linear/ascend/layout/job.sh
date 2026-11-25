#!/usr/bin/env bash
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
includes=("-I$ASCEND_HOME_PATH/include")
bisheng --npu-arch=dav-2201 -O2 -DCS323_WEIGHT_LAYOUT "${includes[@]}" -c cube.asc -o layout.o
g++ -std=c++17 -O2 bench.cpp layout.o "${includes[@]}" -L"$ASCEND_HOME_PATH/lib64" \
    -Wl,--copy-dt-needed-entries -ltiling_api -lplatform -lregister -lascendc_runtime \
    -lascendcl -lruntime -lprofapi -lmmpa -o layout_bench
for seed in 701 702 703; do
    ./layout_bench "$seed" > "results/timing-$seed.csv" 2> "results/check-$seed.txt"
done
msprof --application="./layout_bench trace" --output=profile > profile.log 2>&1
cp profile/PROF_*/mindstudio_profiler_output/op_summary_*.csv results/
sha256sum cube.asc bench.cpp job.sh > results/sources.sha256
