#!/usr/bin/env bash
# Syntax-check every Ruby file with the platform-selected interpreter.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"
find "$ROOT" -type f -name '*.rb' -not -path '*/vendor/*' -print0 | while IFS= read -r -d '' f; do
  "$RUBY_BIN" -c "$f" >/dev/null || exit 1
done
echo "ruby syntax: ok"
