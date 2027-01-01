---
name: feedback
description: Work through a PR's unresolved review comments with me, then reply and resolve them.
disable-model-invocation: true
---

1. Fetch the unresolved review threads on the current branch's PR.
2. Judge each thread against the code. A comment earns a fix only when it shows a real problem in what this PR changed. Otherwise, recommend pushing back. Draft a reply for each thread. If it's a simple fix then `Fixed in <hash>`, otherwise one or two sentences explaining why not. Show me every thread with your verdict and evidence, and wait for my decisions.
3. Make each fix I agree to.
4. After I commit with `/commit`, fill in the hash, post the replies, and resolve the threads.
