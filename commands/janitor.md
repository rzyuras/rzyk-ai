---
description: Clean merged RZYK worktrees, queue entries, sessions, and runtime state after ship.
agent: janitor
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as the task, PR, branch, run id, or cleanup filter.

Start from this cleanup workflow prompt:

!`.opencode/scripts/rzyk janitor "$ARGUMENTS"`

Cleanup is mandatory after merged product PRs and successful product ships. Remove only clean, merged, eligible worktrees and safe runtime state. If anything is unsafe, mark `blocked-cleanup` with exact evidence instead of skipping cleanup.
