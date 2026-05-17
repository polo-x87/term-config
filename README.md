# term-config

A static HTML reference + sandbox exercise kit for configuring a macOS terminal stack.

**Open locally — no build step, no server needed.**

```bash
open guide.html       # configuration reference
open exercises.html   # hands-on drills
```

## What's covered

| Section | Tools |
|---|---|
| Shell | tmux, zsh + oh-my-zsh |
| Editor | neovim (lazy.nvim) |
| Fuzzy find | fzf |
| Modern CLI | bat, eza, zoxide |
| VCS | git (delta, gh) |
| Dotfiles | GNU stow |
| Terminals | iTerm2, Ghostty |
| Toolkit | ls, lsof, tail, curl, grep, jq, find, ssh, adb logcat |

## Exercises

Lessons write into a sandboxed `lessons/` directory — your real `~/.tmux.conf`, `~/.zshrc`, etc. are never touched.

```bash
# sanity check before starting
bash scripts/preflight.sh

# run a lesson
bash lessons/tmux/02-heredoc-block.sh

# wipe sandbox back to zero
bash scripts/reset-sandbox.sh

# when you're ready to apply to real dotfiles
bash scripts/install-for-real.sh
```

## Recording casts

Lessons have asciinema cast slots. Generate them locally:

```bash
brew install asciinema
bash scripts/record-casts.sh          # all lessons
bash scripts/record-casts.sh tmux     # one tool only
```

The resulting `.cast` files are git-ignored — generate them once on your machine and the player loads them in the browser automatically.

## See also

- [dockerized](https://github.com/polo-x87/dockerized) — portable Linux dev container that bakes in many of these tools
