#!/usr/bin/env bash
# Analyzes @swiftpkg_env_gated, a local package whose manifest adds a local
# dependency only when REPRO_ENV is set by `from_package(env = ...)`.
# Pass a rules_swift_package_manager checkout to test it instead of the BCR
# release: ./run.sh /path/to/rules_swift_package_manager
set -euo pipefail
cd "$(dirname "$0")"

args=()
if [[ $# -gt 0 ]]; then
  args+=("--override_module=rules_swift_package_manager=$(cd "$1" && pwd)")
fi

bazel build --nobuild "${args[@]+"${args[@]}"}" @swiftpkg_env_gated//:EnvGated
echo "analysis succeeded: env_gated_dep was discovered with REPRO_ENV set"
