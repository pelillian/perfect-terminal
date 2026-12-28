#!/usr/bin/env bash
# macOS setup: shared config, Kakoune config, zsh and system preferences.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/setup_common.sh"

setup_shared
link_file kakrc ~/.config/kak/kakrc
link_file .zshrc ~/.zshrc

# KEEP_ZSHRC stops the installer from replacing the .zshrc linked above.
if [[ ! -d ~/.oh-my-zsh ]]; then
  installer="$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$installer"
fi

# vi keys and Ctrl-R search in libedit programs
ensure_line 'bind -v' ~/.editrc
ensure_line 'bind ^R em-inc-search-prev' ~/.editrc

brew install editorconfig

defaults write NSGlobalDomain KeyRepeat -int 1
defaults write com.apple.finder AppleShowAllFiles -bool true
