# Workflow: Plan

Daily intake command for raw ideas, RZYK IDs, pasted bugs, and mixed task lists. Use GPT-5.5 for judgment. Prefer fast handoff to execution when the work is a clear quick-win.

Default behavior: when `/plan` turns raw intake into an actionable RZYK task or slice, persist durable task context in `rzyk-atlas` when it will help future work. Quick-wins may proceed directly to execution with a lightweight brief when scope, acceptance criteria, and verification are clear.

## Classify

- Quick-win: one repo, low risk, clear acceptance criteria, narrow verification, no product ambiguity.
- Shape: ambiguous, product-heavy, architecture-heavy, cross-stack, or requires tradeoff selection.
- Debug: pasted error, failing test, broken screen, API failure, production symptom.
- Refactor: behavior-preserving cleanup or boundary tightening.
- Execution-ready: already has scope, acceptance criteria, repo target, and verification.

## Steps

1. Read injected atlas context and likely repo targets.
2. Split unrelated tasks into separate RZYK entries or slices.
3. Apply the quick-win rule before sending work to `/shape`.
4. For quick-wins, produce the lightweight execution brief and continue to `/execute` or `/run-slice` unless the user asked for plan-only output.
5. For ambiguous, product-heavy, architecture-heavy, cross-stack, or high-rework work, route to `/shape`; if shaping resolves the decision and risk stays low, execution may continue immediately from the shaped brief.
6. Stop and ask one question only when a decision blocks safe execution.
7. If a durable actionable task is produced, create or update its atlas task doc:
   - If intake already has a `RZYK-XXX`, update/link that existing atlas task when appropriate.
   - If intake has no ID, allocate the next `RZYK-XXX` by inspecting `rzyk-atlas/INDEX.md`, `rzyk-atlas/tasks/`, and `rzyk-atlas/shapings/`.
   - Create a lightweight task doc at `rzyk-atlas/tasks/RZYK-XXX-short-slug.md` with status, surface, problem, outcome, files/areas, acceptance criteria, verification, risks, and next command.
   - Add or update the corresponding TODO entry in `rzyk-atlas/INDEX.md` with a link to the task doc.
   - Do not automatically commit or push atlas from `/plan` unless the user explicitly asks or the workflow already includes shipping.
   - Never use broad staging and never push project repos from `/plan`.
8. Produce an execution-ready brief or a small slice list suitable for `/queue`, `/run-slice`, or `/run-plan`, including the atlas doc path when one was created.

## Output

```markdown
## Intake Decision
- Route: quick-win | shape | debug | refactor | execution-ready
- Why:

## Brief Or Slices
- Atlas task:
- Slice:
- Repo target:
- Acceptance criteria:
- Verification:
- Risks/blockers:

## Next Command
- /execute ... | /run-slice ... | /queue ... | /shape ... | /debug ... | /refactor ...
```

## Guardrails

- Do not write product code inside the planning step; hand off to `/execute`, `/run-slice`, or the proper dev agent when proceeding immediately.
- Do not create product branches, product commits, PRs, or queue files unless explicitly asked.
- Atlas task docs created by `/plan` are not automatically shipped unless explicitly requested.
- Escalate auth, payments, destructive data, security, and production-risk work to shape or explicit confirmation.
