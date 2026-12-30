---
name: update
description: Change anything in my setup, everywhere it needs changing.
argument-hint: "<what to change>"
disable-model-invocation: true
---
Make the change in $ARGUMENTS.

## 1. Find everything it touches
- Anything in `~/dotfiles`, `~/.claude` and `<vault>` that names or links to it.
- For a key, the tldr note that lists it in `<vault>/notes/mac/tldr/`, and `principles.md` if it changes a shared key.
- Anything the change affects in each tool, including the tool's defaults. Read the tool's docs for those, not memory.

## 2. Show me the plan
List each file and the change, as well as any clash and how you'd resolve it. Wait for my go.

## 3. Change it
Edit every file in the plan, then check each tool loads its config without errors.
