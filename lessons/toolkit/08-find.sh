#!/usr/bin/env bash
# Toolkit 08 — find (POSIX) + fd (modern, friendlier).
set -u
cd "$(dirname "$0")/.."

echo "--- all .sh files ---"
find . -type f -name '*.sh'

echo ""
echo "--- modified in the last 60 min ---"
find . -type f -mmin -60

echo ""
echo "--- skip a dir, then list matching files ---"
find . -type d -name DynamicProfiles -prune -o -type f -name '*.json' -print

echo ""
echo "--- find + xargs: count lines across every .sh ---"
find . -type f -name '*.sh' -print0 | xargs -0 wc -l | tail -n 1

if command -v fd >/dev/null; then
  echo ""
  echo "--- fd: simpler syntax, respects .gitignore by default ---"
  fd -e sh
  echo ""
  fd --changed-within 1h
fi
