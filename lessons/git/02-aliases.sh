#!/usr/bin/env bash
# git 02 — append a useful [alias] block.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.gitconfig

cat <<'EOF' >> "$TARGET"

[alias]
    s   = status -sb
    co  = checkout
    cb  = checkout -b
    br  = branch
    cm  = commit -m
    cam = commit -am
    amend = commit --amend --no-edit
    last  = log -1 HEAD --stat
    lg    = log --graph --pretty=format:'%C(auto)%h%d %s %C(blue)<%an>%Creset %C(green)%cr%Creset'
    undo  = reset --soft HEAD~1
    wip   = !git add -A && git commit -m 'wip'
    aliases = !git config --get-regexp '^alias\\.' | sed 's/alias\\.//'
EOF

tail -n 14 "$TARGET"
