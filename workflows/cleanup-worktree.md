# Workflow: Cleanup Worktree

Cleanup removes only completed or merged worktree sessions. It is never part of implementation, but it is mandatory after product PR merge or successful product ship. Prefer `workflows/janitor.md` for full post-ship cleanup of worktrees plus `.rzyk-ai` queue/session state.

Direct-main `rzyk-atlas`/`rzyk-ai` work does not normally create worktrees and does not need cleanup. If the user explicitly requested a worktree/PR, clean it up only under the same completed or merged rules below.

## Eligibility

- PR is merged, or ship is explicitly marked successful.
- Worktree is clean.
- Branch is merged into its intended base or intentionally preserved by the user.
- Session status in `.rzyk-ai/sessions.json` is `done`, `merged`, or otherwise confirmed complete.

## Steps

1. Inspect matching entries in `.rzyk-ai/sessions.json` and matching `.worktrees/` paths.
2. Verify the worktree git status is clean.
3. Verify the branch/PR was merged or ask for confirmation if evidence is incomplete.
4. Remove only the confirmed clean worktree via `git worktree remove <exact-path>`.
5. Delete only safe merged local/remote branches.
6. Deregister or mark the session `cleaned` in `.rzyk-ai/sessions.json`.
7. Mark matching queue entries `done`/`cleaned` or remove them from active sections.
8. Append cleanup evidence to the run report if a run id exists.

## Safeguards

- Do not cleanup active, blocked, dirty, unmerged, or unknown sessions.
- Do not cleanup from `/run-slice`, `/run-plan`, `/run-queue`, or implementing `/execute`.
- Do not remove project repo roots or `.worktrees/` parents.
- If unsure, stop and mark `blocked-cleanup` with the safest manual command instead of deleting.
