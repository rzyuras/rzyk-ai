# Workflow: Refactor

Use when behavior should stay the same and structure should improve.

## Steps

1. Define the behavior that must remain unchanged.
2. Identify tests or checks that protect that behavior.
3. Make the smallest structural change that improves readability, reuse, or boundary clarity.
4. Avoid compatibility layers unless persisted data, shipped behavior, external consumers, or explicit requirements demand them.
5. Run relevant checks.
6. Report changed structure and verification.

## Guardrails

- No drive-by rewrites.
- No new abstractions without demonstrated reuse or clarity.
- No large refactors during urgent launch work unless they reduce immediate risk.
