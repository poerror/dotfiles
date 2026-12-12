# dotfiles

Lean setup for macOS (Apple Silicon): zsh without a framework, starship, fzf, zoxide, zsh-autosuggestions and zsh-syntax-highlighting, Homebrew, OrbStack for Docker, Zed as the main editor and VS Code as a backup for Dev Containers.

## Install on a new Mac

1. Install Homebrew and clone this repo to `~/dotfiles`.
2. Run `./install.sh --brew` to link the configs into `$HOME` and install everything from the `Brewfile`.

Any existing file that is not already a link is first moved aside as `<name>.bak`.

## Update the Brewfile

Run `brew bundle dump --file=~/dotfiles/Brewfile --force` and commit the change.

## What lives where

| Repo | Linked to |
|------|-----------|
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/.zprofile` | `~/.zprofile` |
| `git/gitconfig` | `~/.gitconfig` |
| `git/ignore` | `~/.config/git/ignore` |
| `ssh/config` | `~/.ssh/config` |
| `claude/CLAUDE.md` | `~/.claude/CLAUDE.md` |
| `claude/settings.json` | `~/.claude/settings.json` |

Private SSH keys and other secrets never go into this repo, and `.gitignore` blocks the common ones.
