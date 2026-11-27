#!/usr/bin/env bash
# Cross-platform dependency check / install.
#   ./scripts/setup.sh            print what is needed
#   ./scripts/setup.sh --install  install with brew/apt/pacman (needs sudo on Linux)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/platform.sh"

MODE="${1:-check}"
if [ "$MODE" != "check" ] && [ "$MODE" != "--install" ]; then
  echo "usage: $0 [check|--install]" >&2
  exit 2
fi

case "$PLATFORM" in
  macos)
    PKG_CMD="brew install ruby sqlite openssl argon2 libpcap pkg-config"
    ;;
  debian)
    PKG_CMD="sudo apt update && sudo apt install -y ruby-full build-essential libsqlite3-dev libargon2-dev libpcap-dev sqlite3 pkg-config"
    ;;
  arch)
    PKG_CMD="sudo pacman -S --needed ruby base-devel sqlite argon2 libpcap pkgconf"
    ;;
  *)
    echo "error: unsupported platform '$PLATFORM'" >&2
    exit 2
    ;;
esac

echo "platform: $PLATFORM"
echo "ruby:     $RUBY_BIN ($RUBY_VERSION_NOW)"
echo "sqlite3:  ${SQLITE_BIN:-not found}"
echo "packages: $PKG_CMD"

if ! bundle_cmd --version >/dev/null 2>&1; then
  echo "bundler missing; install with:"
  echo "  "$RUBY_BIN" -S gem install bundler"
fi

if [ "$MODE" = "--install" ]; then
  sh -c "$PKG_CMD"
  echo "install step done; re-run ./scripts/setup.sh"
fi
