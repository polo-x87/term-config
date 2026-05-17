#!/usr/bin/env bash
# reset-sandbox.sh — wipe every practice.* file and every .bak under lessons/
# so you can redo exercises from scratch.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$(pwd)

echo "Resetting sandbox under $ROOT/lessons/ …"

REMOVED=0
while IFS= read -r -d '' f; do
  echo "  rm $f"
  rm -- "$f"
  REMOVED=$((REMOVED + 1))
done < <(find lessons \
  \( -name 'practice.*' -o -name '*.bak' -o -name 'practice-session.sh' \
     -o -name 'Sandbox-Profile.json' -o -name 'Triggers-Profile.json' \) \
  -type f -print0)

# Recreate the empty playground files
touch lessons/tmux/practice.tmux.conf lessons/zsh/practice.zshrc
[ -d lessons/git ]      && touch lessons/git/practice.gitconfig
[ -d lessons/nvim ]     && : > lessons/nvim/init.lua
[ -d lessons/ghostty ]  && touch lessons/ghostty/practice-config

echo "Done — $REMOVED file(s) removed; playgrounds reset."
