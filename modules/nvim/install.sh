nvim_deps=(nvim:neovim git rg:ripgrep)

nvim_install() {
  symlink "$DOTFILES_DIR/modules/nvim/configs" "$HOME/.config/nvim"
}
