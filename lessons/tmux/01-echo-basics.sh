#!/usr/bin/env bash
# Lesson 01 — echo basics: truncate (>) vs append (>>)
# Target: lessons/tmux/practice.tmux.conf
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.tmux.conf

# > truncates the file (start fresh)
echo "# practice.tmux.conf — built from lessons" > "$TARGET"

# >> appends new lines without wiping existing content
echo "set -g mouse on" >> "$TARGET"
echo "set -g history-limit 10000" >> "$TARGET"

# Quoting matters: '$VAR' stays literal, "$VAR" expands. tmux configs want literal.
echo 'set -g status-left " #S "' >> "$TARGET"

echo "--- $TARGET now contains: ---"
cat "$TARGET"
