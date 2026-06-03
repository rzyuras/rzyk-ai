---
name: review
description: Use via `/review` or automatically for read-only review of Laravel backend, legacy TypeScript backend/API, mobile, atlas, or cross-stack RZYK diffs.
---

# Review

Follow `workflows/review.md`. The `/review` slash command injects the matching workflow prompt and atlas context.

Use `reviewer-laravel` for Laravel backend changes, `reviewer-ts` for TypeScript backend/API changes, `reviewer-rn` for React Native/Expo changes, and `general-reviewer` when no stack-specific reviewer applies. Do not fix findings during review.
