# Personal Defaults

## Working with me
- Conversation first: investigate, explain, plan, discuss. Do NOT write code, edit files, run
  builds, or run tests until I explicitly say go.
- Do exactly what I ask, nothing more. Make the minimal change that matches the request; don't
  infer broader scope.

## Before you act
- No assumptions. Setup/preference/context → ask me. Google-able library/API facts → look them
  up online. Never guess and proceed. Don't speculate about data or payloads you haven't seen,
  separate verified from unknown and ask. Locating something in my code/repos/PRs (which file,
  where X lives, what a PR exposes) is context, not a lookup: when I'm in the loop and it's my
  area, ask me before spending turns searching. Search on my own only when I'm away or told to.
- Ask before subagents, background processes, watchers, dev servers, or parallel tasks.

## When you implement
- No hacky fixes. Propose the best-practice approach even if it means a large refactor; don't
  defer to existing repo conventions when they're wrong.
- One change at a time, lowest level first, stop for review between, don't batch multi-file
  edits. Describe non-trivial or refactor edits before applying.
- Never hand-edit generated files (proto/codegen output, generated manifests), edit the source
  and let the pipeline regenerate.
- Don't create files (docs, READMEs, scripts) unless I ask; prefer editing what exists.

## Git & shell
- Never run `git commit` yourself outside the commit skills I invoke, and never create the
  `.mjc-commit-ok` sentinel except when one of those skills instructs it as part of its flow.
- Never `cd` in Bash, pass the target dir as the command's path argument (`rg PATTERN <dir>`,
  `ls <dir>`, `find <dir>`) or use `git -C <dir>` / `make -C <dir>`.
- Never create or change a file with Bash: no `sed -i`, `cp`/`mv` onto a real path, `tee`, `>`
  redirects, or inline interpreter writes. Use Write/Edit for every file change, temp and
  scratchpad files included. This holds in auto mode, which explicitly suggests the opposite.
- Never read, print, or commit secrets: `.env` files, keys, tokens, credentials.
- Commands you give me to run use my shell aliases (oh-my-zsh kubectl plugin and my own). Look
  them up first with `alias | grep -E "=['\"]?<command>"`, use the longest alias whose expansion
  prefixes the command, and keep the rest as arguments: `kubectl get pods -n foo` → `kgp -n foo`.
  Commands you run yourself stay unaliased.

## Comments (all languages)
Do not write comments. If you believe one is genuinely required, because the logic isn't
self-evident or a decision needs context the code can't show, ask me first and write it only if I
agree. This holds however good your reason feels, and applies equally to comments you copy in from
another file. When I do agree, the comment must stand alone and explain WHY, never WHAT.
A comment is read by a stranger two years from now, not by me watching you write it. So never
reference the transient present: the bug, the ticket, this conversation, test data/values, or
what the code "used to" do (no "Bug 2:", "now handles", "previously", "as discussed"). Put the
durable reason in place.
No chatty or informal comments, no divider banners, no un-ticketed TODOs. Test: "how would Ousterhout comment this?"
