#!/usr/bin/env bash
# Run Ruby with the platform-selected interpreter.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"
"$RUBY_BIN" "$@"
