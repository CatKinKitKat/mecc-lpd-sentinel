#!/usr/bin/env bash
# Typecheck with Sorbet: project Bundler first, then global srb.
set -euo pipefail
# Do not let srb auto-generate gem RBIs with the wrong Ruby on Homebrew.
export SRB_SKIP_GEM_RBIS=1
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"
cd "$ROOT"

if [ -f Gemfile.lock ] && bundle_cmd check >/dev/null 2>&1; then
  if bundle_cmd exec srb --version >/dev/null 2>&1; then
    bundle_cmd exec srb tc --disable-watchman "$@"
    exit $?
  fi
fi

SRB=""
for pattern in \
  /opt/homebrew/lib/ruby/gems/*/bin/srb \
  /opt/homebrew/opt/ruby/lib/ruby/gems/*/bin/srb \
  /usr/local/lib/ruby/gems/*/bin/srb \
  /usr/lib/ruby/gems/*/bin/srb; do
  for c in $pattern; do
    if [ -x "$c" ]; then SRB="$c"; break 2; fi
  done
done
if [ -z "$SRB" ]; then SRB="$(command -v srb || true)"; fi

if [ -z "$SRB" ]; then
  echo "error: srb not found; run ./scripts/bundle.sh install or install sorbet globally" >&2
  exit 2
fi
"$RUBY_BIN" "$SRB" tc --disable-watchman "$@"
