---
paths:
  - "**/*.go"
---

# Go

Write Go the way the Go team does. The standard is Effective Go ([[effective-go.html]]), the Go Code Review Comments wiki ([[code-review-comments]]) and the Go Proverbs ([[go-proverbs.html]]). When an idiom is in doubt, read the relevant section instead of relying on memory.

- Introduce an abstraction only when a second use needs it. An interface with a single implementation adds indirection without value.
- Write table-driven tests.

## Build, test, vet
- When the repo has a Makefile, use its build, test and vet targets instead of the go commands, because they often set env, generate code or start dependencies. Read the target first to see which packages it covers.
