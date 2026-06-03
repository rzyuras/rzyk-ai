# Runtime Notes

## Slash Commands First

Run OpenCode from `/Users/radoslav/personal` after creating:

```text
.opencode -> rzyk-ai/
```

Use slash commands as the main developer loop:

- `/shape RZYK-XXX`: shape ambiguous work with atlas context.
- `/doctor`: preflight `.opencode`, models, auth, git state, repos, hooks, CI access, and config validity before long runs.
- `/plan RZYK-XXX or raw idea`: daily intake; classify quick-win, shaping, debug, refactor, or execution-ready slices.
- `/queue <plan-or-slices>`: create/update ignored runtime queue state in `.rzyk-ai/queue.md`.
- `/audit-queue`: read-only audit of `.rzyk-ai/queue.md` readiness, risk, order, size, and likely conflicts.
- `/autopilot-dry-run`: preview what `/run-plan` or `/run-queue` would do before automation mutates repos; no mutation.
- `/worktree <task> [repo]`: inspect/create/list worktree session candidates; script output is inspect-only.
- `/run-slice <slice>`: run one execution-ready slice.
- `/run-plan <plan>`: run all slices in one approved plan sequentially.
- `/run-queue [flags]`: run the global queue in auto mode, stopping on the first blocked task by default.
- `/status`: show queue/run state and next safe action.
- `/pause <reason>`: pause runtime queue/autopilot by writing `.rzyk-ai/` state only.
- `/resume`: resume from the first pending, running, or resumable queue item after blocker checks.
- `/cleanup-worktree <task>`: inspect cleanup candidates after PR merge or successful ship.
- `/execute RZYK-XXX`: execute already-written bounded work only.
- `/review RZYK-XXX`: run read-only stack-specific review.
- `/ship RZYK-XXX`: check readiness, then product branch/commit/push/PR automatically; direct-main for `rzyk-atlas`/`rzyk-ai`.
- `/debug <symptom>`: diagnose errors, failures, broken screens, API issues, or production symptoms.
- `/refactor <scope>`: perform behavior-preserving structural cleanup.
- `/context RZYK-XXX`: print atlas context and likely repo targets.
- `/check`: verify runtime assumptions.

The command files live in `.opencode/commands/` and inject `.opencode/scripts/rzyk` output where useful. Natural language requests should use the same skills automatically when the intent is clear.

## Terminal Fallback

Important operations have shell entry points:

- `.opencode/scripts/rzyk check`: verify runtime assumptions.
- `.opencode/scripts/rzyk doctor`: preflight long-run prerequisites.
- `.opencode/scripts/rzyk context RZYK-XXX`: print atlas context.
- `.opencode/scripts/rzyk plan RZYK-XXX`: print daily intake workflow.
- `.opencode/scripts/rzyk queue RZYK-XXX`: print queue workflow.
- `.opencode/scripts/rzyk audit-queue`: print queue audit workflow and queue snapshot.
- `.opencode/scripts/rzyk autopilot-dry-run`: print non-mutating autopilot preview workflow and queue snapshot.
- `.opencode/scripts/rzyk worktree RZYK-XXX [repo]`: print worktree workflow plus matching sessions and candidates; does not create.
- `.opencode/scripts/rzyk run-slice <slice>`: print single-slice runner workflow.
- `.opencode/scripts/rzyk run-plan <plan>`: print approved-plan runner workflow.
- `.opencode/scripts/rzyk run-queue [flags]`: print global queue runner workflow.
- `.opencode/scripts/rzyk status`: print deterministic queue/run status plus status workflow.
- `.opencode/scripts/rzyk pause <reason>`: write pause state under `.rzyk-ai/` and print pause workflow.
- `.opencode/scripts/rzyk resume`: print resume workflow and runtime state.
- `.opencode/scripts/rzyk cleanup-worktree RZYK-XXX`: print cleanup workflow plus matching sessions and candidates; does not remove.
- `.opencode/scripts/rzyk shape RZYK-XXX`: print a shape prompt.
- `.opencode/scripts/rzyk execute RZYK-XXX`: print an execute prompt.
- `.opencode/scripts/rzyk review RZYK-XXX`: print a review prompt.
- `.opencode/scripts/rzyk ship RZYK-XXX`: print a ship prompt.
- `.opencode/scripts/rzyk gate atlas|<repo>|all`: run conventional quality gates.

These commands are intended as fallback or automation entry points, not the primary daily OpenCode loop.

## Hook Policy

`hooks/opencode-hooks.mjs` bridges OpenCode tool hooks to shell scripts.

- Destructive action guard is always active when the plugin loads.
- Post-edit validation is opt-in with `RZYK_ENABLE_POST_EDIT_VALIDATION=1` to keep normal editing low-friction.
- Atlas checks are explicit via `hooks/atlas-sync-check.sh` and workflow scripts.

## State

Runtime state belongs in ignored directories such as `.rzyk-ai/` or `.opencode-state/`, not in prompts or committed generated logs.

Preferred queue state from workspace root:

- `.rzyk-ai/queue.md`: ordered queue with pending/running/blocked/review/done entries.
- `.rzyk-ai/sessions.json`: active worktree/run registry.
- `.rzyk-ai/runs/`: per-slice run notes, verification evidence, review results, PR/CI state.
- `.rzyk-ai/pause.md`: pause marker written by `/pause` and checked by `/resume`.

Queue state is not committed. It may mention task IDs, branches, commands, and non-secret status. Do not write secrets, credentials, tokens, or private production data into runtime state.

Autopilot is fast-by-default and strict-on-risk:

- Product branches and PRs are created by default after review passes.
- `/run-queue` auto mode implies merge-on-green; outside queue mode, merge requires explicit `--merge-on-green`.
- `/doctor`, `/audit-queue`, and `/autopilot-dry-run` should be used before long autopilot runs.
- CI failure, conflicts, review `BLOCKER`, unclear requirements, auth/payments/destructive data/prod risk, or missing confirmation blocks the current item.
- `/run-queue` processes multiple RZYK tasks sequentially and stops on the first blocked task by default unless `--continue-on-blocked` is explicit.
- Run-plan and run-queue write final reports under `.rzyk-ai/runs/<run-id>/report.md` with tasks, PRs, merges, CI, failures, manual checks, and next steps.
- Review/fix loops are capped at 3 review/fix runs per slice/item after reviewer `BLOCKER` by default; after the 3rd failed review/fix run, stop and mark blocked unless the user explicitly overrides. Avoid doom loops remains the rationale.

## Worktree Isolation

Product execution uses git worktrees by default for non-trivial queued work. `/run-slice`, `/run-plan`, `/run-queue`, and implementing larger `/execute` tasks should work from an isolated `.worktrees/<task-or-slice>` path unless the user explicitly says `direct mode` or the task is a tiny clean quick-win.

Product worktree root pattern:

- `/Users/radoslav/personal/<repo>/.worktrees/<task-or-slice>`

Never checkout branches in project repo roots during AI sessions. If a matching session already exists in `.rzyk-ai/sessions.json`, stop and ask whether to resume or cleanup. Cleanup happens only after PR merge or successful ship.

`rzyk-atlas` is documentation source of truth and uses direct-to-main docs flow by default. `rzyk-ai` also defaults to direct-to-main flow. Direct changes normally check status/diff, safely pull or rebase if needed, stage explicit files only, commit explicitly, and push to `main`. Use a worktree or PR only when the user explicitly requests it, or when the change is huge, risky, or cross-repo coordinated. Product autopilot runs may include atlas update steps after product PR/merge evidence is known, but those atlas steps are direct docs commits by default.
