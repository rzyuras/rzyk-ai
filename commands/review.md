---
description: Run a read-only RZYK review with stack-specific reviewers.
agent: planner
model: openai/gpt-5.5
variant: high
---

Use the `review` skill when helpful. Treat `$ARGUMENTS` as the task ID, repo, branch, or review scope.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk review "$ARGUMENTS"`

Use `reviewer-laravel` for Laravel/PHP, `reviewer-rn` for React Native/Expo, `reviewer-ts` for TypeScript backend/API, and `general-reviewer` when no stack-specific reviewer clearly applies.

Review is read-only: findings first, then verdict and missing verification evidence.
