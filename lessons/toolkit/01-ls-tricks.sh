#!/usr/bin/env bash
# Toolkit 01 — ls beyond the basics.
# Run line-by-line, don't just execute the whole script; observe each output.
set -u
cd "$(dirname "$0")/.."

echo "--- long, human sizes, sorted by mtime ---"
ls -lhAt

echo ""
echo "--- only directories ---"
ls -d */

echo ""
echo "--- dotfiles only (the hidden world) ---"
ls -A | grep '^\.'

echo ""
echo "--- recurse one tool's lessons ---"
ls -R tmux

echo ""
echo "--- machine-readable line per file (good for piping) ---"
ls -1 tmux
