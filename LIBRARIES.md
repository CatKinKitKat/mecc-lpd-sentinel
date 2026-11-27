# Libraries (Python -> Ruby)

| Requirement | Python (original) | Ruby (chosen) | Gem |
|---|---|---|---|
| CLI | argparse / click | Thor + TTY | `thor`, `tty-prompt`, `tty-table` |
| SQLite | sqlite3 | Sequel + sqlite3 | `sequel`, `sqlite3` |
| Symmetric/asymmetric crypto | cryptography | OpenSSL stdlib | built-in (`openssl`) |
| Password hashing | argon2/bcrypt | Argon2 | `argon2` |
| 2FA | pyotp | ROTP | `rotp` |
| TCP sockets / threads | socket, threading | Socket + Thread | stdlib |
| Packet crafting / capture | scapy, libpcap | PacketFu, pcaprub (opt-in group) | `packetfu`, `pcaprub` |
| PDF reports | reportlab | Prawn | `prawn` |
| Charts/statistics | matplotlib | ChunkyPNG (simple plots) | `chunky_png` |
| GeoIP | GeoIP / geoip2 | MaxMind DB reader | `maxminddb` |
| Log parsing / regex | re | Regexp + CSV | stdlib (`csv`) |
| Syslog receiver | syslog server | syslog protocol / UDP socket | stdlib (`socket`) |
| Logging | logging | Logger | stdlib (`logger`) |
| Tests | pytest | RSpec | `rspec` |
| Lint | flake8/black | RuboCop | `rubocop` |
| Static types | mypy/pyright | Sorbet + Tapioca | `sorbet`, `tapioca` |
| Documentation | pdoc/sphinx | YARD | `yard` |

Notes:
- Keep network tests on `localhost`, own machines, or authorized lab only.
- No real secrets, private keys or personal data in the repo.
- `pcaprub` is opt-in via `WITH_PCAP=1`; base install stays cross-platform.
- YARD is in the `docs` area of the Gemfile for code documentation.
