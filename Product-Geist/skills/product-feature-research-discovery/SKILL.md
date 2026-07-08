---
name: product-feature-research-discovery
description: >-
  Feature step F2. Feature-scoped discovery for a feature on an existing product,
  grounded in the reconstructed knowledge base (existing-features, product-context) and code baseline.
---

# product-feature-research-discovery

**Feature step F2.** Shared: `rules/tier1/11-artifact-chain-and-consistency.md`, `rules/tier2/knowledge-base.md`.

**Gate:** `stages.bind.approved == true` in `feature-state.json`.

## Steps

1. Load `feature-brief.md`, `Product/existing-features.md`, `Product/product-context.md`, `Product/code-structure.md`.
2. Research the problem space (internet + internal Confluence + code baseline). Anchor findings to **what already ships** — do not propose rebuilding existing capability.
3. Write `Product/features/[slug]/discovery.md` (findings, existing-behavior notes, constraints from the code baseline, open questions).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`. Ensure findings do not contradict `existing-features.md`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `discovery.md` grounded in existing product reality
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (local only)

### How to respond
- `approved` — continue (auto-runs `product-feature-define-problem`)
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.research.approved = true`
- **Next skill:** `product-feature-define-problem`

### Where you are
- Journey: FEATURE EPIC · Step: F2 · Epic: `[feature-slug]`
