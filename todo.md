# TODO - mecc-lpd-sentinel

Ruby CLI, modular, minimal functionality first. Iterate until it is a tool, not a pile of scripts.

## Fase 0 - base operacional
- [x] Repo, `.gitignore`, README, Gemfile, directory structure
- [x] Cross-platform setup: macOS/Homebrew, Kali/Debian, CachyOS/Arch
- [ ] `bin/sentinel` + root Thor command
- [ ] Config, logging, SQLite connection
- [ ] Migrations/tables: scans, logs, passwords, messages, honeypot
- [ ] RSpec + RuboCop
- [ ] First working commit
- Exit: `sentinel version` works and DB is created automatically.

## Fase 1 - cobertura minima
- [ ] TCP scanner: target, port range, timeout, open/closed, SQLite
- [ ] Log analysis: SSH + HTTP parsers, IP/timestamp/type, country, CSV
- [ ] HTTP honeypot: fake login, log IP/time/path/credentials, high lab port
- [ ] Password manager: CRUD, symmetric key wrapped by asymmetric key, master password + TOTP
- [ ] Secure messages: TCP client/server, encrypted send, server-only archive, decrypt with key
- [ ] Controlled traffic: UDP + SYN demos, allowlist, duration cap, explicit confirmation, lab targets only
- [ ] Reports: simple PDF + CSV exports
- Exit: each requirement has a command, a test and its own commit.

## Fase 2 - apresentavel
- [ ] Scanner: multiple targets, TCP/UDP, concurrency, export
- [ ] Logs: filters, stats, parse errors, better GeoIP
- [ ] Honeypot: more simulated interactions, validation, structured logs
- [ ] Passwords: search, inactivity lock, encrypted backup
- [ ] Messages: multi-user, listing, download, authorized removal
- [ ] PDF: charts, period, recommendations
- [ ] Tests for invalid input, failures, malformed files

## Fase 3 - valorizadas
- [ ] Syslog reception/import
- [ ] Encrypted message backup/export
- [ ] Honeypot alerts
- [ ] Access/operation audit
- [ ] Technical docs and academic report

## Ordem de batalha
- Dia 1-2: fundacao, Git, DB, CLI
- Dia 3-4: scanner TCP minimo
- Dia 5-6: parsers SSH/HTTP e CSV
- Dia 7-8: honeypot HTTP
- Dia 9-11: password manager e 2FA
- Dia 12-14: mensagens cifradas
- Dia 15: trafego controlado de laboratorio
- Dia 16-17: PDF e integracao
- Dia 18+: iteracao 2

## Regras
- Um requisito minimo de cada vez.
- Teste manual + automatico + commit antes de avancar.
- Commits pequenos: `feat(scanner): add TCP connect scan`.
- Decisoes tecnicas no relatorio.
- IA declarada no relatorio; prompts no Apendice A.
- Segredos reais, chaves privadas e dados pessoais: nunca no repo.
- Rede apenas em localhost, maquinas proprias ou laboratorio autorizado.

## Demonstracao final
1. Scanner identifica servicos locais
2. Honeypot recebe tentativas controladas
3. Analisador processa logs
4. SQLite guarda eventos
5. CSV e PDF apresentam resultados
6. Password manager e mensagens demonstram cifragem e 2FA
