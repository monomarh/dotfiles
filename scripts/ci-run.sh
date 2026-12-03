#!/usr/bin/env bash
# Runs inside the target environment: checks deps, installs them via the
# command suggested by install.sh, runs the modules, then verifies.
set -uo pipefail

MODULES=(git zsh nvim tmux pi)

out="$(./install.sh "${MODULES[@]}" 2>&1)"
echo "$out"

if printf '%s\n' "$out" | grep -q 'missing packages'; then
  cmd="$(printf '%s\n' "$out" | tail -n1 | sed 's/^  //')"
  echo "==> running suggested command: $cmd"
  eval "$cmd"
fi

./install.sh "${MODULES[@]}"

echo "==> verifying"
set -e
test -L "$HOME/.gitconfig"
test -x "$HOME/.local/bin/bat"
test -x "$HOME/.local/bin/diff-so-fancy"
"$HOME/.local/bin/bat" --version
test -d "$HOME/.oh-my-zsh"
test -d modules/zsh/plugins/zsh-autosuggestions/.git
test -d modules/zsh/plugins/zsh-syntax-highlighting/.git
test -L "$HOME/.zshrc"
test -L "$HOME/.zsh_aliases"
test -L "$HOME/.zsh_functions"
test -L "$HOME/.tmux.conf"
test -L "$HOME/.config/nvim"
test -f "$HOME/.config/nvim/init.lua"
command -v pi
test -L "$HOME/.pi/agent/AGENTS.md"

echo "==> all checks passed"
