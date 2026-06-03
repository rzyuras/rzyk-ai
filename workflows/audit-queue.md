# Workflow: Audit Queue

Review `.rzyk-ai/queue.md` before a long run. This is read-only and must not mutate project repos.

## Definition Of Ready

Each runnable item needs:

- Repo target.
- Narrow scope.
- Acceptance criteria.
- Verification command or manual check.
- Risk flags.
- Agent target.

## Audit Checks

- Missing acceptance criteria, verification, risk flags, repo target, or agent target.
- Oversized slices that should be split before autopilot.
- Dependency or ordering issues.
- Likely file conflicts between adjacent slices.
- Auth, payments, destructive data, migrations, production risk, or unclear requirements.
- Items that should not run in queue auto mode, including automatic product PRs, merge-on-green, or janitor cleanup.

## Output

Return findings first, ordered by severity, with queue item references. End with a short recommendation: safe to run, run only selected items, split first, or return to `/plan` or `/shape`.
