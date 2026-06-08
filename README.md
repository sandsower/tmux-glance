# tmux-glance

`tmux-glance` is a tiny CLI for annotating the current tmux window name with a compact state marker.

It is intentionally small: it does not manage sessions, windows, worktrees, panes, agents, or workflow state. It only renames the current tmux window so your tmux tab bar is easier to scan at a glance.

## Install

```sh
git clone git@github.com:sandsower/tmux-glance.git
cd tmux-glance
./install.sh
```

By default, `install.sh` symlinks `bin/tmux-glance` into `~/.local/bin`.

Override the install directory with `BIN_DIR`:

```sh
BIN_DIR=/usr/local/bin ./install.sh
```

Make sure the chosen bin directory is on your `PATH`.

## Usage

```sh
tmux-glance working
tmux-glance waiting
tmux-glance blocked
tmux-glance verify
tmux-glance review
tmux-glance done
tmux-glance idle
tmux-glance clear
```

Default markers:

| State | Marker |
| --- | --- |
| `working` | 🛠 |
| `waiting` | ⏳ |
| `blocked` | ⛔ |
| `verify` | 🧪 |
| `review` | 👀 |
| `done` | ✅ |
| `idle` | 💤 |

Example tmux window names:

```txt
fut-154
🛠 fut-154
⛔ fut-154
👀 fut-154
✅ fut-154
```

Re-running a state replaces any previous known marker instead of stacking markers. `clear` removes a known marker and leaves the base window name unchanged.

## Alias

Optional shell alias:

```sh
alias tg='tmux-glance'
```

## Test

```sh
./tests/run.sh
```

The test suite uses a temporary tmux session.

## License

MIT
