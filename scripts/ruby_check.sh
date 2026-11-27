#!/usr/bin/env bash
# Syntax-check every Ruby file in the project.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
find "$ROOT" -type f -name '*.rb' -not -path '*/vendor/*' -print0 | while IFS= read -r -d '' f; do
  ruby -c "$f" >/dev/null || exit 1
done
echo "ruby syntax: ok"
