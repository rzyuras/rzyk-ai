# Workflow: Review

Use for independent read-only review after implementation or when assessing an existing diff.

## Steps

1. Inspect `git status`, `git diff`, and recent commits in the target repo.
2. Identify changed stacks: Laravel/PHP, React Native/Expo, TypeScript backend/API, rzyk-atlas/docs, or unknown-stack.
3. Use `reviewer-laravel` for Laravel/PHP changes.
4. Use `reviewer-ts` for TypeScript backend/API changes.
5. Use `reviewer-rn` for React Native/Expo changes.
6. Use `general-reviewer` when no stack-specific reviewer clearly applies.
7. Add contract review manually when cross-project/API/realtime/auth payloads changed.
8. Findings first, ordered by severity.
9. Do not fix issues during review.

## Output

```markdown
## Findings
- BLOCKER path:line - issue and required fix
- WARNING path:line - risk and suggested fix
- NIT path:line - minor improvement

## Verdict
APPROVED | CHANGES REQUESTED

## Verification Reviewed
- Commands inspected:
- Missing evidence:
```
