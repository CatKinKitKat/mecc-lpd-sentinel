#!/usr/bin/env bash
# Local quality gate: syntax, types, lint, specs.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
"$ROOT/scripts/ruby_check.sh"
"$ROOT/scripts/sorbet.sh"
if [ -f Gemfile.lock ]; then bundle exec rubocop; fi
if [ -f Gemfile.lock ]; then bundle exec rspec; fi
echo "checks: ok"
