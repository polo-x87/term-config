#!/usr/bin/env bash
# Lesson 02 — cat heredoc: append a multi-line block in one shot.
# <<'EOF' (quoted) = literal text, no $ expansion. Use this for configs.
# <<EOF (unquoted) = shell expands $VAR inside the block.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.tmux.conf

cat <<'EOF' >> "$TARGET"

# --- prefix + reload (added via heredoc) ---
unbind C-b
set-option -g prefix C-a
bind-key C-a send-prefix
bind r source-file ~/.tmux.conf \; display "Config reloaded!"
EOF

echo "--- last 10 lines of $TARGET ---"
tail -n 10 "$TARGET"
