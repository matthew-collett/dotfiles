---
name: why
description: Find out why Claude did something, and whether my instructions should change.
---

$ARGUMENTS describes what went wrong. If absent, use the recent conversation.

1. Gather evidence, not a verdict. Your own account of why you acted is reconstructed after the fact. Quote the exchange and every instruction in your context that support it. This session's transcript is under `~/.claude/projects/`.
2. Send the evidence and transcript path to the `mjc:auditor` agent.
3. Relay its report. If it finds no change is needed, that is the answer, so don't propose one yourself. If you disagree with it, say where and why. Apply a change only on my go.
