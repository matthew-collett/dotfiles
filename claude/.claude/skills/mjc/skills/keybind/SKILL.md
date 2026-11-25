---
name: keybind
description: Find where a keybind lives across my dotfiles (nvim, karabiner, aerospace, ghostty, zsh) from a plain-English description. Use when I say "keybind for X", "what's the bind for X", or ask what a specific key combo does.
disable-model-invocation: true
---

Find a keybind, or what a specific combo does, from $ARGUMENTS: a plain-English description of what
I'm trying to do or what I already know about it (app, rough key, context).

READ-ONLY. Locate and report; never edit a config file.

Read `~/.claude/mjc.config.local.json` first for `dirs.repos`, the dotfiles repo is at `<dirs.repos>/dotfiles`.

## 1. Search
Grep/search the whole dotfiles repo for whatever $ARGUMENTS points at. Don't assume which tool
(nvim, karabiner, aerospace, ghostty, zsh, ...) owns it ahead of time, let the search tell you.

## 2. Pick one
If several binds do the job (across tools, or a custom bind vs a built-in default), pick the single most common, idiomatic one in that tool's community, preferring what my config binds or leaves at its default. Built-in defaults my config doesn't override count as mine. Ask only if it's unclear which app I mean.

## 3. Report
Reply with only the combo as the config writes it (e.g. `<C-h>`, `alt-shift-h`), then one short sentence: which keys (held vs tapped, in what order) and what it does. No file paths, alternatives, caveats, or verification notes.
Nothing matches → say so in one line, don't invent a bind.
