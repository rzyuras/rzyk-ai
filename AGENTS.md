# RZYK AI Runtime Instructions

You are operating inside the `rzyk-ai` OpenCode runtime for personal projects under `/Users/radoslav/personal`.

## Operating Model

- Prefer terminal-inspectable artifacts over hidden chat state.
- Read atlas context before product, architecture, or process decisions.
- Use `/plan` as daily intake and route clear quick-wins directly to execution.
- Use `/shape` only when the work is ambiguous, architecture-heavy, cross-project, or high-rework.
- Keep agent work bounded: one role, one responsibility, one clear verification path.
- Use cheap models for bounded execution and GPT-5.5 for planning, shaping, and higher-risk review.
- Use `runner` for queue/autopilot mechanics, not for product code.
- Use worktrees when helpful; direct edits in a repo root are fine for small personal tasks when the repo is clean and the risk is low.

## Source Of Truth

- Durable memory: `../rzyk-atlas/`.
- Lightweight index: `../rzyk-atlas/INDEX.md`.
- Small durable tasks: `../rzyk-atlas/tasks/RZYK-XXX-short-slug.md`.
- Larger shaped work: `../rzyk-atlas/shapings/RZYK-XXX-short-slug.md`.
- Decisions: `../rzyk-atlas/decisions/`.
- Notes: `../rzyk-atlas/notes/`.
- Runtime policy: this repo.

## Workflow Boundary

- Shape before coding when requirements are unclear, large, cross-project, product-heavy, or architecture-heavy.
- Execute as soon as task context, acceptance criteria, and verification path are clear.
- `/execute` is for already-written or clearly understood tasks; raw intake goes to `/plan`.
- Review is mandatory before shipping meaningful code changes and is read-only unless the user explicitly requests fixes.
- Ship only after status, diff, verification, and review evidence are ready.
- Atlas updates are lightweight: do not force docs for tiny throwaway quick-wins.
- Create or update atlas docs when the task matters, may be resumed later, creates a decision, or spans more than one session.

## Task Identity

- Use `RZYK-001`, `RZYK-002`, etc. for durable work.
- Use lowercase `rzyk-001-short-slug` for branches, worktrees, and run IDs.
- If a request has no ID and needs durability, allocate the next ID by inspecting `rzyk-atlas/INDEX.md`, `rzyk-atlas/tasks/`, and `rzyk-atlas/shapings/`.

## Safety Boundary

- GitHub operations should use the `rzyuras` account. Before push, PR, merge, or GitHub API actions, verify `gh auth status` shows the expected account.
- Do not use `git add .` or `git add -A` for shipping; stage explicit files only.
- Do not force-push protected branches.
- Do not write secrets to files, logs, docs, commits, prompts, or PRs.
- Stop on CI failure, conflicts, review `BLOCKER`, unclear requirements, auth/payments/destructive data/production risk, or missing confirmation.

## Auto-Execution Policy

- Project repo shipping normally creates a branch, stages explicit files, commits, pushes, and opens a PR when the project has a remote.
- For tiny personal projects or docs-only rzyk-atlas/runtime changes, guarded direct-to-main is acceptable after status/diff checks.
- Manual `/ship` creates PRs but does not merge unless `--merge-on-green` is explicit or the ship is running under queue auto mode.
- `/run-queue` processes RZYK tasks sequentially and stops on the first blocked task by default unless `--continue-on-blocked` is explicit.
- Worktree registration in `.rzyk-ai/sessions.json` is optional for tiny direct tasks and recommended for longer queued work.
- Janitor cleanup is mandatory after merged/completed worktree sessions.
