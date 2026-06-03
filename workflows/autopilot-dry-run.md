# Workflow: Autopilot Dry Run

Preview what `/run-plan` or `/run-queue` would do before automation mutates repos, opens PRs, waits for CI, merges, or cleans runtime state.

## Steps

1. Read `.rzyk-ai/queue.md`, supplied plan text, and recent run state.
2. List ordered tasks and slices that would run.
3. For each item, show repo, expected branch, PR behavior, merge behavior, verification, reviewer target, and stop conditions.
4. Highlight missing Definition of Ready fields and risk flags.
5. State what the dry run will not do.

## Must Not Do

- Do not edit files.
- Do not create branches or commits.
- Do not open PRs.
- Do not wait for CI.
- Do not merge.
- Do not mutate project repos or runtime state.

## Output

```markdown
## Dry Run
- Mode:
- Flags:
- Ordered items:
- PR behavior:
- Merge behavior:
- Stop conditions:
- Risks:
- Will not do:
```
