#!/usr/bin/env bash
# Lesson 04 — custom PROMPT with zsh prompt-expansion sequences.
# %F{c}…%f color · %n user · %m host · %~ cwd · %# $/#  ·  $(cmd) needs PROMPT_SUBST.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.zshrc

cat <<'EOF' >> "$TARGET"

# --- custom prompt (no oh-my-zsh theme needed) ---
autoload -U colors && colors
setopt PROMPT_SUBST

git_prompt() {
  local branch
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || return
  echo "%F{yellow}[$branch]%f"
}

PROMPT='%F{green}%n@%m%f %F{cyan}%~%f $(git_prompt) %# '
EOF

tail -n 12 "$TARGET"
echo ""
echo "Try it (current shell only): source $TARGET"
