zsh_deps=(zsh git curl fzf rg:ripgrep)

zsh_install() {
  if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    info "installing oh-my-zsh"
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
      sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  fi

  local plugins_dir="$DOTFILES_DIR/modules/zsh/plugins"
  mkdir -p "$plugins_dir"
  for repo in zsh-users/zsh-autosuggestions zsh-users/zsh-syntax-highlighting; do
    local dst="$plugins_dir/${repo#*/}"
    [[ -d "$dst/.git" ]] || git clone --depth 1 "https://github.com/${repo}.git" "$dst"
  done

  local cfg="$DOTFILES_DIR/modules/zsh/configs"
  symlink "$cfg/.zshrc" "$HOME/.zshrc"
  symlink "$cfg/.zsh_aliases" "$HOME/.zsh_aliases"
  symlink "$cfg/.zsh_functions" "$HOME/.zsh_functions"

  local zsh_bin
  zsh_bin="$(command -v zsh)"
  if [[ "${SHELL:-}" != "$zsh_bin" ]]; then
    chsh -s "$zsh_bin" || warn "chsh failed — run manually: chsh -s $zsh_bin"
  fi
}
