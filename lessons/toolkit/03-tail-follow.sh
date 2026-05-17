#!/usr/bin/env bash
# Toolkit 03 — tail: read the end of a file, optionally as it grows.
# -n N      print last N lines
# -f        follow: keep printing as new lines are appended  (Ctrl-C to stop)
# -F        like -f but survives log-rotation (file replaced)
set -u
cd "$(dirname "$0")/.."

TARGET=tmux/practice.tmux.conf
[ -f "$TARGET" ] || { echo "run tmux/01-echo-basics.sh first"; exit 1; }

echo "--- last 5 lines ---"
tail -n 5 "$TARGET"

echo ""
echo "--- live-follow demo ---"
echo "In ONE terminal pane, run:"
echo "    tail -f $PWD/$TARGET"
echo ""
echo "Then in ANOTHER pane, run:"
echo "    echo '# hello from another pane' >> $PWD/$TARGET"
echo ""
echo "You'll see the new line appear in the first pane immediately."
