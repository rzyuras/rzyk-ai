---
name: quick-win
description: Use for small, clear, low-risk personal project tasks that can move from brief to implementation without heavier shaping or queueing.
---

# Quick Win

Use this when the request is one repo, low risk, has clear acceptance criteria, and has a narrow verification path.

Workflow:

1. Confirm the target repo and inspect existing patterns.
2. Write a tiny brief in the response or current session state; do not force atlas docs unless the work should be remembered.
3. Implement directly in the main session or delegate to `general-dev` / stack-specific dev agent with exact scope.
4. Run the narrowest useful verification.
5. Trigger `/review` before `/ship` for meaningful code changes.

Do not use this for ambiguous, cross-project, auth/payment/security/destructive-data, production-risk, or architecture-heavy work. Route those to `/plan` or `/shape`.
