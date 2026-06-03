# Workflow: Pause

Pause runtime queue/autopilot using ignored state under `.rzyk-ai/` only.

## Steps

1. Write or confirm `.rzyk-ai/pause.md` with status, reason, and timestamp.
2. Report the currently running or next queue item if known.
3. State that no project repo mutation, PR creation, merge, or CI waiting should continue while paused.

## Guardrails

- Only write under `.rzyk-ai/`.
- Do not edit project repos.
- Do not mark work done because it was paused.
- Do not resume automatically.

## Output

Return the pause file path, reason, current item if known, and next safe command: `/resume` or `/status`.
