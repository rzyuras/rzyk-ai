# Workflow: Shape

Use when work is ambiguous, product-heavy, architecture-heavy, cross-stack, or likely to create rework if coded immediately.

## Inputs

- Task ID or description.
- Relevant atlas context from slash-command injection or `.opencode/scripts/atlas-context`.
- Appetite: small fix, 1-day slice, multi-day slice, or spike.

## Steps

1. Read atlas context first: `INDEX.md`, tasks, existing shapings, architecture, decisions, and notes.
2. State the problem in one paragraph.
3. List requirements as `R0`, `R1`, `R2`.
4. Propose 1-3 solution shapes as `A`, `B`, `C`.
5. Run a fit check: which requirements each shape satisfies or violates.
6. Choose one shape or recommend a spike.
7. Define vertical slices with demoable outcomes.
8. Record open questions and no-gos.

## Output

```markdown
## Problem

## Requirements
- R0 ...

## Shapes
- A ...

## Fit Check
| Requirement | A | B | C |
|---|---|---|---|

## Selected Shape

## Slices
- V1 ...

## Atlas Updates
- Files to create/update:

## Execute Brief
- Repo targets:
- Acceptance criteria:
- Verification:
```
