# Workflow: Run Slice

Run exactly one execution-ready slice. Use the runner/autopilot agent for mechanics and cheap dev agents for implementation. Project repos create PRs automatically; `rzyk-atlas` and `rzyk-ai` default to guarded direct-to-main.

## Steps

1. Confirm Definition of Ready: repo target, scope, acceptance criteria, verification, risk flags, and agent target.
2. Stop if requirements are unclear or risk flags need confirmation.
3. Apply `workflows/worktree.md` before non-trivial project edits: use an isolated worktree unless the user explicitly says direct mode or the task is a tiny clean quick-win.
4. Stop if a matching active session exists and ask whether to resume or cleanup.
5. For project repos, use one branch for this slice inside the worktree before edits unless `--no-pr` is explicitly requested and safe.
6. Delegate product code to `laravel-dev`, `rn-dev`, or `ts-dev`; runner does not write product code.
7. Run narrow checks and stack-specific review.
8. If reviewer returns `BLOCKER`, allow up to 3 review/fix runs by default; after the 3rd failed review/fix run, stop and mark blocked unless the user explicitly overrides with a flag or brief.
9. For project repos, prepare one PR for this slice after review passes.
10. If running under `/run-queue` auto mode or `--merge-on-green` is present, wait for CI and merge only when all required checks are green.
11. After a merge or successful direct product ship, run `workflows/janitor.md` before marking the slice fully done.
12. Update runtime status under `.rzyk-ai/runs/`, `.rzyk-ai/queue.md`, or `.rzyk-ai/sessions.json` when useful.

## Definition Of Ready

- Repo target.
- Narrow scope.
- Acceptance criteria.
- Verification command or manual check.
- Risk flags.
- Agent target: `laravel-dev`, `rn-dev`, `ts-dev`, or runner-only mechanics.
- Worktree: active product session path, explicit product direct-mode reason, or `direct-main` for `rzyk-atlas`/`rzyk-ai` direct changes.

## Stop Conditions

- CI failure, merge conflict, review `BLOCKER`, unclear requirements.
- Auth, payments, destructive data, production-risk, or migration risk without explicit confirmation.
- Missing credentials or unavailable repo state.
- Target repo root is dirty or on an unexpected branch and no worktree exists.

## Guardrails

- Never merge unless running under `/run-queue` auto mode or `--merge-on-green` is explicitly present in the command or brief.
- Create product PRs by default after review passes; use `--no-pr` only when explicitly requested and safe.
- Never checkout a product branch in a repo root during AI execution.
- `rzyk-atlas` and `rzyk-ai` direct steps use direct-main guarded by status/diff and explicit file staging.
- Never continue to another slice after a blocked current slice unless the user explicitly overrides.
- Never cleanup worktrees before merge/successful ship; after merge/successful ship, janitor cleanup is mandatory before final done.
- Avoid review/fix doom loops: max 3 review/fix runs per slice/item after reviewer `BLOCKER` by default; after the 3rd failed review/fix run, stop and mark blocked unless the user explicitly overrides.
