#!/usr/bin/env bash
# Runs inside the target environment: checks deps, installs them via the
# command suggested by install.sh, runs the modules, then verifies.
set -uo pipefail

MODULES=(git zsh nvim tmux pi)

echo "==> dependency check"
if out="$(bash ./install.sh "${MODULES[@]}" 2>&1)"; then
  printf '%s\n' "$out"
elif printf '%s\n' "$out" | grep -q 'missing packages'; then
  printf '%s\n' "$out"
  cmd="$(printf '%s\n' "$out" | tail -n1 | sed 's/^  //')"
  echo "==> running suggested command: $cmd"
  if ! eval "$cmd"; then
    echo "==> dependency install failed" >&2
    exit 1
  fi
else
  printf '%s\n' "$out" >&2
  echo "==> install.sh failed unexpectedly" >&2
  exit 1
fi

echo "==> installing modules"
if ! bash ./install.sh "${MODULES[@]}"; then
  echo "==> module install failed" >&2
  exit 1
fi

echo "==> verifying"
failed=0
check() {
  local desc="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "  ok   $desc"
  else
    echo "  FAIL $desc" >&2
    failed=1
  fi
}

check "gitconfig symlink"   test -L "$HOME/.gitconfig"
check "bat binary"          test -x "$HOME/.local/bin/bat"
check "bat runs"            "$HOME/.local/bin/bat" --version
check "diff-so-fancy binary" test -x "$HOME/.local/bin/diff-so-fancy"
check "oh-my-zsh dir"       test -d "$HOME/.oh-my-zsh"
check "zsh-autosuggestions" test -d modules/zsh/plugins/zsh-autosuggestions/.git
check "zsh-syntax-highlighting" test -d modules/zsh/plugins/zsh-syntax-highlighting/.git
check "zshrc symlink"       test -L "$HOME/.zshrc"
check "zsh_aliases symlink" test -L "$HOME/.zsh_aliases"
check "zsh_functions symlink" test -L "$HOME/.zsh_functions"
check "tmux.conf symlink"   test -L "$HOME/.tmux.conf"
check "nvim config symlink" test -L "$HOME/.config/nvim"
check "nvim init.lua"       test -f "$HOME/.config/nvim/init.lua"
check "pi on PATH"          command -v pi
check "pi AGENTS.md symlink" test -L "$HOME/.pi/agent/AGENTS.md"

if [[ "$failed" -ne 0 ]]; then
  echo "==> some checks failed" >&2
  exit 1
fi

echo "==> all checks passed"
