#!/usr/bin/env bash
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
(cd .. && sha256sum -c results/sources.sha256)
includes=("-I$ASCEND_HOME_PATH/include")
bisheng --npu-arch=dav-2201 -O2 "${includes[@]}" -c producer.asc -o producer.o
g++ -std=c++17 -O2 -I.. producer.cpp producer.o ../layout.o "${includes[@]}" \
    "-L$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries -ltiling_api -lplatform \
    -lregister -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa -o producer_bench
for seed in 901 902 903; do
    ./producer_bench "$seed" > "results/timing-$seed.csv" 2> "results/check-$seed.txt"
    test "$(wc -l < "results/timing-$seed.csv")" -eq 151
    test "$(grep -c '^PASS,' "results/check-$seed.txt")" -eq 24
done
msprof --application="./producer_bench trace" --output=profile > profile.log 2>&1
cp profile/PROF_*/mindstudio_profiler_output/op_summary_*.csv results/
sha256sum producer.asc producer.cpp producer-job.sh ../layout.o > results/sources.sha256
