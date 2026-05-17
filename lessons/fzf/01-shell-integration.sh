#!/usr/bin/env bash
# fzf 01 — append fzf's zsh integration to practice.zshrc.
# Real install: brew install fzf && $(brew --prefix)/opt/fzf/install
# That installer puts ~/.fzf.zsh and the source line in your real .zshrc.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=../zsh/practice.zshrc

cat <<'EOF' >> "$TARGET"

# --- fzf shell integration ---
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Use fd for the file/dir source (faster, respects .gitignore)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'

# Nice defaults: reverse layout, bordered, preview pane
export FZF_DEFAULT_OPTS='--height 60% --reverse --border --preview-window=right:50%:wrap'
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
EOF

tail -n 12 "$TARGET"
