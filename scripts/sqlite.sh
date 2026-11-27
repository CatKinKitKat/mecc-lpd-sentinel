#!/usr/bin/env bash
# SQLite helper: init | reset | shell
# Uses sqlite3 CLI when available, Ruby sqlite3 gem otherwise.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"
ACTION="${1:-init}"

case "$ACTION" in
  init|reset)
    if [ -n "$SQLITE_BIN" ]; then
      DB="$ROOT/data/sentinel.sqlite3"
      SCHEMA="$ROOT/db/schema.sql"
      mkdir -p "$ROOT/data"
      if [ "$ACTION" = "reset" ]; then rm -f "$DB"; fi
      "$SQLITE_BIN" "$DB" < "$SCHEMA"
      echo "DB ready: $DB"
    else
      "$RUBY_BIN" "$ROOT/scripts/db.rb" "$ACTION"
    fi
    ;;
  shell)
    if [ -z "$SQLITE_BIN" ]; then
      echo "error: sqlite3 CLI required for shell (install sqlite/sqlite3)" >&2
      exit 2
    fi
    exec "$SQLITE_BIN" "$ROOT/data/sentinel.sqlite3"
    ;;
  *)
    echo "usage: $0 init|reset|shell" >&2
    exit 2
    ;;
esac
