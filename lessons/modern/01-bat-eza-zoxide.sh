#!/usr/bin/env bash
# modern 01 — append aliases that replace the classics with modern tools.
# Install first:  brew install bat eza zoxide
set -euo pipefail
cd "$(dirname "$0")"
TARGET=../zsh/practice.zshrc

cat <<'EOF' >> "$TARGET"

# --- modern coreutils replacements ---
# bat replaces cat (syntax highlight, git blame, line numbers)
if command -v bat >/dev/null; then
  alias cat='bat --paging=never'
fi

# eza replaces ls (icons, git status, tree view)
if command -v eza >/dev/null; then
  alias ls='eza'
  alias ll='eza -lah --git --icons'
  alias lt='eza -lT --git-ignore'
fi

# zoxide replaces cd (frecency-based jumps): use `z foo`
if command -v zoxide >/dev/null; then
  eval "$(zoxide init zsh)"
fi
EOF

tail -n 16 "$TARGET"
