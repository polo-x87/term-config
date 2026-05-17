#!/usr/bin/env bash
# Lesson 03 — build an oh-my-zsh-style plugin block incrementally.
# Demonstrates: echo for single lines, heredoc for blocks, parameter expansion.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.zshrc

echo ""                                       >> "$TARGET"
echo 'export ZSH="$HOME/.oh-my-zsh"'          >> "$TARGET"
echo 'ZSH_THEME="robbyrussell"'               >> "$TARGET"

# Plugin list as a heredoc so it stays readable
cat <<'EOF' >> "$TARGET"
plugins=(
  git
  z
  docker
  macos
)
source "$ZSH/oh-my-zsh.sh"
EOF

echo "--- $TARGET ---"
cat "$TARGET"
echo ""
echo "Lines: $(wc -l < $TARGET)"
