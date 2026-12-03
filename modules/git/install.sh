git_deps=(git curl perl tar)

BAT_VERSION="v0.26.1"

git_install() {
  symlink "$DOTFILES_DIR/modules/git/configs/.gitconfig" "$HOME/.gitconfig"

  mkdir -p "$HOME/.local/bin"

  info "downloading diff-so-fancy"
  curl -fsSL "https://github.com/so-fancy/diff-so-fancy/releases/latest/download/diff-so-fancy" \
    -o "$HOME/.local/bin/diff-so-fancy"
  chmod +x "$HOME/.local/bin/diff-so-fancy"

  local arch os
  os="$(uname -s)"
  case "$(uname -m):$os" in
    x86_64:Linux|amd64:Linux)   arch="x86_64-unknown-linux-musl" ;;
    aarch64:Linux|arm64:Linux)  arch="aarch64-unknown-linux-musl" ;;
    arm64:Darwin)               arch="aarch64-apple-darwin" ;;
    *) die "bat: unsupported target $(uname -m)/$os" ;;
  esac
  local name="bat-${BAT_VERSION}-${arch}"
  local tmp
  tmp="$(mktemp -d)"
  info "downloading $name"
  curl -fsSL "https://github.com/sharkdp/bat/releases/download/${BAT_VERSION}/${name}.tar.gz" \
    | tar -xz -C "$tmp"
  cp "$tmp/$name/bat" "$HOME/.local/bin/bat"
  chmod 0755 "$HOME/.local/bin/bat"
  rm -rf "$tmp"
}
