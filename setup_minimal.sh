#!/usr/bin/env bash
# Minimal Debian/Ubuntu setup: shared config and Helix config.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/setup_common.sh"

setup_shared
link_file helix.config.toml ~/.config/helix/config.toml
setup_system_inputrc

sudo apt-get update
sudo apt-get install -y htop tree tmux
