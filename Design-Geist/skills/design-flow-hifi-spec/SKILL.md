---
name: design-flow-hifi-spec
description: >-
  Design flow step 4. Two-phase: local hi-fi + interaction spec (Phase A), then
  build Hi-Fi frames in the existing Figma file with adopted components + tokens (Phase B). G26.
---

# design-flow-hifi-spec

**Design flow step 4.** Two-phase REVIEW (G25) + G26. Shared: `rules/tier1/13-local-sketch-first.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/figma-structure.md`, `rules/tier2/component-registry.md`, `sync/FIGMA-SYNC.md`. Load `/figma-use` before Phase B.

**Gate (Phase A):** `wireframes.approved == true`. **G26:** every in-scope component is in the registry `adopted[]` (no `productPending`) — else resolve via a gated addendum first.

## Phase A — local (no Figma MCP)

1. Write `Design/flows/[flowSlug]/hifi-spec.md` — visual + interaction spec per screen, referencing adopted components, tokens, and states.
2. Write `Design/flows/[flowSlug]/interaction-spec.md` — **full motion coverage** for the flow: screen transitions, micro-interactions, entrance/exit choreography, easing curves + durations (from the adopted motion tokens/norms), loading/skeleton motion, and **reduced-motion** fallbacks per the in-scope platform's motion norm in `sync/platform-profile.md`. Motion that is part of the UX contract is specified here — not deferred.
3. Emit `LOCAL SKETCH: ready`. REVIEW (local). On `approved`: `hifi.localApproved = true`.

## Phase B — Figma (after Phase A approved)

1. Verify G25 + G26 + G-Etq.
2. Build Hi-Fi frames in the existing Hi-Fi section per `figma-page-plan.md`, instancing adopted components + referencing token variables.
3. Validate; update `figma-links.md` + ledger.

## Figma review

- Token-accurate; components are instances; conventions matched. Token mismatch vs baseline → BLOCK.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Phase A: `hifi-spec.md` + `interaction-spec.md` (local) — components/tokens/states + full motion (easing, choreography, reduced-motion)
- [ ] G26: all in-scope components adopted (none pending)
- [ ] Phase B: Hi-Fi frames in existing file; instances; token-accurate; `figma-links.md` + ledger updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Figma touched in Phase B)

### How to respond
- `approved` — continue (Phase A → auto-run Phase B; Phase B → `design-flow-handoff`)
- `revised: [feedback]` · `blocked: [reason]` · `approved — defer figma`

### After approval
- Phase A: `hifi.localApproved = true` · Phase B: `hifi.approved = true`
- **Next skill:** `design-flow-responsive` when an in-scope platform row is resizable (else `responsive.skipped`), then `design-flow-handoff`

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 4 · Flow: `[flowSlug]`

### Optional paths
- No resizable platform → skip responsive, go to `design-flow-handoff`.
