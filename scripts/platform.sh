#!/usr/bin/env bash
# Source this file from other scripts to get portable tool paths.
# Bash 3.2 compatible (default bash on macOS).

detect_platform() {
  local u id
  if [ -n "${PLATFORM_OVERRIDE:-}" ]; then
    PLATFORM="$PLATFORM_OVERRIDE"
    return
  fi
  u="$(uname -s)"
  case "$u" in
    Darwin) PLATFORM="macos" ;;
    Linux)
      PLATFORM="linux"
      if [ -n "${OS_RELEASE_OVERRIDE:-}" ] && [ -f "$OS_RELEASE_OVERRIDE" ]; then
        id="$(. "$OS_RELEASE_OVERRIDE"; printf '%s' "$ID")"
      elif [ -f /etc/os-release ]; then
        id="$(. /etc/os-release; printf '%s' "$ID")"
        case "$id" in
          kali|debian|ubuntu|raspbian) PLATFORM="debian" ;;
          arch|cachyos|manjaro|endeavouros) PLATFORM="arch" ;;
        esac
        case "$id" in
          *debian*) PLATFORM="debian" ;;
          *arch*) PLATFORM="arch" ;;
        esac
      fi
      ;;
    *) PLATFORM="unknown" ;;
  esac
}

detect_ruby() {
  local c
  if [ "$PLATFORM" = "macos" ]; then
    for c in /opt/homebrew/bin/ruby /opt/homebrew/opt/ruby/bin/ruby /usr/local/bin/ruby; do
      if [ -x "$c" ]; then RUBY_BIN="$c"; return; fi
    done
  fi
  RUBY_BIN="$(command -v ruby || true)"
}

# Make every subprocess use the selected Ruby, not /usr/bin/ruby.
if [ -n "${RUBY_BIN:-}" ]; then
  RUBY_BIN_DIR="$(cd "$(dirname "$RUBY_BIN")" && pwd)"
  case ":$PATH:" in
    *":$RUBY_BIN_DIR:"*) ;;
    *) PATH="$RUBY_BIN_DIR:$PATH"; export PATH ;;
  esac
fi

bundle_cmd() {
  if [ -z "${RUBY_BIN:-}" ]; then return 127; fi
  "$RUBY_BIN" -S bundle "$@"
}

detect_platform
detect_ruby
SQLITE_BIN="$(command -v sqlite3 || true)"

if [ -z "${RUBY_BIN:-}" ]; then
  echo "error: ruby not found" >&2
  return 1 2>/dev/null || exit 1
fi

RUBY_VERSION_NOW="$("$RUBY_BIN" -e 'print RUBY_VERSION' 2>/dev/null || true)"
RUBY_MAJOR="${RUBY_VERSION_NOW%%.*}"
if [ -z "$RUBY_MAJOR" ] || [ "$RUBY_MAJOR" -lt 3 ]; then
  echo "error: Ruby >= 3.1 required, found '${RUBY_VERSION_NOW:-none}' at $RUBY_BIN" >&2
  return 1 2>/dev/null || exit 1
fi
