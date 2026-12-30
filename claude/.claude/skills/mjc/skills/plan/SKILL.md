---
name: plan
description: Use for my task plans in the Obsidian vault, to interview me and write a task's plans, work my comments in them, or implement a plan's next slice.
argument-hint: "[KEY | implement]"
---

## Modes
1. A new task - interview me then write the task definition and one plan per repo.
2. An existing task - iterate on the existing plan with comments.
3. Implementation - implement the plan's next slice.

## Interview
Read the code before asking anything. Then ask one question at a time, and only when the answer changes what gets built:
- Ask open questions until you know what I want and why.
- Once a decision has nameable choices, give their tradeoffs and your recommendation.
- State your assumptions, and challenge my request where it's weak. Don't agree by default.

## Where plans go
Each task gets a folder in the vault, `plans/<KEY>/`, with its task definition, `<KEY>.md`, and one plan per repo, `<repo>.md`. KEY is the ticket key, or a short slug when there's no ticket.

## Task definition
    ---
    title: <the task, in a short phrase>
    ticket: <KEY, left out without a ticket>
    created: <YYYY-MM-DD>
    ---
    ## Goal
    <what this delivers and why. 1-2 sentences.>

    ## Out of scope
    - <what this work deliberately leaves alone>

    ## Design questions
    - **<each interview question>**
    	- <my answer and justification>

    ## Contract
    <only when repos depend on each other: include the shared interface as code, and whether the dependency should be merged before testing, or tested on branches before merging>

    ## Plans
    ![[plans.base#plans]]

## Plan
    ## Approach
    <the approach, why, and the existing code it follows, with paths>

    ## Review focus
    - <an input or failure mode the tests don't cover, and the behaviour we decided for it>

    ## Slices
    > [!todo]+ 1. <Slice name>
    > <one sentence on what the slice changes>
    > - Depends on
    > 	- <what outside this repo must be ready first, left out when nothing>
    > - Files
    > 	- `+ <added path>`, `~ <modified path>` or `- <deleted path>`
    > - Interfaces
    > 	<signatures and types added or changed, as a code block>
    > - Tests
    > 	- `<TestName>`: <the behaviour it checks>
    > - Check
    > 	- <commands or things to check along with what passing looks like>

## Content
- A plan describes what to build and why, not the code itself. The one exception is logic that the function signatures and test names don't make obvious, like a tricky algorithm, which can be written out.
- Tests check what the code does from the outside, not how it does it. Only fake things outside the code itself, and skip tests for trivial code.
- Each slice is a working and tested increment. The diff reads in one sitting.
- Updating a dependency on another repo's change is its own slice.

## Comments
Address every open comment in the task's files following `~/.claude/references/review.md`.

## Implementation
Find the plan from the branch name, which gives the key and repo. Read it and its task definition. Stop and tell me why if:
- any comment is waiting on you
- `git status` isn't clean

The next slice is the first `todo` one. If it depends on something that isn't ready yet:
- when you can check it, wait in the background and continue once it's ready
- otherwise, ask me through tuios's Inbox and stop

Then implement the slice:
1. Write its tests and show they fail.
2. Write the code until they pass, and run its check.
3. Change its callout from `todo` to `review`.
4. Stop and tell me what changed and what to look at closely in the diff.

Then:
- When I say to move on, change the slice's callout from `review` to `done` and start the next one.
- If the code doesn't match the plan, stop and ask, then update the remaining slices.
- If the contract needs to change, stop and ask, then update the task definition and tell the other repos' agents.
