---
name: commit
description: Commit the current changes and push.
argument-hint: "[park]"
disable-model-invocation: true
allowed-tools: Bash(git commit *)
---

Before starting, read `~/.claude/references/git.md`.

## Git
!`git status --short --branch || true`

## 1. Branch
- If the status above says it's not a git repository, ask which repo to use.
- If the branch is the trunk or doesn't follow the naming convention, create one that carries the current changes.
- If the tree holds unrelated or unpushed work, stop and ask.

## 2. Commit and push
Stage the changes that belong to this work, and ask only about files that look unrelated or accidental, so nothing stray gets committed. Commit with a message following `git.md`. Push, and reply with only the short commit hash, linked to the commit on GitHub.
