# Project Conventions

## Git

- Task IDs: `RZYK-001`, `RZYK-002`, etc.
- Branches: `feat/rzyk-001-desc`, `fix/rzyk-001-desc`, `chore/rzyk-001-desc`, or the repo's existing convention.
- Commits: lowercase conventional format when practical, preferably with `[RZYK-001]` for durable tasks.
- PR base: `main` unless the repo says otherwise.
- Stage explicit files only. Never use `git add .` or `git add -A` for ship.
- Verify `gh auth status` before push, PR, merge, or GitHub API operations.
- Use worktrees for longer queued work or dirty repo roots. Direct edits are acceptable for small personal quick-wins when the repo is clean.
- Stop on conflicts, CI failure, review `BLOCKER`, unclear requirements, or unconfirmed auth/payments/destructive data/production risk.

## Atlas

- Durable context belongs in `rzyk-atlas/`.
- `rzyk-atlas/INDEX.md` is a lightweight map, not a formal backlog.
- Small durable tasks live in `rzyk-atlas/tasks/`.
- Larger ambiguous work lives in `rzyk-atlas/shapings/`.
- Decisions that matter later live in `rzyk-atlas/decisions/`.
- Notes that do not need task status live in `rzyk-atlas/notes/`.
- Tiny throwaway quick-wins may skip atlas docs.

## Implementation

- Inspect each repo before assuming framework, package manager, test commands, or style.
- Prefer existing project conventions over generic preferences.
- Use stack-specific agents only when the target repo matches their stack.
- Use `general-dev` for small projects or unknown stacks.
- Use `docs-steward` for atlas-only updates.
