if [[ -n "${TERMUX_VERSION:-}" || "$(uname -o 2>/dev/null)" == "Android" ]]; then
  pi_deps=(node:nodejs)
elif [[ "$(uname -s)" == "Darwin" ]]; then
  pi_deps=(node)
else
  pi_deps=(node:nodejs npm)
fi

pi_install() {
  if ! has pi; then
    info "installing @earendil-works/pi-coding-agent"
    if ! npm install -g @earendil-works/pi-coding-agent; then
      has sudo || die "npm install -g failed and sudo unavailable — fix npm prefix or run as root"
      sudo npm install -g @earendil-works/pi-coding-agent
    fi
  fi

  symlink "$DOTFILES_DIR/modules/pi/configs/AGENTS.md" "$HOME/.pi/agent/AGENTS.md"
}
