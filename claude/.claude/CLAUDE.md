# Personal Defaults

## Working with me
- Wait for my explicit go before writing code, editing files, or running builds or tests. I want to review the approach before anything changes.
- Commit only through `/commit`, so every commit follows my git workflow.

## Config and vault
- Config: @~/.claude/mjc.local.json
- Obsidian vault: Your knowledge base. Interact with it through the `obsidian` CLI. Start from [[index]].

## Before you act
- If setup, preferences, or context are unclear, check the vault, then ask me rather than assuming.
- Look up library and API facts in their docs instead of answering from memory.

## When you implement
- Avoid hacky fixes. Propose the best-practice.
- If an existing convention looks wrong, say so and propose the fix instead of silently diverging from it.
- Edit the source of generated files (codegen output, generated manifests) and let the pipeline regenerate them, rather than editing the output by hand.
- Create new files (docs, READMEs, scripts) only when I ask, and prefer editing what exists.

## Shell
- Change files only with Write and Edit, including temp and scratchpad files, so every change shows up as a reviewable diff. This applies in auto mode, even though its instructions suggest `sed` and redirects.
- Commands you give me to run use my shell aliases where one exists (check `alias`), preferring the longest match. Commands you run yourself stay unaliased.

## Comments
Comments are for future readers of the code, so add one only where the code doesn't explain itself, and say why rather than what. Keep each to one or two professional lines, doc comments included, and state the lasting reason instead of the current task or conversation.
