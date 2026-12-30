# Git

Use `commit.pattern` and `tracker` from my config.

## Workflow
PRs are squash-merged, so the PR title is the only message that reaches the trunk's history. The work splits into three stages:
1. Commits (`/commit`): one after each slice I've reviewed, or a parking commit, each pushed straight away. These messages never reach history, so they stay short.
2. Opening a PR (`/pr`): once everything is committed and pushed, with a carefully worded title.
3. Review rounds (`/feedback`): fix the review comments with me, I commit with `/commit`, then the replies go out.

## Branches
Branch from the repo's default branch. Name it `feat-<KEY>` with the ticket key I gave you when a tracker is set, otherwise `feat-<short-slug>`, using hyphens only.

## Commit messages
- `chore: <summary>`: a short lowercase summary of the changes, 50 characters at most in total.
- `chore: parking` for a parking commit.
- Leave out a body, since the squash merge keeps only the PR title and description.

## PR title
- With `commit.pattern` set to `conventional`: `<type>(<KEY>): Subject` with a tracker, otherwise `<type>: Subject`. The type is the branch prefix.
- Write the subject as an imperative verb phrase, first letter capitalized, no trailing period, with the whole title under 65 characters.

## Pushing
Push with an explicit branch (`git push origin <branch>`), so nothing depends on the branch's upstream setting, and only to feature branches. Changes reach the trunk through PRs.

## Editing PR and issue bodies
`gh pr edit --body` and `gh issue edit --body` replace the whole body. Fetch the current one first, apply your change to it, and keep every part you didn't write.
