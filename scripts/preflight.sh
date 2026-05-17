#!/usr/bin/env bash
# preflight.sh — read-only environment check. Run me first.
set -u

green() { printf "\033[32m%s\033[0m\n" "$1"; }
yellow(){ printf "\033[33m%s\033[0m\n" "$1"; }
red()   { printf "\033[31m%s\033[0m\n" "$1"; }

check() {
  local name="$1" cmd="$2" verflag="${3:---version}"
  if command -v "$cmd" >/dev/null 2>&1; then
    green  "  ✓ $name — $("$cmd" "$verflag" 2>&1 | head -n1)"
  else
    yellow "  ✗ $name — not installed"
  fi
}

echo "=== Core tools ==="
check tmux       tmux       -V
check zsh        zsh
if [ -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]; then
  green  "  ✓ oh-my-zsh — installed at ~/.oh-my-zsh"
  if grep -q 'oh-my-zsh.sh' "$HOME/.zshrc" 2>/dev/null; then
    green  "  ✓ oh-my-zsh sourced from ~/.zshrc"
  else
    yellow "  ✗ oh-my-zsh installed but NOT sourced from ~/.zshrc"
  fi
else
  yellow '  ✗ oh-my-zsh — not installed (install: sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)")'
fi
[ -d "/Applications/iTerm.app" ] && green "  ✓ iTerm2 — installed" || yellow "  ✗ iTerm2 — not installed"

echo ""
echo "=== New tools you might use ==="
check nvim       nvim
check fzf        fzf
check rg         rg
check fd         fd
check bat        bat
check eza        eza
check zoxide     zoxide
check jq         jq
check stow       stow
check ghostty    ghostty
check adb        adb
check asciinema  asciinema

echo ""
echo "=== Sandbox state ==="
cd "$(dirname "$0")/.."
for f in lessons/tmux/practice.tmux.conf lessons/zsh/practice.zshrc lessons/git/practice.gitconfig lessons/nvim/init.lua lessons/ghostty/practice-config; do
  if [ -f "$f" ]; then
    printf "  %-45s %s lines\n" "$f" "$(wc -l < "$f")"
  fi
done
