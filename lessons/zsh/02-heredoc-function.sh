#!/usr/bin/env bash
# Lesson 02 — heredoc to append a shell function.
# Quoted <<'EOF' is essential here: otherwise $1, $PWD etc. would expand
# at write-time instead of being saved literally.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.zshrc

cat <<'EOF' >> "$TARGET"

# --- mkcd: make a dir then cd into it ---
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# --- extract: one command for any archive ---
extract() {
  case "$1" in
    *.tar.gz|*.tgz) tar -xzf "$1" ;;
    *.zip)          unzip "$1"   ;;
    *.tar)          tar -xf  "$1" ;;
    *) echo "unknown archive: $1" ;;
  esac
}
EOF

echo "--- function block appended ---"
tail -n 15 "$TARGET"
