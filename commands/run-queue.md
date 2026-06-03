---
description: Run the global RZYK queue sequentially across multiple tasks, stopping on first blocked task by default.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` for queue selection or explicit overrides such as `--continue-on-blocked`, `--no-pr`, or `--no-merge`.

Start from this workflow prompt:

!`.opencode/scripts/rzyk run-queue "$ARGUMENTS"`

Before any product edits, apply `workflows/worktree.md`; use isolated worktree sessions unless direct mode is explicit.

Process `.rzyk-ai/queue.md` from top to bottom. If multiple RZYK tasks are queued, finish or block the current task before starting the next.
