#!/usr/bin/env bash
# Toolkit 06 — grep (everywhere) + ripgrep (modern fast alternative).
set -u
cd "$(dirname "$0")/.."

echo "--- grep recursive + line numbers + case-insensitive ---"
grep -rni 'set -g' tmux

echo ""
echo "--- files that match (not lines) ---"
grep -rl 'EOF' .

echo ""
echo "--- include filter, exclude a dir ---"
grep -rn --include='*.sh' --exclude-dir=DynamicProfiles 'cat <<' .

echo ""
echo "--- multiple patterns with -E ---"
grep -rEn 'echo|tee' tmux | head

if command -v rg >/dev/null; then
  echo ""
  echo "--- ripgrep: same idea, faster, respects .gitignore ---"
  rg 'set -g' tmux
  echo ""
  echo "--- rg with file-type filter ---"
  rg -t sh 'EOF'
fi
