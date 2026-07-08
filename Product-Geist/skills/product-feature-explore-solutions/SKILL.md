---
name: product-feature-explore-solutions
description: >-
  Feature step F4. Explore solution options for the feature, weighted by reuse of
  existing components/modules and impact-effort. Presents options; trade-offs BLOCK.
---

# product-feature-explore-solutions

**Feature step F4.** Shared: `rules/tier1/11-artifact-chain-and-consistency.md`, `rules/tier2/knowledge-base.md`, `.cursor/rules/geist-02-never-assume-tradeoffs.mdc`.

**Gate:** `stages.defineProblem.approved == true`.

## Steps

1. Load `problem-definition.md`, `Product/existing-features.md`, `Design/design-system/component-inventory.md`, `Product/code-structure.md`.
2. Generate 2–3 solution options. For each, note **reuse leverage** (which existing components/modules/features it builds on) and impact-effort.
3. Write `Product/features/[slug]/solution-options.md` with a recommended direction. Where two options are genuinely balanced, **BLOCK** and present the choice (geist-02) — do not pick silently.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Options must respect existing architecture + design system. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `solution-options.md` — options, reuse leverage, impact-effort, recommendation
- [ ] Any genuine trade-off surfaced as a choice, not silently decided
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (local only)

### How to respond
- `approved` — continue (auto-runs `product-feature-write-spec`)
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.exploreSolutions.approved = true`
- **Next skill:** `product-feature-write-spec`

### Where you are
- Journey: FEATURE EPIC · Step: F4 · Epic: `[feature-slug]`
