#!/usr/bin/env bash

# Link the stow packages for one machine profile.

# ./install.sh laptop

# ./install.sh server

# ./install.sh server -n (dry run: only show what would happen)

set -euo pipefail
cd "$(dirname "$0")"

# not used: iris

common=(lig git tmux lazy-tmux nvim yazi just bin)

case "${1:-}" in
laptop)
  pkgs=("${common[@]}" zsh p10k mise tmux-desktop topgrade ptpython opencode cortexkit
    ghostty i3 rofi pipewire sioyek tridactyl hints bin-desktop)
  ;;
server)
  pkgs=("${common[@]}" tmux-server mise-server)
  ;;
*)
  echo "usage: $0 laptop|server [-n]" >&2
  exit 1
  ;;
esac
shift

# --restow: re-link cleanly (also removes links to files you moved/deleted)

stow --restow --target="$HOME" "$@" "${pkgs[@]}"
echo "Linked: ${pkgs[*]}"
