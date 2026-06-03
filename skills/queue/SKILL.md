---
name: queue
description: Use via `/queue`, `/run-slice`, `/run-plan`, `/run-queue`, or `/status` for RZYK task queues and autopilot runtime state under `.rzyk-ai/`.
---

# Queue

Follow `workflows/queue.md`, `workflows/run-slice.md`, `workflows/run-plan.md`, `workflows/run-queue.md`, and `workflows/status.md` as appropriate.

Use `runner` for run mechanics. Queue state belongs under ignored `.rzyk-ai/`. Non-trivial project execution should use an isolated worktree/session unless direct mode is explicit. PRs are automatic for repos with remotes after review passes unless `--no-pr` is explicit and safe. `/run-queue` is auto mode: sequential execution, review, optional merge-on-green, and janitor cleanup. `rzyk-atlas` and `rzyk-ai` items default to guarded direct mode. Use `--continue-on-blocked`, `--no-pr`, or `--no-merge` only when explicitly requested and safe.
