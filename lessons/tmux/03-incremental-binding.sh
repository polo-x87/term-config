#!/usr/bin/env bash
# Lesson 03 — build a config section incrementally with successive appends.
# Watch the file grow: in another pane run `tail -f lessons/tmux/practice.tmux.conf`
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.tmux.conf

echo ""                                                       >> "$TARGET"
echo "# --- split panes keeping current path ---"             >> "$TARGET"
echo 'bind | split-window -h -c "#{pane_current_path}"'       >> "$TARGET"
echo 'bind - split-window -v -c "#{pane_current_path}"'       >> "$TARGET"

echo ""                                                       >> "$TARGET"
echo "# --- status bar ---"                                   >> "$TARGET"
echo "set -g status-style 'bg=#1a1a2e fg=#eaeaea'"            >> "$TARGET"
echo "setw -g window-status-current-style 'fg=#00d4aa bold'"  >> "$TARGET"

ls -lh "$TARGET"
wc -l "$TARGET"
