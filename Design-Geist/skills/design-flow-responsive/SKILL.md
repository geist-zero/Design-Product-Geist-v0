---
name: design-flow-responsive
description: >-
  Design flow step (conditional). Two-phase: local responsive/adaptive spec across the
  in-scope platform's breakpoints (Phase A), then Figma responsive annotations (Phase B).
  Runs only when a resizable platform row is in scope; else skipped.
---

# design-flow-responsive

**Design flow step 4b (conditional).** Runs when an in-scope platform row in `sync/platform-profile.md` is **resizable** (web, or an adaptive/foldable app surface). Two-phase REVIEW (G25). Shared: `rules/tier1/13-local-sketch-first.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/mobile-interaction-patterns.md`, `rules/tier2/screen-composition.md`, `rules/tier2/layout-system.md`, `sync/FIGMA-SYNC.md`. Load `/figma-use` before Phase B.

**Gate (Phase A):** `hifi.approved == true`. **Conditional:** if no in-scope platform is resizable → `responsive.skipped = true`, go straight to `design-flow-handoff`.

## Phase A — local (no Figma MCP)

1. Read the resizable platform row's breakpoint/window-size set from `platform-profile.md`.
2. Write `Design/flows/[flowSlug]/responsive.md`:
   - Breakpoint matrix (per class: layout changes, nav transform, column/grid rules).
   - Per-screen adaptive behavior; touch vs pointer target adjustments per the profile's touch-target bar.
   - Reflow rules for adopted components; content priority when space is constrained.
3. Emit `LOCAL SKETCH: ready`. REVIEW (local). On `approved`: `responsive.localApproved = true`.

## Phase B — Figma (after Phase A approved)

1. Verify G25 + G-Etq.
2. Annotate the Hi-Fi frames with responsive/adaptive behavior (or add per-breakpoint frames) in the existing file per conventions; reference token breakpoints.
3. Validate; update `figma-links.md` + ledger.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Breakpoints trace to the profile; no ad-hoc values. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Phase A: `responsive.md` — breakpoint matrix + per-screen behavior from the profile
- [ ] Phase B: Figma responsive annotations/frames; `figma-links.md` + ledger updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Figma touched in Phase B)

### How to respond
- `approved` — continue (Phase A → auto-run Phase B; Phase B → `design-flow-handoff`)
- `revised: [feedback]` · `blocked: [reason]` · `approved — defer figma`

### After approval
- Phase A: `responsive.localApproved = true` · Phase B: `responsive.approved = true`
- **Next skill:** `design-flow-handoff`

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 4b (conditional) · Flow: `[flowSlug]`

### Optional paths
- No resizable platform in scope → `approved — skip responsive` sets `responsive.skipped = true` → `design-flow-handoff`.
