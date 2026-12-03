#!/usr/bin/env bash
# Dotfiles installer — checks required packages, then runs <module>_install.
#
# Usage:
#   ./install.sh git zsh nvim tmux pi
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info() { printf '\033[1;36m==>\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m  OK\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m  !\033[0m %s\n' "$*" >&2; }
die()  { printf '\033[1;31m  ✘\033[0m %s\n' "$*" >&2; exit 1; }

has() { command -v "$1" >/dev/null 2>&1; }

symlink() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" || -L "$dst" ]]; then
    if [[ "$(readlink "$dst" 2>/dev/null)" == "$src" ]]; then
      ok "already linked: $dst"
      return 0
    fi
    local bak="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dst" "$bak"
    warn "backed up $dst -> $bak"
  fi
  ln -s "$src" "$dst"
  ok "linked $dst -> $src"
}

detect_pkg_cmd() {
sudo_p=""
  [[ "${EUID:-$(id -u)}" -eq 0 ]] || sudo_p="sudo "
  if [[ -n "${TERMUX_VERSION:-}" || "$(uname -o 2>/dev/null)" == "Android" ]]; then
    PKG_CMD="pkg install -y"
  elif [[ "$(uname -s)" == "Darwin" ]]; then
    [[ "$(uname -m)" == "arm64" ]] || die "macOS amd64 not supported — arm64 only"
    PKG_CMD="brew install"
  elif [[ "$(uname -s)" == "Linux" ]]; then
    if   has apt-get; then PKG_CMD="${sudo_p}apt-get install -y"
    elif has dnf;     then PKG_CMD="${sudo_p}dnf install -y"
    elif has apk;     then PKG_CMD="${sudo_p}apk add"
    else die "unsupported Linux distro (need apt, dnf, or apk)"; fi
  else
    die "unsupported OS: $(uname -s)"
  fi
}

available_modules() {
  for d in "$DOTFILES_DIR"/modules/*/; do
    basename "$d"
  done
}

if [[ $# -eq 0 ]]; then
  echo "usage: ./install.sh [module ...]"
  echo "modules: $(available_modules | tr '\n' ' ')"
  exit 0
fi

detect_pkg_cmd

# Source requested modules and collect missing packages.
missing=()
for m in "$@"; do
  script="$DOTFILES_DIR/modules/$m/install.sh"
  [[ -f "$script" ]] || die "unknown module: $m (available: $(available_modules | tr '\n' ' '))"
  # shellcheck source=/dev/null
  source "$script"

  deps_var="${m}_deps[@]"
  for dep in "${!deps_var}"; do
    cmd="${dep%%:*}"
    pkg="${dep##*:}"
    if ! has "$cmd" && [[ " ${missing[*]} " != *" $pkg "* ]]; then
      missing+=("$pkg")
    fi
  done
done

if [[ ${#missing[@]} -gt 0 ]]; then
  warn "missing packages: ${missing[*]}"
  echo "install with:"
  echo "  $PKG_CMD ${missing[*]}"
  exit 1
fi

for m in "$@"; do
  info "module: $m"
  "${m}_install"
done

ok "done"
