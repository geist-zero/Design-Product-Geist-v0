---
name: design-flow-bind
description: >-
  Design flow step 1. Establish the flow working context from the intake brief,
  adopted design system, and existing Figma conventions before sketching.
---

# design-flow-bind

**Design flow step 1.** Shared: `rules/tier2/knowledge-base.md`, `rules/tier2/figma-structure.md`, `sync/FIGMA-SYNC.md`.

**Gate:** `featureIntake.[epic-slug].flowSlug` set (F7b approved).

## Steps

1. Load `Design/flows/[flowSlug]/brief.md`, `sync/figma-map.md`, `figma-component-registry.json`, `sync/source-conventions.md`.
2. Confirm which existing pages/sections the flow will extend and which adopted components it reuses.
3. Write `Design/flows/[flowSlug]/context.md` — screens, reused components, target Figma page/section (existing), open questions. No Figma writes.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Reused components exist in the registry. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `context.md` — screens, reused components, target existing page/section
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (local only)

### How to respond
- `approved` — continue (auto-runs `design-flow-sketches`)
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].bind.approved = true`
- **Next skill:** `design-flow-sketches` (G25)

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 1 · Flow: `[flowSlug]`
