---
description: Run one execution-ready slice from a queue or brief, with optional explicit PR/merge flags.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as a slice ID, queue item, or execution-ready brief. Product PRs are automatic; respect explicit overrides such as `--merge-on-green`, `--no-pr`, or `--no-merge`.

Start from this workflow prompt:

!`.opencode/scripts/rzyk run-slice "$ARGUMENTS"`

Coordinate implementation through dev agents and review through reviewers. Require an isolated product worktree unless the user explicitly says direct mode. Stop on blockers, CI failure, conflicts, review BLOCKER, unclear requirements, existing matching session without resume/cleanup choice, or high-risk domains unless explicit confirmation is present.
