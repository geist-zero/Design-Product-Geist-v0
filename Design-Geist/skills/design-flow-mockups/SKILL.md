---
name: design-flow-mockups
description: >-
  Design flow step (optional, mid-fi). Two-phase: local mockup spec exploring visual
  direction (Phase A), then build Mockups frames in the existing Figma file with adopted
  tokens/components (Phase B). Skippable straight to hi-fi.
---

# design-flow-mockups

**Design flow step 3b (optional).** Mid-fidelity visual exploration between wireframes and hi-fi. Two-phase REVIEW (G25). Shared: `rules/tier1/13-local-sketch-first.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/figma-structure.md`, `rules/tier2/screen-composition.md`, `rules/tier2/layout-system.md`, `rules/tier2/component-registry.md`, `sync/FIGMA-SYNC.md`. Load `/figma-use` before Phase B.

**Gate (Phase A):** `wireframes.approved == true`. **Optional** — skip straight to `design-flow-hifi-spec` when visual direction is already settled by the adopted design system (`mockups.skipped = true`).

## Phase A — local (no Figma MCP)

1. Write `Design/flows/[flowSlug]/mockups.md` — visual direction per key screen: adopted color/type/imagery choices, 1–2 alternatives on high-ambiguity screens, referencing tokens by name.
2. Trade-offs (competing visual directions) → present at REVIEW, operator selects (geist-02).
3. Emit `LOCAL SKETCH: ready`. REVIEW (local). On `approved`: `mockups.localApproved = true`.

## Phase B — Figma (after Phase A approved)

1. Verify G25 + G-Etq.
2. Build Mockups frames inside the existing Mockups band per `figma-page-plan.md`, instancing adopted components + referencing token variables. No hi-fi interaction detail here.
3. Validate (`get_screenshot`); update `figma-links.md` + ledger.

## Figma review

- Token-bound (no raw hex); components are instances; naming matches conventions (`rules/tier2/screen-composition.md`). Mismatch → BLOCK.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Phase A: `mockups.md` (local) — visual direction, alternatives resolved
- [ ] Phase B: Mockups frames in existing band; instances; token-bound; `figma-links.md` + ledger updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Figma touched in Phase B)

### How to respond
- `approved` — continue (Phase A → auto-run Phase B; Phase B → `design-flow-hifi-spec`)
- `revised: [feedback]` · `blocked: [reason]` · `approved — defer figma`

### After approval
- Phase A: `mockups.localApproved = true` · Phase B: `mockups.approved = true`
- **Next skill:** `design-flow-hifi-spec`

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 3b (optional) · Flow: `[flowSlug]`

### Optional paths
- Skip: reply `approved — skip mockups` at wireframes handoff → `mockups.skipped = true`, go straight to `design-flow-hifi-spec`.
