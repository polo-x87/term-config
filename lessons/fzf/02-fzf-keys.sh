#!/usr/bin/env bash
# fzf 02 — reference cheatsheet for fzf's three built-in zsh widgets.
# (read-only — just prints the shortcuts.)
set -u
cat <<'EOF'
=== fzf widgets installed by `$(brew --prefix)/opt/fzf/install` ===

  Ctrl-R    fuzzy history search
            type a few chars from any past command, Enter to run it
            Ctrl-R again to cycle to next match

  Ctrl-T    insert one (or several) files into the current command
            e.g.   vim <Ctrl-T>foo<Enter>     -> picks file fuzzily

  Alt-C     cd into a fuzzy-picked directory
            type a fragment of any nested dir name, Enter to jump

=== fzf as a tool, outside the widgets ===

  fzf                                # picker on stdin
  ls | fzf                           # pick one line of input
  find . -type f | fzf -m            # multi-select with Tab
  fzf --preview 'bat {}'             # show a preview of the highlighted item
  git branch | fzf | xargs git checkout

=== Useful combos ===

  # kill a process picked from ps
  ps -ef | fzf | awk '{print $2}' | xargs kill

  # checkout a branch with preview
  git branch | fzf --preview 'git log --color=always {}' | xargs git checkout
EOF
