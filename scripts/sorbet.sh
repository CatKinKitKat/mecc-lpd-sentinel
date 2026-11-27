#!/usr/bin/env bash
# Typecheck with Sorbet; prefer global srb, fall back to bundler.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
SRB="$(command -v srb || true)"
if [ -n "$SRB" ]; then
  "$SRB" tc --disable-watchman "$@"
else
  bundle exec srb tc --disable-watchman "$@"
fi
