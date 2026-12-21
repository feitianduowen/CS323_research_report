#!/usr/bin/env bash
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
# This job lives immediately below the completed ND/NZ retry directory.
test -s ../layout.o
(cd .. && sha256sum --check results/sources.sha256)
flags=(-std=c++17 -O2 -ffunction-sections "-I$ASCEND_HOME_PATH/include")
g++ "${flags[@]}" -Dmain=layout_original_main -c ../bench.cpp -o helpers.o
g++ "${flags[@]}" reuse.cpp helpers.o ../layout.o -Wl,--gc-sections \
    "-L$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries -ltiling_api -lplatform \
    -lregister -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa -o reuse_bench
for seed in 801 802 803; do
    ./reuse_bench "$seed" > "results/timing-$seed.csv" 2> "results/check-$seed.txt"
    test "$(wc -l < "results/timing-$seed.csv")" -eq 826
    test "$(grep -c '^PASS,' "results/check-$seed.txt")" -eq 6
done
sha256sum reuse.cpp reuse-job.sh ../layout.o > results/sources.sha256
