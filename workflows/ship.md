# Workflow: Ship

Use only after implementation, review, and quality evidence are ready.

`rzyk-atlas` and `rzyk-ai` ship use direct-to-main flow by default. Product ship uses the PR/worktree flow below.

## Steps

1. Inspect branch, status, diff, recent commits, and upstream.
2. Verify GitHub auth before any remote operation: all RZYK repos must use `rzyuras`. Run `gh auth status`; if another account is active, switch to `rzyuras` or stop with an auth blocker.
3. Refuse to ship project repos from `main` or `master`; allow guarded direct-to-main for `rzyk-atlas` and `rzyk-ai`.
4. Confirm review findings are resolved or explicitly accepted.
5. Run `.opencode/scripts/rzyk gate <repo>` for final checks when final validation is requested.
6. Confirm atlas update needs.
7. Prepare explicit file staging recommendations only.
8. Draft a lowercase conventional commit message with `[RZYK-XXX]` when relevant.
9. Draft PR text using `templates/pr-body.md`.
10. When explicitly invoked with `/ship` or auto-triggered after implementation+review, execute staging, commit, and push. Project repos create PRs by default; `rzyk-atlas` and `rzyk-ai` push direct-to-main by default. Only skip execution if the user explicitly says "do not ship" or "draft only".
11. After PR merge or successful product ship, immediately run the janitor cleanup gate (`workflows/janitor.md`) for the task/session. Do not leave cleanup as an optional follow-up.
12. Do not mark the product run fully done until janitor succeeds or records `blocked-cleanup` with exact evidence.
13. Record remaining risks in the session notes or final response.

## Direct-Main Ship

For `rzyk-atlas` and `rzyk-ai` changes, inspect status, diff, recent commits, and upstream on `main`. Pull or rebase safely if needed, stage only explicit files, use an explicit commit, and push directly to `main` after guarded checks. Do not use broad staging. Use a worktree or PR only when explicitly requested or when the change is huge, risky, or cross-repo coordinated.

## PR Body

Use `templates/pr-body.md`.

## Guardrails

- Never use `git add .` or `git add -A`.
- Use GitHub account `rzyuras` for all RZYK remote operations; never push or create PRs with another active `gh` account.
- Never force-push protected branches.
- When executing product ship workflow: create feature branch, stage only explicit files, commit, push, create PR automatically. User must explicitly say "do not ship" or "draft only" to prevent execution.
- Manual `/ship` does not merge by default; merge only when `--merge-on-green` is explicit or ship is running under queue auto mode.
- Never cleanup worktrees before PR merge or successful ship; after merge/successful ship, cleanup is mandatory via `workflows/janitor.md` or `workflows/cleanup-worktree.md`.
- Direct-main `rzyk-atlas`/`rzyk-ai` commits are not product ships and do not require product worktree cleanup.
