#!/usr/bin/env zsh
# Applies developer-friendly macOS defaults. Safe to run repeatedly; no sudo needed.
# Some changes take effect only after logging out and back in.
set -euo pipefail

# Text: no autocorrect, no automatic capitalization, no period on double space.
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# Finder: show hidden files and all file extensions.
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Finder: new windows open the home folder.
defaults write com.apple.finder NewWindowTarget -string "PfHm"
defaults write com.apple.finder NewWindowTargetPath -string "file://${HOME}/"

# Do not write .DS_Store files on network and USB volumes.
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Screenshots: save to ~/Screenshots.
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"

killall Finder SystemUIServer 2>/dev/null || true
echo "macOS defaults applied. Log out and back in for text settings to take full effect."
