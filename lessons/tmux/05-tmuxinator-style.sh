#!/usr/bin/env bash
# Lesson 05 — heredoc out a "tmuxinator-style" session-launch script.
# No tmuxinator needed: plain shell + tmux commands give you the same thing.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice-session.sh

cat <<'EOF' > "$TARGET"
#!/usr/bin/env bash
# Generated from lesson 05.
SESSION=dev
tmux new-session  -d -s "$SESSION" -n editor -c "$HOME"
tmux send-keys    -t "$SESSION:editor" 'vim .' C-m

tmux new-window   -t "$SESSION" -n server -c "$HOME"
tmux split-window -t "$SESSION:server" -h
tmux send-keys    -t "$SESSION:server.0" 'echo "left pane"' C-m
tmux send-keys    -t "$SESSION:server.1" 'echo "right pane"' C-m

tmux select-window -t "$SESSION:editor"
tmux attach -t "$SESSION"
EOF
chmod +x "$TARGET"

echo "--- generated $TARGET ---"
cat "$TARGET"
echo ""
echo "Run with: bash $TARGET    (uses your real tmux; attaches to 'dev')"
echo "Kill with: tmux kill-session -t dev"
