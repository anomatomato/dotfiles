#!/usr/bin/env bash
# One-time restructure: "repo mirrors ~" -> "one stow package per program".
# Run from the repo root (e.g. ~/dotfiles). Nothing is committed automatically;
# if you don't like the result:  git reset --hard && git clean -fd
set -euo pipefail
cd "$(dirname "$0")"

# --- safety checks ---------------------------------------------------------
if [[ -n "$(git status --porcelain)" ]]; then
  echo "Working tree not clean - commit or stash first." >&2
  exit 1
fi

# --- 1. remove the old symlinks (the old layout was stowed with `stow .`) --
stow -D -t "$HOME" .

# --- helper: mv <package> <path-relative-to-home> --------------------------
mvpkg() {
  local pkg="$1" path="$2"
  mkdir -p "$pkg/$(dirname "$path")"
  git mv "$path" "$pkg/$path"
}

# --- 2. shell / CLI (laptop + server) --------------------------------------
mvpkg zsh .zshrc
mvpkg p10k .p10k.zsh
mvpkg git .gitconfig
mvpkg tmux .config/tmux
mvpkg lazy-tmux .config/lazy-tmux
mvpkg mise .config/mise
mvpkg nvim .config/nvim
mvpkg yazi .config/yazi
mvpkg just .config/just
mvpkg topgrade .config/topgrade.d
mvpkg ptpython .config/ptpython

# --- 3. AI / coding agents --------------------------------------------------
mvpkg opencode .config/opencode
mvpkg cortexkit .config/cortexkit
# the backup file does not belong in the repo
git rm -qf cortexkit/.config/cortexkit/magic-context.jsonc.pre-per-harness.bak

# --- 4. desktop only (laptop) ----------------------------------------------
mvpkg ghostty .config/ghostty
mvpkg i3 .config/i3
mvpkg rofi .config/rofi
mvpkg rofi .config/rofimoji.rc
mvpkg pipewire .config/pipewire
mvpkg sioyek .config/sioyek
mvpkg tridactyl .config/tridactyl
mvpkg hints .config/hints

# --- 5. scripts in ~/.local/bin --------------------------------------------
mvpkg bin .local/bin/fzf-git.sh # useful everywhere
mvpkg bin-desktop .local/bin/extend_screen
mvpkg bin-desktop .local/bin/ipad-max.sh
mvpkg bin-desktop .local/bin/rofi-bluetooth

# --- 6. root-level stow ignore no longer needed -----------------------------
# (only the packages you name get linked; README etc. in the root are never stowed)
echo "--- old .stow-local-ignore (removed) ---"
cat .stow-local-ignore
git rm -qf .stow-local-ignore

# --- 7. leftovers check ------------------------------------------------------
rmdir .config/* .config .local/bin .local 2>/dev/null || true
echo
echo "Anything left outside packages (should only be README.md, scripts):"
git ls-files | grep -v '/' || true
echo
echo "Done. Next: ./install.sh laptop   then check, then git commit."
