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

for arg in "$@"; do
  case "$arg" in
    --brew)    brew bundle --file="$DOT/Brewfile" ;;
    --macos)   "$DOT/macos/defaults.sh" ;;
    --touchid) "$DOT/macos/touchid-sudo.sh" ;;
    *)         echo "unknown option: $arg" >&2; exit 1 ;;
  esac
done
