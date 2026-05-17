#!/usr/bin/env bash
# git 01 — write a practice.gitconfig with identity + sensible defaults.
# Sandbox path: lessons/git/practice.gitconfig.  Real path: ~/.gitconfig
set -euo pipefail
cd "$(dirname "$0")"
TARGET=practice.gitconfig

cat <<'EOF' > "$TARGET"
[user]
    name  = Your Name
    email = you@example.com

[init]
    defaultBranch = main

[pull]
    rebase = true

[push]
    default     = simple
    autoSetupRemote = true

[fetch]
    prune = true

[rebase]
    autoStash = true

[diff]
    algorithm = histogram
    colorMoved = default

[merge]
    conflictstyle = zdiff3

[core]
    editor    = vim
    pager     = less -RFX
    autocrlf  = input
EOF

cat "$TARGET"
