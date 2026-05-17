#!/usr/bin/env bash
# Lesson 01 — echo aliases into a practice .zshrc
# Single quotes keep $PATH literal; double quotes would expand it NOW.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.zshrc

echo "# practice.zshrc — built from lessons"     > "$TARGET"
echo 'alias ll="ls -lah"'                       >> "$TARGET"
echo 'alias gs="git status"'                    >> "$TARGET"
echo 'alias ..="cd .."'                         >> "$TARGET"

# Export needs same quoting awareness
echo 'export EDITOR=vim'                        >> "$TARGET"

cat "$TARGET"
