---
description: Clean completed or merged worktree sessions and runtime state; prefer janitor after ship.
agent: janitor
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as the task, slice, branch, or session filter.

Start from this cleanup prompt:

!`.opencode/scripts/rzyk cleanup-worktree "$ARGUMENTS"`

Cleanup is allowed only for clean, completed, merged, or successfully shipped worktrees, and only through `workflows/cleanup-worktree.md`, `workflows/janitor.md`, or post-merge `/ship` instructions. Cleanup is mandatory after product merge; if unsafe, mark `blocked-cleanup` with exact evidence.
