#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Override FLUTTER_BIN to use a specific installed Flutter SDK.
flutter_bin="${FLUTTER_BIN:-flutter}"
"$flutter_bin" pub get
"$flutter_bin" analyze
"$flutter_bin" test

# Pass a device ID (for example, macos) to also run integration tests.
if [[ $# -gt 0 ]]; then
  "$flutter_bin" test integration_test -d "$1"
fi
