---
description: Preview what run-plan or run-queue automation would do without mutating repos.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as the intended `/run-plan` or `/run-queue` target and flags.

Start from this non-mutating workflow prompt:

!`.opencode/scripts/rzyk autopilot-dry-run "$ARGUMENTS"`

Do not edit files, create branches, open PRs, merge, or mutate project repos. Return ordered tasks/slices, repo targets, branch/PR/merge behavior, stop conditions, risks, and what will not happen.
