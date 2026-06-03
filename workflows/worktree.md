# Workflow: Worktree

Product execution uses isolated git worktrees by default so parallel AI sessions do not overwrite each other. Never checkout branches in project repo roots during AI sessions.

## Applies To

- `/run-slice`, `/run-plan`, `/run-queue`, and implementing `/execute` work.
- Project repos: any sibling git repo under `/Users/radoslav/personal/` except `rzyk-ai` and `rzyk-atlas`.
- `rzyk-atlas` is documentation source of truth and uses direct docs mode by default, not product worktree mode.
- `rzyk-ai` uses direct-to-main mode by default, not product worktree mode.

## Path Mapping

- `<repo>/.worktrees/<task-or-slice>`

## Direct Mode Exception

`rzyk-atlas` documentation changes and `rzyk-ai` runtime changes normally happen directly on `main` after inspecting status and diff. Pull or rebase safely before committing when the branch is behind, stage explicit files only, then use an explicit commit and push to `main`. Do not use broad staging.

Use a worktree or PR for `rzyk-atlas` or `rzyk-ai` only when the user explicitly requests it, or when the change is huge, risky, or coordinated with cross-repo product work.

Autopilot/product runs may include atlas update steps, but those happen after product PR/merge evidence is known as direct docs commits, not separate atlas PRs, unless explicitly requested.

## Create Or Resume Rules

1. Identify task or slice label and target repo before product edits.
2. Read `.rzyk-ai/sessions.json` and inspect existing `.worktrees/` candidates.
3. If a matching session exists, stop and ask whether to resume it or cleanup first.
4. If no session exists, create a branch in a new worktree path, never by checking out in the repo root.
5. Register the session in `.rzyk-ai/sessions.json` before implementation begins.
6. For direct mode, require explicit user wording such as `direct mode` and record why isolation was skipped.

## Registry Shape

Preferred `.rzyk-ai/sessions.json` shape:

```json
{
  "sessions": [
    {
      "id": "RZYK-060-slice-a",
      "task": "RZYK-060",
      "slice": "slice-a",
      "repo": "example-project",
      "branch": "feat/rzyk-001-slice-a-desc",
      "worktree": "/Users/radoslav/personal/example-project/.worktrees/rzyk-001-slice-a",
      "runId": "2026-06-03-rzyk-001-slice-a",
      "status": "active",
      "createdAt": "2026-05-22T00:00:00Z",
      "updatedAt": "2026-05-22T00:00:00Z"
    }
  ]
}
```

## Branch Names

Use `feat|fix|chore|hotfix/RZYK-XXX[-slice]-desc`, lowercase where practical. Keep one branch per slice for queued/autopilot execution.

## Guardrails

- Stop if target repo root is dirty or on an unexpected branch and no worktree exists.
- Do not mutate project repos from `scripts/rzyk worktree`; it is inspect-only until future explicit flags exist.
- Cleanup only after PR merge or successful ship, never before.
- Do not require worktree isolation for `rzyk-atlas`/`rzyk-ai` direct changes by default.
