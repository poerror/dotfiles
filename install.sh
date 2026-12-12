#!/usr/bin/env zsh
# Links the dotfiles from this repo into $HOME. An existing file that is not already a link gets moved to <name>.bak first.
set -euo pipefail
DOT="${0:A:h}"

link() {
  local src="$DOT/$1" dst="$HOME/$2"
  mkdir -p "${dst:h}"
  if [[ -e "$dst" && ! -L "$dst" ]]; then mv "$dst" "$dst.bak"; echo "backup: $dst.bak"; fi
  ln -sfn "$src" "$dst" && echo "link: $dst -> $src"
}

link zsh/.zshrc            .zshrc
link zsh/.zprofile         .zprofile
link git/gitconfig         .gitconfig
link git/ignore            .config/git/ignore
link ssh/config            .ssh/config
link claude/CLAUDE.md      .claude/CLAUDE.md
link claude/settings.json  .claude/settings.json
chmod 600 "$DOT/ssh/config"

if [[ "${1:-}" == "--brew" ]]; then
  brew bundle --file="$DOT/Brewfile"
fi
