#!/usr/bin/env bash
set -euo pipefail

REPO_DEFAULT="cyberxz2077/agent-brain-kit"
REPO="${AI_BRAIN_REPO:-$REPO_DEFAULT}"
BRANCH="${AI_BRAIN_BRANCH:-main}"
TARGET="${AI_BRAIN_TARGET:-$HOME/Codex}"

if [[ -d "$(dirname "$0")/templates/Codex" ]]; then
  if command -v python3 >/dev/null 2>&1; then
    exec python3 "$(dirname "$0")/python/agent_memory_bootstrap/cli.py" --target "$TARGET" "$@"
  fi
  exec node "$(dirname "$0")/node/bin/ai-brain-init.js" --target "$TARGET" "$@"
fi

TMPDIR="$(mktemp -d)"
ARCHIVE="$TMPDIR/repo.tar.gz"

cleanup() {
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

curl -fsSL "https://github.com/${REPO}/archive/refs/heads/${BRANCH}.tar.gz" -o "$ARCHIVE"
tar -xzf "$ARCHIVE" -C "$TMPDIR"
REPO_DIR="$(find "$TMPDIR" -mindepth 1 -maxdepth 1 -type d | head -n 1)"

if command -v python3 >/dev/null 2>&1; then
  exec python3 "$REPO_DIR/python/agent_memory_bootstrap/cli.py" --target "$TARGET" "$@"
fi

exec node "$REPO_DIR/node/bin/ai-brain-init.js" --target "$TARGET" "$@"
