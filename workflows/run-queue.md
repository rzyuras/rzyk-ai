# Workflow: Run Queue

Run the global runtime queue from `.rzyk-ai/queue.md` sequentially in auto mode. This can contain multiple RZYK tasks.

## Steps

1. Load queue status and select the first `pending` or resumable item.
2. Confirm each selected item satisfies Definition of Ready: repo target, scope, acceptance criteria, verification, risk flags, and agent target.
3. Process items top to bottom.
4. If multiple RZYK tasks are queued, complete or block the current task before starting the next task.
5. Before non-trivial project edits for each item, apply `workflows/worktree.md`; worktrees are recommended unless direct mode is explicit or the task is a tiny clean quick-win.
6. For each item, apply `workflows/run-slice.md` or `workflows/run-plan.md` as appropriate.
7. After any product merge/successful ship, run `workflows/janitor.md` before moving to the next queued item.
8. Stop on the first blocked task or `blocked-cleanup` by default; if `--continue-on-blocked` is explicit, skip independent blocked items and continue.
9. Record status in ignored runtime state when useful.
10. Write a final report under `.rzyk-ai/runs/<run-id>/report.md`.

## Definition Of Ready

- Repo target.
- Narrow scope.
- Acceptance criteria.
- Verification command or manual check.
- Risk flags.
- Agent target.
- Product worktree session, explicit product direct-mode reason, or `direct-main` for `rzyk-atlas`/`rzyk-ai` direct changes.

## Auto Mode

- Project repo queue items create one branch and PR per slice by default.
- Worktree isolation remains required for project repos with or without PR automation.
- Queue auto mode implies merge-on-green: wait for CI and merge only green PRs.
- `--no-pr` or `--no-merge` are explicit overrides and should only be used when safe.
- `rzyk-atlas` and `rzyk-ai` items default to direct-main commits after status/diff checks, not PRs or merge-on-green.
- `--continue-on-blocked` may continue past independent blocked items; without it, stop on first blocker.

## Review Budget

- Allow at most 3 review/fix runs after reviewer `BLOCKER` per item by default.
- After the 3rd failed review/fix run, stop and mark blocked unless the user explicitly overrides with a flag or brief.
- Avoid doom loops remains the rationale.

## Stop Conditions

- Same as `run-slice`, plus missing queue file, malformed queue item, or dependency mismatch.
- Matching active session already exists and the user has not chosen resume or cleanup.

## Final Report

Write `.rzyk-ai/runs/<run-id>/report.md` with tasks, PRs, merges, CI, failures, manual checks, and next steps. If the run blocks early, still write the report with the blocker and safe next command.
