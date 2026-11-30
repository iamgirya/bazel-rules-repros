#!/usr/bin/env bash
# Demonstrates that rspm 1.26.0 links EventKit and Intents even though the
# manifest defines PERMISSION_EVENTS=0 and PERMISSION_ASSISTANT=0.
# With the fix the frameworks are absent from the generated BUILD.
#
# Usage: ./run.sh [path/to/rules_swift_package_manager/checkout]
set -euo pipefail
cd "$(dirname "$0")"

args=()
if [[ $# -gt 0 ]]; then
  args+=("--override_module=rules_swift_package_manager=$(cd "$1" && pwd)")
fi

TARGET="@swiftpkg_permission_handler_stub//:PermissionHandlerStub.rspm"

echo "--- generated BUILD for PermissionHandlerStub ---"
bazel query "${args[@]+"${args[@]}"}" --output=build "$TARGET"

echo ""
echo "--- sdk_frameworks and linkopts ---"
bazel query "${args[@]+"${args[@]}"}" --output=build "$TARGET" \
  | grep -E "sdk_frameworks|linkopts" || echo "(none — expected with the fix)"
