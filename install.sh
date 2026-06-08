#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$ROOT/bin/tmux-glance"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
DEST="$BIN_DIR/tmux-glance"

if [[ ! -x "$SRC" ]]; then
  chmod +x "$SRC"
fi

mkdir -p "$BIN_DIR"
ln -sfn "$SRC" "$DEST"

printf 'tmux-glance installed: %s -> %s\n' "$DEST" "$SRC"
