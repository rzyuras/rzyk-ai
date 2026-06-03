# Workflow: Resume

Resume runtime queue/autopilot from the first pending, running, or resumable item after checking status and blockers.

## Steps

1. Read `.rzyk-ai/pause.md`, `.rzyk-ai/queue.md`, and recent `.rzyk-ai/runs/` notes.
2. Check for blockers, dirty/unknown git state, failed CI, review `BLOCKER`, conflicts, missing credentials, or high-risk flags.
3. Select the first pending, running, or explicitly resumable queue item.
4. Re-check Definition of Ready before continuing.
5. Ask for explicit confirmation before resuming blocked or high-risk work.

## Guardrails

- Do not skip the paused/current item to start unrelated work unless the user explicitly says so.
- Product PRs are automatic after review passes unless `--no-pr` is explicit and safe.
- Do not merge unless resuming queue auto mode or `--merge-on-green` is explicit.
- Do not resume if Definition of Ready is incomplete.

## Output

Return selected item, blockers, required confirmations, and the exact next safe command.
