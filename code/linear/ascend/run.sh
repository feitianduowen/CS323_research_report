#!/usr/bin/env bash
# Run inside a directory containing the Ascend sources and generated plans.inc.
set -eo pipefail
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
includes=(-I. "-I$ASCEND_HOME_PATH/include")
libs=("-L$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries
      -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa)
bisheng --npu-arch=dav-2201 -O2 "${includes[@]}" -c kernels.asc -o kernels.o
g++ -O2 bench.cpp kernels.o "${includes[@]}" "${libs[@]}" -o bench
program=./bench
out=vector
if [[ ${1:-vector} == cube ]]; then
    bisheng --npu-arch=dav-2201 -O2 "${includes[@]}" -c cube.asc -o cube.o
    if [[ -e "$ASCEND_HOME_PATH/lib64/libunified_dlog.so" ]]; then
        libs+=(-lunified_dlog)
    fi
    g++ -DUSE_CUBE -O2 bench.cpp cube_setup.cpp cube.o kernels.o "${includes[@]}" \
        "-L$ASCEND_HOME_PATH/lib64" -ltiling_api -lplatform -lregister "${libs[@]}" -o bench_cube
    program=./bench_cube
    out=cube
fi
mkdir -p "$out"
for seed in 323 324 325; do
    "$program" "$seed" "${2:-main}" > "$out/timing-$seed.csv" 2> "$out/checks-$seed.txt"
done
if [[ ${2:-main} != k-sweep ]]; then
    msprof --application="$program trace" --output="$out/profile"
fi
