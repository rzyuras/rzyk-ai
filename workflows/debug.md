# Workflow: Debug

Use when a pasted error, failing test, broken screen, API issue, or production symptom needs diagnosis.

## Steps

1. Restate the symptom and expected behavior.
2. Identify the smallest reproducible path.
3. Inspect logs, tests, and code paths closest to the symptom.
4. Form one primary hypothesis and one fallback hypothesis.
5. Apply the smallest fix that addresses root cause.
6. Verify with the narrowest reliable command.
7. Document residual risk if the issue cannot be fully reproduced.

## Guardrails

- Do not rewrite adjacent code unless it directly blocks the fix.
- Do not mask errors silently.
- Do not call the issue fixed without reproduction or a reason reproduction is impossible.
