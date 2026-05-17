#!/usr/bin/env bash
# stow 01 — organize dotfiles into stow-style packages, then "stow" them.
# GNU stow symlinks files from a "package" dir into your $HOME-like target,
# preserving the package's internal layout. Great for version-controlled dotfiles.
#
# Layout we build (everything sandboxed):
#   lessons/stow/dotfiles/
#     ├── tmux/.tmux.conf
#     ├── zsh/.zshrc
#     └── nvim/.config/nvim/init.lua
#   lessons/stow/target/        <- pretend $HOME
set -euo pipefail
cd "$(dirname "$0")"

# 1. build the "packages"
mkdir -p dotfiles/tmux dotfiles/zsh dotfiles/nvim/.config/nvim target

cp ../tmux/practice.tmux.conf dotfiles/tmux/.tmux.conf 2>/dev/null || \
  echo "# placeholder tmux conf"  > dotfiles/tmux/.tmux.conf

cp ../zsh/practice.zshrc      dotfiles/zsh/.zshrc       2>/dev/null || \
  echo "# placeholder zshrc"     > dotfiles/zsh/.zshrc

cp ../nvim/init.lua dotfiles/nvim/.config/nvim/init.lua 2>/dev/null || \
  echo "-- placeholder init.lua" > dotfiles/nvim/.config/nvim/init.lua

echo "--- dotfiles tree ---"
find dotfiles -maxdepth 4 -print

# 2. simulate stow (use real stow if installed, else fallback to ln -s)
if command -v stow >/dev/null; then
  echo ""
  echo "--- stow real ---"
  ( cd dotfiles && stow -v -t ../target tmux zsh nvim )
else
  echo ""
  echo "--- stow not installed; doing the same with ln -s ---"
  ( cd dotfiles/tmux && ln -sf "$(pwd)/.tmux.conf" "../../target/.tmux.conf" )
  ( cd dotfiles/zsh  && ln -sf "$(pwd)/.zshrc"     "../../target/.zshrc" )
  mkdir -p target/.config
  ( cd dotfiles/nvim/.config && ln -sf "$(pwd)/nvim" "../../target/.config/nvim" )
fi

echo ""
echo "--- target/ now shows symlinks ---"
ls -la target target/.config 2>/dev/null
echo ""
echo "To unstow: cd dotfiles && stow -D -t ../target tmux zsh nvim"
