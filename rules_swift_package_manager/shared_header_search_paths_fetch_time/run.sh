#!/usr/bin/env bash
# Benchmarks cold repository-rule evaluation time for a vendor package with many
# ObjC targets sharing header search paths.
# Pass a rules_swift_package_manager checkout to test it instead of the BCR release:
#   ./run.sh /path/to/rules_swift_package_manager
#
# Results are printed per run (wall milliseconds for a cold `bazel query`).
set -euo pipefail
cd "$(dirname "$0")"

RUNS=5
N_TARGETS=45
N_PATHS=30
PKG_DIR="third_party/vendor_pkg"
SHARED_DIR="$PKG_DIR/Sources/Shared"

args=()
if [[ $# -gt 0 ]]; then
  args+=("--override_module=rules_swift_package_manager=$(cd "$1" && pwd)")
fi

# ---- Generate source tree (not committed) ----
echo "Generating $N_TARGETS ObjC targets with $N_PATHS shared headerSearchPaths..."

mkdir -p "$SHARED_DIR"
for j in $(python3 -c "for i in range($N_PATHS): print('%02d' % i)"); do
  dir="$SHARED_DIR/hdr$j"
  mkdir -p "$dir"
  printf '#pragma once\n' > "$dir/shared${j}.h"
done

for i in $(python3 -c "for i in range($N_TARGETS): print('%02d' % i)"); do
  dir="$PKG_DIR/Sources/Target$i"
  mkdir -p "$dir"
  printf '#include "shared00.h"\nvoid target%s_init(void) {}\n' "$i" > "$dir/target${i}.m"
done

echo ""

# ---- Benchmark ----
# Each run uses a fresh output_base so that the repository rule is always re-evaluated.
times=()
for run in $(python3 -c "for i in range(1, $RUNS + 1): print(i)"); do
  tmp_base=$(mktemp -d)
  start=$(python3 -c "import time; print(int(time.time() * 1000))")
  bazel --output_base="$tmp_base" query "${args[@]+"${args[@]}"}" \
    @swiftpkg_vendor_pkg//:Target00 > /dev/null 2>&1
  end=$(python3 -c "import time; print(int(time.time() * 1000))")
  bazel --output_base="$tmp_base" shutdown > /dev/null 2>&1 || true
  rm -rf "$tmp_base"
  elapsed=$(( end - start ))
  times+=("$elapsed")
  echo "Run $run: ${elapsed} ms"
done

# Compute median
sorted_times=$(printf '%s\n' "${times[@]}" | sort -n)
count=${#times[@]}
if (( count % 2 == 0 )); then
  mid=$(( count / 2 ))
  a=$(echo "$sorted_times" | sed -n "${mid}p")
  b=$(echo "$sorted_times" | sed -n "$((mid + 1))p")
  median=$(( (a + b) / 2 ))
else
  median=$(echo "$sorted_times" | sed -n "$(( (count + 1) / 2 ))p")
fi
echo ""
echo "Median: ${median} ms"
