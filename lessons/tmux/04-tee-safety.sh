#!/usr/bin/env bash
# Lesson 04 — tee + backup pattern.
# tee writes stdin to file AND stdout. tee -a appends.
# Always back up before mutating something important.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.tmux.conf

# 1. Backup with a timestamped copy
cp "$TARGET" "$TARGET.$(date +%Y%m%d-%H%M%S).bak"
ls -1 *.bak

# 2. Append via tee -a — you see the new content echoed back as confirmation
echo "set -g base-index 1" | tee -a "$TARGET"
echo "setw -g pane-base-index 1" | tee -a "$TARGET"

# 3. Heredoc piped through tee -a
cat <<'EOF' | tee -a "$TARGET" >/dev/null

# --- renumber + history ---
set -g renumber-windows on
set -g history-limit 50000
EOF

echo "--- summary ---"
wc -l "$TARGET"
