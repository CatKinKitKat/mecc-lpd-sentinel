source "https://rubygems.org"

# Ruby >= 3.1 is enforced by scripts/platform.sh, not pinned here,
# so the lockfile stays usable across macOS, Kali and Arch.

# CLI
gem "thor"
gem "tty-prompt"
gem "tty-table"

# Persistence
gem "sequel"
gem "sqlite3"

# Crypto / 2FA
gem "argon2"
gem "rotp"

# Reports
gem "prawn"
gem "chunky_png"
gem "maxminddb"

# Quality / types
gem "rspec"
gem "rubocop"
gem "sorbet"
gem "tapioca"

# Docs
gem "yard"

# Native packet capture: opt in only on a lab box with libpcap headers.
# WITH_PCAP=1 ./scripts/bundle.sh install
if ENV["WITH_PCAP"] == "1"
  gem "packetfu"
  gem "pcaprub"
end
