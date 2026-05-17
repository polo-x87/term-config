#!/usr/bin/env bash
# nvim 02 — append the lazy.nvim bootstrap + a tiny plugin spec.
# lazy.nvim is the modern plugin manager: lazy-loads, lockfiles, UI manager.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=init.lua

cat <<'EOF' >> "$TARGET"

-- ─── lazy.nvim bootstrap ─────────────────────────────────────────
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "folke/tokyonight.nvim",     priority = 1000, config = function()
      vim.cmd("colorscheme tokyonight-night")
    end },
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>",  desc = "Live grep"  },
    } },
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
})
EOF

tail -n 20 "$TARGET"
