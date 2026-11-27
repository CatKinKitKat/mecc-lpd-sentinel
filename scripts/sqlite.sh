#!/usr/bin/env bash
# SQLite helper: init | reset | shell
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB="$ROOT/data/sentinel.sqlite3"
SCHEMA="$ROOT/db/schema.sql"
mkdir -p "$ROOT/data"

case "${1:-init}" in
  init)  sqlite3 "$DB" < "$SCHEMA"; echo "DB ready: $DB" ;;
  reset) rm -f "$DB"; sqlite3 "$DB" < "$SCHEMA"; echo "DB reset: $DB" ;;
  shell) sqlite3 "$DB" ;;
  *) echo "usage: $0 init|reset|shell" >&2; exit 2 ;;
esac
