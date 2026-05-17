#!/usr/bin/env bash
# record-casts.sh — record an asciinema .cast file for each lesson script.
# Requires `asciinema` on PATH (brew install asciinema).
# Output: casts/<tool>-<lesson>.cast — picked up automatically by exercises.html.
set -u
cd "$(dirname "$0")/.."

if ! command -v asciinema >/dev/null 2>&1; then
  echo "asciinema not installed. brew install asciinema"
  exit 1
fi

ONLY="${1:-}"      # optional: pass a substring to record only matching lessons
mkdir -p casts

for script in lessons/*/[0-9][0-9]-*.sh; do
  tool=$(basename "$(dirname "$script")")
  base=$(basename "$script" .sh)
  cast="casts/${tool}-${base}.cast"

  if [ -n "$ONLY" ] && [[ "$script" != *"$ONLY"* ]]; then
    continue
  fi
  if [ -f "$cast" ]; then
    echo "skip (exists): $cast"
    continue
  fi

  echo ""
  echo "=== recording $script -> $cast ==="
  # idle-time-limit keeps the cast short; -c runs the command directly
  asciinema rec -q --idle-time-limit 2 -c "bash $script" "$cast"
done

echo ""
echo "Done. Reload exercises.html — casts mount automatically."
