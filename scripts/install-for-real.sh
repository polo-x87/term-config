#!/usr/bin/env bash
# install-for-real.sh — copy sandbox files over your real dotfiles.
# Always backs up the destination first with a timestamp. Prompts per tool.
set -euo pipefail
cd "$(dirname "$0")/.."
TS=$(date +%Y%m%d-%H%M%S)

confirm() {
  local prompt="$1"
  read -r -p "$prompt [y/N] " reply
  [[ $reply =~ ^[Yy]$ ]]
}

install_one() {
  local label="$1" src="$2" dst="$3"
  echo ""
  echo "── $label ──"
  if [ ! -f "$src" ]; then
    echo "  sandbox file missing: $src — skipping"
    return
  fi
  echo "  src: $src ($(wc -l < "$src") lines)"
  echo "  dst: $dst"
  if confirm "  install?"; then
    if [ -f "$dst" ]; then
      cp "$dst" "$dst.$TS.bak"
      echo "  backed up: $dst.$TS.bak"
    fi
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "  installed."
  else
    echo "  skipped."
  fi
}

install_one "tmux"  lessons/tmux/practice.tmux.conf "$HOME/.tmux.conf"
install_one "zsh"   lessons/zsh/practice.zshrc      "$HOME/.zshrc"
install_one "git"   lessons/git/practice.gitconfig  "$HOME/.gitconfig"
install_one "nvim"  lessons/nvim/init.lua           "$HOME/.config/nvim/init.lua"
install_one "ghostty" lessons/ghostty/practice-config "$HOME/.config/ghostty/config"

echo ""
echo "── iTerm2 Dynamic Profiles ──"
PROFILE_DIR="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
for p in lessons/iterm2/DynamicProfiles/*.json; do
  [ -f "$p" ] || continue
  echo "  $p"
  if confirm "  copy to iTerm2 DynamicProfiles?"; then
    mkdir -p "$PROFILE_DIR"
    cp "$p" "$PROFILE_DIR/"
    echo "  installed."
  fi
done

echo ""
echo "Done. Backups (if any) end in .$TS.bak"
