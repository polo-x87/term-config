#!/usr/bin/env bash
# Lesson 05 — tune zsh history so it actually helps across sessions.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.zshrc

cat <<'EOF' >> "$TARGET"

# --- history tuning ---
HISTFILE=~/.zsh_history
HISTSIZE=200000
SAVEHIST=200000
setopt SHARE_HISTORY            # every shell sees the others' commands
setopt INC_APPEND_HISTORY       # write as you go, not just on exit
setopt HIST_IGNORE_ALL_DUPS     # never store duplicates
setopt HIST_IGNORE_SPACE        # leading-space commands are not saved
setopt HIST_REDUCE_BLANKS       # collapse runs of whitespace

# Up/Down match what you've typed (prefix history search)
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
EOF

tail -n 14 "$TARGET"
