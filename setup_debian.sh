#!/usr/bin/env bash
# Debian setup: shared config, Kakoune and Eternal Terminal.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/setup_common.sh"

setup_shared
link_file kakrc ~/.config/kak/kakrc
setup_system_inputrc

sudo apt-get update
sudo apt-get install -y ca-certificates curl htop kakoune tmux tree

# Eternal Terminal
codename="$(. /etc/os-release && echo "$VERSION_CODENAME")"
keyring=/etc/apt/keyrings/et.gpg
sudo install -d -m 755 /etc/apt/keyrings
curl -fsSL https://mistertea.github.io/debian-et/et.gpg | sudo tee "$keyring" >/dev/null
echo "deb [signed-by=$keyring] https://mistertea.github.io/debian-et/debian-source/ $codename main" |
  sudo tee /etc/apt/sources.list.d/et.list >/dev/null
sudo apt-get update
sudo apt-get install -y et
