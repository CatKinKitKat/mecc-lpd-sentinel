#!/usr/bin/env bash
# Run Bundler with the platform-selected Ruby.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"
bundle_cmd "$@"
