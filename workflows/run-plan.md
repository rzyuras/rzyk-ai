# Workflow: Run Plan

Run all slices in one approved plan sequentially. This is not an intake workflow; use `/plan` first for raw ideas.

## Steps

1. Read the approved plan and identify ordered slices.
2. Confirm every slice satisfies Definition of Ready: repo target, scope, acceptance criteria, verification, risk flags, and agent target.
3. Before non-trivial project edits for each slice, apply `workflows/worktree.md`; worktrees are recommended unless direct mode is explicit or the task is a tiny clean quick-win.
4. For each slice, apply `workflows/run-slice.md`.
5. Stop on the first blocked slice by default.
6. For project repos, keep one branch/PR/worktree session per slice by default.
7. Continue to the next slice only after local verification and review pass, after merge if `--merge-on-green` is present or the plan is running under queue auto mode, and after janitor cleanup succeeds or records `blocked-cleanup`.
8. Write a final report under `.rzyk-ai/runs/<run-id>/report.md`.

## Definition Of Ready

- Repo target.
- Narrow scope.
- Acceptance criteria.
- Verification command or manual check.
- Risk flags.
- Agent target.
- Product worktree session, explicit product direct-mode reason, or `direct-main` for `rzyk-atlas`/`rzyk-ai` direct changes.

## Guardrails

- Do not re-plan broad work mid-run; stop and return to `/plan` or `/shape` if the plan is stale.
- Do not batch unrelated slices into one PR.
- Do not checkout branches in project repo roots; use `.worktrees/<task-or-slice>`.
- `rzyk-atlas` and `rzyk-ai` direct steps use direct-main guarded by status/diff and explicit file staging.
- Do not cleanup worktrees until PR merge or successful ship; once merged/successful, cleanup is mandatory before final done/next slice.
- Do not skip review between slices.
- Allow at most 3 review/fix runs after reviewer `BLOCKER` per slice by default. After the 3rd failed review/fix run, stop and mark blocked unless the user explicitly overrides with a flag or brief. Avoid doom loops remains the rationale.

## Final Report

Write `.rzyk-ai/runs/<run-id>/report.md` with tasks, PRs, merges, CI, failures, manual checks, and next steps. If the run blocks early, still write the report with the blocker and safe next command.
