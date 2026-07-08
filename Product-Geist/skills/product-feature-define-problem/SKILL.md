---
name: product-feature-define-problem
description: >-
  Feature step F3. Sharpen the feature problem statement, users, and success
  criteria, consistent with the existing product's personas and glossary.
---

# product-feature-define-problem

**Feature step F3.** Shared: `rules/tier1/11-artifact-chain-and-consistency.md`, `rules/tier2/knowledge-base.md`.

**Gate:** `stages.research.approved == true`.

## Steps

1. Load `discovery.md` + `Product/product-context.md` (personas, glossary).
2. Write `Product/features/[slug]/problem-definition.md`: problem statement, affected personas (reuse product-context personas), JTBD, success criteria/metrics. Use the product's glossary terms verbatim.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Personas + terms must match `product-context.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `problem-definition.md` (problem, personas, JTBD, success criteria)
- [ ] Terms/personas consistent with product-context
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (local only)

### How to respond
- `approved` — continue (auto-runs `product-feature-explore-solutions`)
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.defineProblem.approved = true`
- **Next skill:** `product-feature-explore-solutions`

### Where you are
- Journey: FEATURE EPIC · Step: F3 · Epic: `[feature-slug]`
