#!/usr/bin/env bash
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
(cd .. && sha256sum -c results/sources.sha256)
bisheng --npu-arch=dav-2201 -O2 -I"$ASCEND_HOME_PATH/include" -c graph.asc -o graph.o
g++ -std=c++17 -O2 bench.cpp graph.o ../layout.o -I"$ASCEND_HOME_PATH/include" \
    -L"$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries -ltiling_api -lplatform \
    -lregister -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa -o bench
for seed in 901 902 903; do
    ./bench "$seed" >"results/timing-$seed.csv" 2>"results/check-$seed.txt"
    test "$(grep -c '^GRAPH_PASS' "results/check-$seed.txt")" -eq 72
    test "$(grep -c '^REUSE_PASS' "results/check-$seed.txt")" -eq 6
    test "$(grep -c '^POST_PASS' "results/check-$seed.txt")" -eq 4
    test "$(wc -l <"results/timing-$seed.csv")" -eq 2376
done
python3 rewrite.py results
./bench replay results/plans.txt > /dev/null 2>results/replay.txt
test "$(grep -c '^GRAPH_PASS' results/replay.txt)" -eq 24
sha256sum bench.cpp graph.asc job.sh rewrite.py ../layout.o > results/sources.sha256

