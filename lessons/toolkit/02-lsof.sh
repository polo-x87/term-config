#!/usr/bin/env bash
# Toolkit 02 — lsof: "list open files", but files = sockets, pipes, devices, too.
# Read-only inspection; safe to run.
set -u

echo "--- everything tmux has open (if tmux is running) ---"
lsof -c tmux 2>/dev/null | head -20 || echo "no tmux process"

echo ""
echo "--- who is listening on TCP ports right now ---"
lsof -nP -iTCP -sTCP:LISTEN | head -15

echo ""
echo "--- what is bound to port 8080 (if anything) ---"
lsof -nP -iTCP:8080 || echo "nothing on :8080"

echo ""
echo "--- files held open by the current shell ---"
lsof -p $$ | head -10
