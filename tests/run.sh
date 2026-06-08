#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BIN="$ROOT/bin/tmux-glance"
SESSION="tmux-glance-test-$$"
CHANNEL="tmux-glance-test-$$"
COUNT=0

fail() {
  printf 'not ok - %s\n' "$1" >&2
  exit 1
}

assert_eq() {
  local expected="$1"
  local actual="$2"
  local label="$3"
  if [[ "$expected" != "$actual" ]]; then
    printf 'not ok - %s\nexpected: %s\nactual:   %s\n' "$label" "$expected" "$actual" >&2
    exit 1
  fi
  printf 'ok - %s\n' "$label"
}

shell_quote() {
  printf '%q' "$1"
}

run_in_tmux() {
  COUNT=$((COUNT + 1))
  local done_channel="$CHANNEL-$COUNT"
  local cmd
  cmd="$(shell_quote "$BIN") $*; tmux wait-for -S $(shell_quote "$done_channel")"
  tmux send-keys -t "$SESSION:1.0" "$cmd" C-m
  tmux wait-for "$done_channel"
}

cleanup() {
  tmux kill-session -t "$SESSION" >/dev/null 2>&1 || true
}
trap cleanup EXIT

chmod +x "$BIN"

if env -u TMUX "$BIN" working >/tmp/tmux-glance-outside.out 2>/tmp/tmux-glance-outside.err; then
  fail "outside tmux should fail"
fi
if ! grep -q 'not inside tmux' /tmp/tmux-glance-outside.err; then
  fail "outside tmux failure should explain the problem"
fi
printf 'ok - outside tmux fails clearly\n'

tmux new-session -d -s "$SESSION" -n "fut-154" "${SHELL:-/bin/sh}"

run_in_tmux working
assert_eq "🛠 fut-154" "$(tmux display-message -p -t "$SESSION:1" '#W')" "working prefixes marker"

run_in_tmux blocked
assert_eq "⛔ fut-154" "$(tmux display-message -p -t "$SESSION:1" '#W')" "blocked replaces previous marker"

run_in_tmux clear
assert_eq "fut-154" "$(tmux display-message -p -t "$SESSION:1" '#W')" "clear removes marker"

run_in_tmux idle
assert_eq "💤 fut-154" "$(tmux display-message -p -t "$SESSION:1" '#W')" "idle prefixes marker"

printf 'all tmux-glance tests passed\n'
