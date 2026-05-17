#!/usr/bin/env bash
# ghostty 01 — write a practice ghostty config.
# Ghostty is a new GPU-accelerated terminal (Mitchell Hashimoto, 2024).
# Real config: ~/.config/ghostty/config (just key = value lines, comments with #).
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice-config

cat <<'EOF' > "$TARGET"
# ~/.config/ghostty/config — built from lesson 01
font-family       = MesloLGS Nerd Font Mono
font-size         = 13

theme             = tokyonight

background        = 0d1117
foreground        = e6edf3
cursor-color      = 00d4aa
cursor-style      = bar
cursor-style-blink = false

window-padding-x  = 12
window-padding-y  = 12
window-decoration = true

mouse-hide-while-typing = true
shell-integration       = zsh

# Custom keybinds (chain with > )
keybind = cmd+t=new_tab
keybind = cmd+w=close_surface
keybind = cmd+d=new_split:right
keybind = cmd+shift+d=new_split:down
EOF

cat "$TARGET"
echo ""
echo "Install for real:  mkdir -p ~/.config/ghostty && cp $TARGET ~/.config/ghostty/config"
