# Dotfiles

Personal dotfiles. Pure Bash, one folder per module.

## Install

```bash
git clone https://github.com/monomarh/dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh git zsh nvim tmux pi
```

Invoke it through `bash` (`bash install.sh ...`) on hosts without
`/usr/bin/env`, e.g. Termux, where the `#!/usr/bin/env bash` shebang cannot
resolve.

The script checks required packages first. If anything is missing, it prints the install command for your platform and exits without touching configs.

## Supported platforms

| Platform | Suggested command |
|----------|-------------------|
| Termux (Android) | `pkg install -y ...` |
| macOS (arm64) | `brew install ...` |
| Debian / Ubuntu | `sudo apt-get install -y ...` |
| Fedora / RHEL | `sudo dnf install -y ...` |
| Alpine | `sudo apk add ...` |

## Modules

| Module | Required packages | What `<module>_install` does |
|--------|-------------------|------------------------------|
| `git` | git, curl, perl, tar | symlinks `.gitconfig`, downloads `bat` + `diff-so-fancy` from GitHub releases |
| `zsh` | zsh, git, curl, fzf, ripgrep | installs oh-my-zsh, clones plugins, symlinks `.zshrc`/`.zsh_aliases`/`.zsh_functions`, sets default shell |
| `tmux` | tmux | symlinks `.tmux.conf` |
| `nvim` | neovim, git, ripgrep | symlinks `~/.config/nvim` |
| `pi` | nodejs, npm | installs `@earendil-works/pi-coding-agent`, symlinks `~/.pi/agent/AGENTS.md` |

## Extending

Add `modules/<name>/install.sh` with `<name>_deps` and `<name>_install`:

```bash
# modules/foo/install.sh
foo_deps=(foo bar:bar-pkg)   # cmd or cmd:package-name

foo_install() {
  symlink "$DOTFILES_DIR/modules/foo/configs/.foorc" "$HOME/.foorc"
}
```
