# Workflow: Status

Report runtime queue and autopilot state without mutating project repos.

## Read

- `.rzyk-ai/queue.md` for queued items.
- `.rzyk-ai/sessions.json` for active worktree sessions.
- `.rzyk-ai/runs/` for recent slice/run notes.
- Git status only when needed to identify blocked mechanics.

## Output

```markdown
## Queue
- Current:
- Next:
- Blocked:

## Runs
- Latest:

## Sessions
- Active:
- Blocked:

## Next Safe Action
- Command:
```

## Guardrails

- Do not mark work done unless verification and review evidence exists.
- Do not infer PR/merge permission from status; automation flags must be explicit in the run command or brief.
