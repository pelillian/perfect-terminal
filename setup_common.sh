#!/usr/bin/env bash
# Shared helpers, sourced by the other setup scripts. Does nothing on its own.
# Everything here is safe to run more than once.

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Move an existing file out of the way, without overwriting an older backup.
backup() {
  local old="$1.old"
  [[ -e "$old" || -L "$old" ]] && old="$1.old.$(date +%Y%m%d%H%M%S)"
  mv "$1" "$old"
  echo "Moved $1 to $old"
}

# link_file REPO_FILE TARGET
link_file() {
  local src="$REPO/$1" dest="$2"
  [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]] && return 0
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" || -L "$dest" ]]; then backup "$dest"; fi
  ln -s "$src" "$dest"
}

# copy_file REPO_FILE TARGET
copy_file() {
  local src="$REPO/$1" dest="$2"
  cmp -s "$src" "$dest" && return 0
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" || -L "$dest" ]]; then backup "$dest"; fi
  cp "$src" "$dest"
}

# ensure_line LINE FILE
ensure_line() {
  grep -qxF -- "$1" "$2" 2>/dev/null || printf '%s\n' "$1" >> "$2"
}

# Config used on every machine.
setup_shared() {
  link_file .tmux.conf ~/.tmux.conf
  link_file .inputrc ~/.inputrc
  link_file pi-settings.json ~/.pi/agent/settings.json
  link_file bin/pi-git ~/.pi/agent/bin/git

  # zellij rewrites its config in place on auto-migration, so COPY (don't
  # symlink) to keep the repo files clean.
  copy_file zellij.config.kdl ~/.config/zellij/config.kdl
  copy_file zellij.layout.kdl ~/.config/zellij/layouts/compact-top.kdl

  # append.bashrc is only added once; later changes to it are not re-applied.
  grep -qxF '# append.bashrc' ~/.bashrc 2>/dev/null ||
    cat "$REPO/append.bashrc" >> ~/.bashrc
}

# Case-insensitive completion for every user on a Linux machine.
setup_system_inputrc() {
  local line='set completion-ignore-case On'
  grep -qxF "$line" /etc/inputrc 2>/dev/null ||
    echo "$line" | sudo tee -a /etc/inputrc >/dev/null
}
