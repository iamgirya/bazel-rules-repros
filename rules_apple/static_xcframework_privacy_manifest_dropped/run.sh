#!/usr/bin/env bash
# Builds //:app and checks whether PrivacyInfo.xcprivacy is in Frameworks/Sensor.framework/.
# Pass a rules_apple checkout to test it instead of the BCR release:
# ./run.sh /path/to/rules_apple
#
# Without the fix (BCR 5.5.0):
#   - PrivacyInfo.xcprivacy is absent from Frameworks/.
# With the fix:
#   - PrivacyInfo.xcprivacy is present in Frameworks/Sensor.framework/.
#   - The versioned-iOS variant (simulating opencv2) also builds without crash,
#     and no Versions/ subdir appears in Frameworks/.
set -euo pipefail
cd "$(dirname "$0")"

args=()
if [[ $# -gt 0 ]]; then
  args+=("--override_module=rules_apple=$(cd "$1" && pwd)")
fi

echo "=== Flat iOS slice: PrivacyInfo.xcprivacy ==="
./make_xcframework.sh
bazel build "${args[@]+"${args[@]}"}" //:app --ios_multi_cpus=x86_64 --local_resources=cpu=4

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
unzip -q -o bazel-bin/app.ipa -d "$tmp"
privacy=$(find "$tmp" -name "PrivacyInfo.xcprivacy" -path "*/Frameworks/Sensor.framework/*" 2>/dev/null | head -1)
if [[ -n "$privacy" ]]; then
  echo "PASS: PrivacyInfo.xcprivacy is in Frameworks/Sensor.framework/"
else
  echo "FAIL: PrivacyInfo.xcprivacy is absent from Frameworks/"
fi
rm -rf "$tmp"

if [[ $# -gt 0 ]]; then
  echo ""
  echo "=== Versioned-iOS slice (simulates opencv2): must build and not embed Versions/ ==="
  ./make_xcframework.sh --versioned-ios
  bazel build "${args[@]+"${args[@]}"}" //:app --ios_multi_cpus=x86_64 --local_resources=cpu=4

  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  unzip -q -o bazel-bin/app.ipa -d "$tmp"
  versioned=$(find "$tmp" -path "*/Frameworks/Sensor.framework/Versions/*" 2>/dev/null | head -1)
  if [[ -n "$versioned" ]]; then
    echo "FAIL: versioned layout in Frameworks/Sensor.framework/Versions/ — code signing would break"
  else
    echo "PASS: no Versions/ in Frameworks/Sensor.framework/ (framework not embedded or is flat)"
  fi
  rm -rf "$tmp"
fi
