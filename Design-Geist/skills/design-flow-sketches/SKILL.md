---
name: design-flow-sketches
description: >-
  Design flow step 2 (G25). Local markdown sketches of every screen before any
  Figma MCP, plus a component gap analysis against the adopted registry and a Figma page plan.
---

# design-flow-sketches

**Design flow step 2 — G25 gate.** Shared: `rules/tier1/13-local-sketch-first.md`, `rules/tier2/figma-structure.md`, `rules/tier2/component-registry.md`, `sync/FIGMA-SYNC.md`.

**Gate:** `stages.flows.[flowSlug].bind.approved == true`. **No Figma MCP in this skill** — local md only.

## Steps

1. Sketch each screen locally (ASCII/mermaid/bullet hierarchy + state callouts) → `Design/flows/[flowSlug]/sketches/*.md`.
2. **Component gap analysis** → `sketches/component-gap.md`: for every component each screen needs, mark `adopted` (exists in registry) or `pending` (missing). Pending items seed `figma-component-registry.json` `productPending[]`.
3. **Route map** → `sketches/flow-overview.md` (screen-to-screen navigation).
4. **Figma page plan** → `sketches/figma-page-plan.md`: which **existing** page/section each screen slots into (per `figma-map.md`), matching conventions — never a new parallel structure.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Gap list complete; page plan uses existing pages. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED` and `LOCAL SKETCH: ready`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply. (Phase A — local only.)

### What to review
- [ ] Screen sketches for the whole flow
- [ ] `component-gap.md` — adopted vs pending (pending → registry `productPending`)
- [ ] `flow-overview.md` route map
- [ ] `figma-page-plan.md` slots into existing pages/conventions
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (local only — no Figma yet)

### How to respond
- `approved` — continue (auto-runs `design-flow-wireframes`; if gap list non-empty, resolve pending components via addendum first)
- `revised: [feedback]` · `blocked: [reason]` · `decompose: [screen-cluster] — [reason]`

### After approval
- `stages.flows.[flowSlug].sketches.approved = true`
- **Next skill:** `design-flow-wireframes` (Phase A/B)

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 2 (G25) · Flow: `[flowSlug]`
