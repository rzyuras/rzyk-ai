# Workflow: Janitor

Required cleanup workflow for merged product PRs and successful product ships.

Janitor cleans product worktrees and ignored runtime state after ship. It should run automatically as housekeeping. It is not implementation and must not edit product code.

## Required Trigger

Run janitor immediately after:

- a product PR is merged via queue auto mode, `--merge-on-green`, or manual merge confirmation;
- a direct product ship is explicitly marked successful;
- `/status` or `/resume` finds merged/completed sessions still registered under `.rzyk-ai/sessions.json`.

Do not treat cleanup as optional. A product run is not fully done until janitor succeeds or records a `blocked-cleanup` reason with exact evidence. Ask the user only when cleanup would require an unsafe or destructive override.

## Eligibility

- PR is merged, or direct ship is explicitly successful.
- Worktree path is an exact registered path under `<repo>/.worktrees/<task-or-slice>`.
- Branch is merged into intended base, or remote PR is merged and branch head matches the merged PR head.
- Session status is `completed`, `done`, `review`, `merged`, or equivalent successful state. Never clean `running`, `blocked`, or unknown sessions.
- Working tree dirtiness from unrelated changes does NOT block cleanup of a merged PR's worktree/branch.

## Steps

1. Load `.rzyk-ai/sessions.json`, `.rzyk-ai/queue.md`, and relevant `.rzyk-ai/runs/<run-id>/report.md`.
2. Identify target sessions by task/PR/branch/run id.
3. Verify merge/success evidence with `gh pr view` or deterministic local evidence.
4. Verify the worktree path is inside the expected project repo `.worktrees/` directory. Working tree cleanliness check is OPTIONAL — a merged PR can be cleaned even if unrelated changes exist in the working tree.
5. From the project repo root, run `git worktree remove <exact-worktree-path>`.
6. Run `git worktree prune` for that project repo.
7. Delete the local branch if it is safely merged. If currently checked out to that branch, switch to `main` first, then delete. Delete the remote branch if the PR is merged and the remote branch still exists.
8. Clean runtime state:
   - remove the session from active `.rzyk-ai/sessions.json`, or mark it `cleaned` if history retention is needed;
   - mark matching queue item `done`/`cleaned` or remove it from pending/running sections;
   - append cleanup evidence to the run report when a run id exists.
9. If any check fails, stop and mark `blocked-cleanup` with exact reason and safe next command.

## Guardrails

- Never remove project repo roots or `.worktrees/` parent directories.
- Cleanup of merged PR worktrees is allowed even if the working tree has unrelated uncommitted changes. Only block if the specific PR branch has unmerged commits.
- Never cleanup unmerged PRs/branches.
- Never use broad deletion. Prefer `git worktree remove`; do not use `rm -rf` for normal cleanup.
- Never delete branches with unmerged commits unless the user explicitly overrides after seeing the blocker.
- Direct-main `rzyk-atlas`/`rzyk-ai` commits do not create product worktrees and normally require no janitor work.

## Output

```markdown
## Janitor Result
- Status: cleaned | blocked-cleanup
- Task/PR:
- Worktrees removed:
- Branches deleted/preserved:
- Queue changes:
- Session changes:
- Run report updates:
- Blockers:
- Next command:
```
