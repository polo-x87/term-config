#!/usr/bin/env bash
# Lesson 02 — append iTerm2 shell-integration loader to practice.zshrc.
# In a real setup you'd run: curl -L https://iterm2.com/shell_integration/zsh \
#   -o ~/.iterm2_shell_integration.zsh
# Then source it from .zshrc. We'll just demo the sourcing append here.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=../zsh/practice.zshrc

cat <<'EOF' >> "$TARGET"

# --- iTerm2 shell integration ---
# Enables marks, command status badges, and "Cmd-Shift-A" alert on completion.
test -e "${HOME}/.iterm2_shell_integration.zsh" && \
  source "${HOME}/.iterm2_shell_integration.zsh"
EOF

echo "--- appended to $TARGET ---"
tail -n 6 "$TARGET"
