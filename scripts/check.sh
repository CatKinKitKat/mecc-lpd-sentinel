#!/usr/bin/env bash
# Local quality gate: syntax, types, lint, specs.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"
cd "$ROOT"

"$ROOT/scripts/ruby_check.sh"
"$ROOT/scripts/sorbet.sh"

if [ -f Gemfile.lock ] && bundle_cmd check >/dev/null 2>&1; then
  bundle_cmd exec rubocop
  bundle_cmd exec rspec
else
  echo "skip rubocop/rspec: run ./scripts/bundle.sh install first"
fi
echo "checks: ok"
