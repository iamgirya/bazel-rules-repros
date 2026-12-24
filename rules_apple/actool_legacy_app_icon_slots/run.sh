#!/usr/bin/env bash
# Builds //:app with an AppIcon set that includes legacy 57x57 iPhone icon slots,
# which actool warns about ("only apply to apps targeting releases of iOS prior to 7.0").
# The build should fail on Xcode 15/16/25/26 with upstream rules_apple, because
# xctoolrunner promotes the actool notice to an error; it passes with this fix.
#
# Note: Xcode 27 actool no longer emits these notices, so the build succeeds
# on Xcode 27 regardless of the fix.
#
# Pass a rules_apple checkout to test the fix instead of the BCR release:
#   ./run.sh /path/to/rules_apple
set -euo pipefail
cd "$(dirname "$0")"

args=()
if [[ $# -gt 0 ]]; then
  args+=("--override_module=rules_apple=$(cd "$1" && pwd)")
fi

bazel build "${args[@]+"${args[@]}"}" //:app
