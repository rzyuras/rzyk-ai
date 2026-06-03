---
description: Create, list, or inspect an isolated product worktree session for a task or slice.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as the task, slice, or optional repo filter.

Start from this inspect-only workflow prompt:

!`.opencode/scripts/rzyk worktree "$ARGUMENTS"`

Create or resume a worktree session only after checking `workflows/worktree.md`. If a matching session already exists, stop and ask whether to resume or cleanup. Do not edit project repos in a repo root unless the user explicitly requested direct mode.
