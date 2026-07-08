---
name: design-flow-wireframes
description: >-
  Design flow step 3. Two-phase: local wireframe spec (Phase A), then build the
  Wireframes frames in the existing Figma file reusing adopted components (Phase B).
---

# design-flow-wireframes

**Design flow step 3.** Two-phase REVIEW (G25). Shared: `rules/tier1/13-local-sketch-first.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/figma-structure.md`, `sync/FIGMA-SYNC.md`. Load `/figma-use` before Phase B.

**Gate (Phase A):** `sketches.approved == true` + all pending components resolved (`productPending` empty for in-scope) or explicitly deferred.

## Phase A — local (no Figma MCP)

1. Write `Design/flows/[flowSlug]/wireframes.md` — layout per screen, referencing adopted components + tokens by name.
2. Emit `LOCAL SKETCH: ready`. REVIEW (local paths only). On `approved`: `wireframes.localApproved = true`.

## Phase B — Figma (after Phase A approved)

1. Verify G25 + G-Etq: sketches approved, `wireframes.localApproved`, conventions + registry read.
2. Per `sync/FIGMA-SYNC.md` micro-loop: build Wireframes frames **inside the existing page/section** from `figma-page-plan.md`, **instancing** adopted components — never recreating.
3. Validate (`get_screenshot`); record node URLs in `Design/flows/[flowSlug]/figma-links.md` + ledger.

## Figma review

- Frames slot into existing pages; naming matches conventions; components are instances; tokens referenced (no off-token values). Mismatch → BLOCK.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Phase A: `wireframes.md` (local) — reused components/tokens named
- [ ] Phase B: Figma Wireframes frames in existing pages; instances not recreations; `figma-links.md` + ledger updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Figma touched in Phase B)

### How to respond
- `approved` — continue (Phase A → auto-run Phase B; Phase B → `design-flow-hifi-spec`)
- `revised: [feedback]` · `blocked: [reason]` · `approved — defer figma`

### After approval
- Phase A: `wireframes.localApproved = true` · Phase B: `wireframes.approved = true`
- **Next skill:** `design-flow-mockups` (optional mid-fi) or `design-flow-hifi-spec`

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 3 · Flow: `[flowSlug]`

### Optional paths
- `approved — skip mockups` → go straight to `design-flow-hifi-spec` (`mockups.skipped = true`).
