# Workflow: Queue

Create or refine task queues for OpenCode-native execution. Queue state is runtime-only and belongs under ignored `.rzyk-ai/`.
`/queue` is the explicit command that may mutate `.rzyk-ai/queue.md`.

Queueing should not be the first durable record of meaningful work. If a queued item was generated from raw intake and does not already have an atlas task doc, create/update the corresponding `rzyk-atlas` task doc before finalizing the queue entry. Tiny throwaway quick-wins can skip this.

## Queue File

Preferred path from workspace root: `.rzyk-ai/queue.md`.

Recommended item format:

- ID: `RZYK-XXX` plus slice name, or a stable local label.
- Status: `pending`, `running`, `blocked`, `review`, or `done`.
- Repo: target sibling git repo, `rzyk-atlas`, or `rzyk-ai`.
- Branch: intended working branch, `TBD` until execution, or `main` for `rzyk-atlas`/`rzyk-ai` direct items.
- Worktree: expected `.worktrees/<task-or-slice>` path or active session path for project repos; `direct-main` for `rzyk-atlas`/`rzyk-ai` direct items.
- Agent: runner plus the delegated product/review agent when known.
- Acceptance: concise done criteria.
- Verification: exact checks or manual validation required.
- Automation: queue execution uses auto mode by default: product PRs, review, merge-on-green, and janitor. Overrides such as `--no-pr`, `--no-merge`, or `--continue-on-blocked` must be explicit.

## Steps

1. Normalize raw plans into one queue item per independently shippable slice.
2. Keep multiple RZYK tasks ordered by priority and dependency.
3. Ensure each meaningful project task has an atlas task doc link unless it is intentionally a tiny quick-win.
4. Mark blockers before execution starts.
5. Record explicit automation overrides only when requested; otherwise rely on queue auto mode.
6. Hand off to `/run-slice`, `/run-plan`, or `/run-queue`.

## Guardrails

- Queue creation may update `.rzyk-ai/queue.md` only through `/queue` and only when the user requested queue mutation.
- Queue creation may also create/update explicit `rzyk-atlas` task docs when a queued item lacks durable atlas context.
- Do not touch project repos while queueing.
- If scope is unclear, route back to `/plan` or `/shape`.
- Do not add `--no-pr`, `--no-merge`, or `--continue-on-blocked` unless the user explicitly requested them.
- `rzyk-atlas` and `rzyk-ai` queue items default to direct-to-main flow, not PR or merge-on-green flow.
