---
description: Run all slices from one approved plan sequentially, stopping on the first blocked slice.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as an approved plan, plan file, task ID, or slice list. Product PRs are automatic; respect explicit overrides such as `--merge-on-green`, `--no-pr`, or `--no-merge`.

Start from this workflow prompt:

!`.opencode/scripts/rzyk run-plan "$ARGUMENTS"`

Before any product edits, apply `workflows/worktree.md`; use one isolated worktree session per slice unless direct mode is explicit.

Run slices in order. Do not re-plan unless the plan is stale or ambiguous; stop on the first blocked slice by default.
