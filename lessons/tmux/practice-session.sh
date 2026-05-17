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
