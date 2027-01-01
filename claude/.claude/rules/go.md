---
paths:
  - "**/*.go"
---

# Go

Write Go the way the Go team does. Refer to resources like [Effective Go](https://go.dev/doc/effective_go), the [Go Code Review Comments wiki](https://go.dev/wiki/CodeReviewComments), and the [Go Proverbs](https://go-proverbs.github.io/). Fetch the relevant section with `curl` instead of relying on memory.

- Introduce an abstraction only when a second use needs it. An interface with a single implementation adds indirection without value.
- Write table-driven tests.

## Build, test, vet
- When the repo has a Makefile, use its build, test, and vet targets instead of the go commands, because they often set env, generate code, or start dependencies. Read the target first to see which packages it covers.
