# Workflow: Doctor

Preflight the OpenCode-native RZYK runtime before long runs.

## Checks

- `.opencode` symlink points at `rzyk-ai`.
- Expected sibling repos exist.
- Runtime git state is clean or known.
- `.rzyk-ai/sessions.json` parses when present.
- Active sessions point at existing worktrees and project repo roots are not used for branch execution.
- Hooks are executable.
- `opencode.json` parses as JSON.
- `gh auth` is available without printing tokens, and the active GitHub account for RZYK repos is `rzyuras`.
- CI can be checked after PR creation.
- Configured models are visible for operator review.

## Output

Return a concise go/no-go summary with required failures first, then warnings, then next safe command.

## Guardrails

- Do not print secrets or tokens.
- Do not mutate project repos.
- Treat missing hooks, invalid JSON, or missing `.opencode` link as required fixes before long runs.
