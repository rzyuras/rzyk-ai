# Workflow: Execute

Use after task context, acceptance criteria, and verification are clear. Raw intake belongs in `/plan`; deeper ambiguous work belongs in `/shape`. Quick-wins may arrive directly from `/plan`.

## Modes

- Trivial: one small edit, main session can implement directly.
- Standard: analyst decomposes, dev agents implement bounded tasks.
- Slice: approved atlas slice plan exists; execute that slice without re-planning unless stale.

## Steps

1. From slash commands, use injected `.opencode/scripts/rzyk` output. In terminal fallback, run `.opencode/scripts/rzyk check` and `.opencode/scripts/rzyk context <task>`.
2. Confirm repo target, stack, and likely verification commands by inspecting the target repo.
3. Confirm the brief is already written and execution-ready; otherwise route to `/plan` or `/shape` only if the missing decision blocks safe execution.
4. For non-trivial implementation in a project repo, apply `workflows/worktree.md`; use an isolated worktree unless the user explicitly says direct mode or the task is a tiny clean quick-win.
5. Inspect existing patterns before editing.
6. Delegate Laravel work to `laravel-dev`, TypeScript backend/API work to `ts-dev`, React Native/Expo work to `rn-dev`, and unknown/small-stack work to `general-dev` only with exact file/path scope.
7. Keep implementation agents cheap and bounded.
8. Run local narrow checks per repo.
9. For `rzyk-atlas` and `rzyk-ai` direct changes, use guarded status/diff and explicit file staging if shipping.
10. Summarize changed files, verification, product worktree/session path or atlas direct-main path, and residual risks.
11. Trigger review before ship. Review remains mandatory for product changes even when local checks pass.

## Guardrails

- Do not edit unrelated repos.
- Do not checkout branches in dirty project repo roots during AI implementation.
- Stop if the target repo root is dirty or branch-mismatched and no worktree exists.
- Do not require atlas worktrees/PRs unless explicitly requested or the docs change is huge, risky, or cross-repo coordinated.
- Do not stage, commit, push, or create PRs.
- Do not broaden scope without updating the plan.
- Do not skip review just because tests pass.
