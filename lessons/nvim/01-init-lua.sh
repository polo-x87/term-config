#!/usr/bin/env bash
# nvim 01 — write a minimal init.lua via heredoc.
# Sandbox path: lessons/nvim/init.lua. Real path: ~/.config/nvim/init.lua
set -euo pipefail
cd "$(dirname "$0")"
TARGET=init.lua

cat <<'EOF' > "$TARGET"
-- minimal init.lua (built from lesson 01)
vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.expandtab      = true
vim.opt.shiftwidth     = 2
vim.opt.tabstop        = 2
vim.opt.smartindent    = true
vim.opt.ignorecase     = true
vim.opt.smartcase      = true
vim.opt.termguicolors  = true
vim.opt.scrolloff      = 8
vim.opt.signcolumn     = "yes"
vim.opt.clipboard      = "unnamedplus"

vim.g.mapleader      = " "
vim.g.maplocalleader = " "
EOF

cat "$TARGET"
