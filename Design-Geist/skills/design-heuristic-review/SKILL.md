---
name: design-heuristic-review
description: >-
  Optional cross-cutting quality skill. Expert heuristic evaluation (Nielsen 10 + cognitive
  walkthrough) of the flow's hi-fi/prototype against the product's principles. Produces a
  severity-rated findings report; may annotate Figma. Operator-invoked before close.
---

# design-heuristic-review

**Cross-cutting quality (optional, operator-invoked).** Shared: `rules/tier2/ux-method-foundations.md`, `rules/tier2/error-prevention-and-trust.md`, `rules/tier2/evidence-and-sources.md`, `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`.

**Gate:** the flow's `hifi.approved == true` (usually run after `design-flow-handoff`, before `product-refresh-design-handoff`).

## Steps

1. Load the flow's hi-fi frames + `handoff.md`; identify the top 3 user tasks from the feature spec.
2. **Nielsen's 10 heuristics** evaluation across the flow's screens; note each issue with heuristic #, screen, and severity (blocker / major / minor / cosmetic).
3. **Cognitive walkthrough** (C-NNG-COGWALK) for the top 3 tasks: at each step — will the user know what to do, see the control, understand the feedback?
4. Evaluate against any product-specific principles recorded in `product-context.md` / design system.
5. Write `Design/flows/[flowSlug]/quality/heuristic-review.md` — findings table + prioritized fixes.
6. Optional: annotate Figma frames with findings (change class S — annotation only) per conventions.
7. Blocker/major findings → recommend `update-with` on the earliest affected step (do not silently patch).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Findings trace to real screens; severities justified. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `heuristic-review.md` — Nielsen 10 + cognitive walkthrough, severity-rated
- [ ] Blocker/major findings + recommended `update-with` scope
- [ ] Optional Figma annotations (if made)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (only if Figma annotated)

### How to respond
- `approved` — findings accepted; `crossCutting.heuristic.approved = true`
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.heuristic = { done: true, approved: true }`
- **Next skill:** another quality skill (`design-a11y-audit`, `design-prototype-link`), or `product-refresh-design-handoff` to close. Blocker findings → `update-with` first.

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`

### Optional paths
- Blocker/major → `update-with` (reopens the affected step) before close.
