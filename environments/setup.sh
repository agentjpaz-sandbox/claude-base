#!/usr/bin/env bash
# Install tools into a Claude Code cloud environment (or any Debian/Ubuntu box).
# Idempotent; run as root. Pick tools by name:
#
#   curl -fsSL https://raw.githubusercontent.com/agentjpaz-sandbox/claude-base/main/environments/setup.sh \
#     | bash -s -- tofu shellcheck
#
# Tools: tofu (OpenTofu), shellcheck. Versions are pinned below; bump them in a PR.
set -euo pipefail

TOFU_VERSION=1.11.2

log() { printf 'claude-base setup: %s\n' "$*" >&2; }
have() { command -v "$1" >/dev/null 2>&1; }

arch() {
  case "$(uname -m)" in
    x86_64) echo amd64 ;;
    aarch64 | arm64) echo arm64 ;;
    *) log "unsupported arch $(uname -m)"; exit 1 ;;
  esac
}

install_tofu() {
  if have tofu && grep -q "v$TOFU_VERSION" <<<"$(tofu version)"; then log "tofu $TOFU_VERSION present"; return; fi
  local tmp; tmp=$(mktemp -d)
  curl -fsSLo "$tmp/tofu.zip" \
    "https://github.com/opentofu/opentofu/releases/download/v$TOFU_VERSION/tofu_${TOFU_VERSION}_linux_$(arch).zip"
  unzip -oq "$tmp/tofu.zip" tofu -d /usr/local/bin
  rm -rf "$tmp"
  log "installed $(tofu version | head -1)"
}

install_shellcheck() {
  if have shellcheck; then log "shellcheck present"; return; fi
  if apt-get install -y -qq shellcheck >/dev/null 2>&1; then :
  else pip install -q shellcheck-py; fi
  log "installed shellcheck $(shellcheck --version | sed -n 's/^version: //p')"
}

[ $# -gt 0 ] || { log "name at least one tool: tofu shellcheck"; exit 1; }
for t in "$@"; do
  case "$t" in
    tofu) install_tofu ;;
    shellcheck) install_shellcheck ;;
    *) log "unknown tool: $t"; exit 1 ;;
  esac
done
