# Working in this repo

**This repo is public** (operator, 2026-12-21): the base for a Claude Code setup and cloud
environments. No private information or setup goes here.

- Never add: names, email addresses, account or org IDs, hostnames, tailnet names, IPs,
  internal repo names, paths from someone's machine, tokens, or anything copied from a
  private repo. Write it generically, or put it in the private repo that builds on this one.
- Run `bin/check-public` before pushing; CI runs it and gitleaks on every PR and push. Don't
  silence a hit with `public-ok` unless it's truly generic.
- `environments/setup.sh` must stay idempotent, non-interactive and secret-free; pin versions.
  Test each change by running it (`bash environments/setup.sh <tool>`) and with `shellcheck`.
- Work on a branch and open a PR.
