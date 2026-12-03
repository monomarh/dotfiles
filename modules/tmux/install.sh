tmux_deps=(tmux)

tmux_install() {
  symlink "$DOTFILES_DIR/modules/tmux/configs/.tmux.conf" "$HOME/.tmux.conf"
}
