---
name: pr
description: Open a PR for the current branch, and update the ticket when a tracker is configured.
disable-model-invocation: true
---

Before starting, read `~/.claude/references/git.md`.

## Git
!`git status --short --branch || true`

## 1. Check the branch
- If the status above says it's not a git repository, ask which repo to use.
- If the branch is the trunk, stop: there's nothing to open a PR for.
- If anything is uncommitted or unpushed, stop and tell me to run `/commit` first.

## 2. Open the PR
Offer 3 PR titles with AskUserQuestion. Give each an option label and an empty description, and add a fourth option, "None, propose 3 more". Open the PR with `gh pr create`, titled with the one I pick, using this body:

    <1 to 3 sentences: the problem and the fix>

    #### <Tracker name>
    [<KEY>](<link to the ticket>)

    #### Testing

Only include the tracker section if it is configured and the branch has a ticket key. Only fill in the testing section when the diff adds unit tests. Anything else worth saying goes in chat, and I decide whether it belongs in the PR. Respond with the PR URL.

## 3. Update the ticket
When a tracker is configured and the branch has a ticket key:
1. Comment on the ticket:

        Repo: [<owner>/<repo>](https://github.com/<owner>/<repo>)
        Branch: [<branch>](https://github.com/<owner>/<repo>/tree/<branch>)
        PR: [<title>](<url>)

        Testing/verification: see the PR description.
2. Ask me with AskUserQuestion whether to move the ticket to Testing. If I say yes, move it.
