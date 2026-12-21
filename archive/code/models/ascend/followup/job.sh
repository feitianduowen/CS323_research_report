#!/usr/bin/env bash
set -eo pipefail
umask 022
chmod go-w . soft.json
source "${CANN_ENV:-$HOME/Ascend/cann/set_env.sh}"
mkdir -p results
root=$PWD
inc=(-I"$ASCEND_HOME_PATH/include")
libs=(-L"$ASCEND_HOME_PATH/lib64" -Wl,--copy-dt-needed-entries -lascendc_runtime -lascendcl -lruntime -lprofapi -lmmpa)
build_experiments() {
bisheng --npu-arch=dav-2201 -O2 -save-temps "${inc[@]}" -c buffer.asc -o buffer.o
g++ -std=c++17 -O2 buffer.cpp buffer.o "${inc[@]}" "${libs[@]}" -o buffer
for seed in 601 602 603; do
    ./buffer "$seed" >"results/buffer-$seed.csv" 2>"results/buffer-check-$seed.txt"
    test "$(grep -c '^PASS' "results/buffer-check-$seed.txt")" -eq 8
    test "$(wc -l <"results/buffer-$seed.csv")" -eq 201
done
gen=$(command -v msopgen || find -L "$ASCEND_HOME_PATH" -path '*/bin/msopgen' -type f -print -quit)
test -f "$gen"
if [[ ! -f op/CMakeLists.txt ]]; then
    "$gen" gen -i "$root/soft.json" -c ai_core-Ascend910B3 -lan cpp -out "$root/op" -f aclnn
fi
cp cs_soft_tiling.h op/op_kernel/cs_soft_tiling.h
cp soft_host.cpp op/op_host/cs_soft.cpp
cp soft_kernel.cpp op/op_kernel/cs_soft.cpp
(cd op && bash build.sh) >build-soft.log 2>&1
pkg=$(find op -type f -name '*.run' | head -1)
test -s "$pkg";mkdir -p "$root/private-opp"
bash "$pkg" --quiet --install-path="$root/private-opp"
}
if [[ ${1:-} != --installed ]]; then
    build_experiments
fi
header=$(find "$root/private-opp" -name aclnn_cs_soft.h -print -quit)
lib=$(find "$root/private-opp" -name libcust_opapi.so -print -quit)
test -f "$header" && test -f "$lib"
vendor=$(dirname "$(dirname "$(dirname "$lib")")")
export ASCEND_CUSTOM_OPP_PATH="$vendor${ASCEND_CUSTOM_OPP_PATH:+:$ASCEND_CUSTOM_OPP_PATH}"
export LD_LIBRARY_PATH="$(dirname "$lib"):$LD_LIBRARY_PATH"
g++ -std=c++17 -O2 "${inc[@]}" -I"$(dirname "$header")" soft_bench.cpp -L"$(dirname "$lib")" -lcust_opapi \
  -L"$ASCEND_HOME_PATH/lib64" -lopapi -lnnopbase "${libs[@]}" -o soft
for seed in 601 602 603; do
    ./soft "$seed" >"results/soft-$seed.csv" 2>"results/soft-check-$seed.txt"
    test "$(grep -c '^PASS' "results/soft-check-$seed.txt")" -eq 12
    test "$(wc -l <"results/soft-$seed.csv")" -eq 376
done
objdump=$(command -v llvm-objdump || find -L "$ASCEND_HOME_PATH" -name llvm-objdump -type f -print -quit)
find "$vendor" -name '*.o' -print >results/kernel-files.txt
while IFS= read -r obj; do
  printf '\nFILE %s\n' "$obj"
  readelf -sW "$obj"
  if [[ -n "$objdump" ]]; then "$objdump" -d "$obj"; fi
done <results/kernel-files.txt >results/kernel-isa.txt
find "$vendor" -name '*.json' -path '*kernel*' -exec grep -H -E 'tilingKey|kernelName|coreType' {} + >results/metadata.txt || true
sha256sum buffer.asc buffer.cpp soft.json cs_soft_tiling.h soft_kernel.cpp soft_host.cpp soft_bench.cpp job.sh >results/sources.sha256

