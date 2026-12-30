---
name: update
description: Change anything in my setup, everywhere it needs changing.
argument-hint: "<what to change>"
disable-model-invocation: true
---
Make the change in $ARGUMENTS, and update everything that depends on it.

## 1. Find what it affects
- Search `~/dotfiles`, `~/.claude` and the vault for anything that mentions or links to it.
- For a keybinding, include the notes under [[tldr]] that list it, and [[principles]] if it's shared across tools.
- Check each affected tool's docs for side effects, like clashing with a default.

## 2. Show me the plan
List each file and its change, plus any clash and how you'd resolve it. Wait for my go.

## 3. Make the change
Edit every file in the plan, then check each affected tool still loads its config.
