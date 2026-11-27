# Setup (macOS / Kali / CachyOS-Arch)

- Ruby >= 3.1. No exact version pin, no version manager required.
- macOS uses Homebrew Ruby first; Linux uses `ruby` from PATH.
- All scripts resolve tools via `scripts/platform.sh`.

## macOS (Homebrew)
- `brew install ruby sqlite openssl argon2 libpcap pkg-config`
- Ruby: `/opt/homebrew/bin/ruby`
- Bundler: `./scripts/bundle.sh install`

## Kali / Debian
- `sudo apt update && sudo apt install -y ruby-full build-essential libsqlite3-dev libargon2-dev libpcap-dev sqlite3 pkg-config`
- Bundler: `./scripts/bundle.sh install`

## CachyOS / Arch
- `sudo pacman -S --needed ruby base-devel sqlite argon2 libpcap pkgconf`
- Bundler: `./scripts/bundle.sh install`

## Shortcuts
- `./scripts/setup.sh` prints what is needed.
- `./scripts/setup.sh --install` installs packages (sudo on Linux).
- `./scripts/ruby.sh -v` prints the selected Ruby.
- `./scripts/bundle.sh install` installs gems with that Ruby.
- `./scripts/sqlite.sh init` creates `data/sentinel.sqlite3`.
- `./scripts/sorbet.sh` typechecks the multi-dir project.
- `./scripts/check.sh` runs syntax + types + lint + specs.

## Optional native packet capture
- Default install avoids `pcaprub` so base setup works everywhere.
- On a lab box with libpcap headers: `WITH_PCAP=1 ./scripts/bundle.sh install`.
- Keep traffic tests on localhost, own machines or authorized lab only.

## VSCodium / Sorbet LSP
- User settings use global `srb tc --lsp --disable-watchman`.
- Project input dirs live in `sorbet/config` (`src`, `lib`, `bin`).
- Sticky config: run `>Sorbet: Configure` once and select the global srb profile.
