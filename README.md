# dotfiles

Lean setup for macOS (Apple Silicon): zsh without a framework, starship, fzf, zoxide, zsh-autosuggestions and zsh-syntax-highlighting, Homebrew, OrbStack for Docker, Zed as the main editor and VS Code as a backup for Dev Containers.

## Install on a new Mac

1. Install Homebrew and clone this repo to `~/Documents/develop/dotfiles`.
2. Run `./install.sh --brew` to link the configs into `$HOME` and install everything from the `Brewfile`.

Any existing file that is not already a link is first moved aside as `<name>.bak`.

## macOS defaults

`macos/defaults.sh` sets a few developer-friendly system defaults: no autocorrect or automatic capitalization, hidden files and all file extensions shown in Finder, new Finder windows opening the home folder, no `.DS_Store` files on network and USB volumes, and screenshots saved to `~/Screenshots`. Run it on its own or with `./install.sh --macos`. It needs no sudo, and the text settings take full effect after logging out and back in.

## Touch ID for sudo

`macos/touchid-sudo.sh` enables Touch ID for `sudo` by creating `/etc/pam.d/sudo_local` from the system template, using only the built-in `pam_tid.so` module. That file survives macOS updates. When Touch ID is not available, for example with the lid closed on an external monitor or over SSH, `sudo` asks for the password as before. Run it on its own or with `./install.sh --touchid`; it asks for your password once to write the file.

## Update the Brewfile

Run `brew bundle dump --file=~/Documents/develop/dotfiles/Brewfile --force` and commit the change.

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
