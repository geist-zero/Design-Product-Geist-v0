---
name: adapt-recon-design
description: >-
  Journey ADAPT step A3. Extract the existing design system from the product's
  Figma file and code UI — tokens (three-layer), component inventory, page/section
  structure, naming conventions. Drafts figma-map + design-system docs, then STOPS for confirmation.
---

# adapt-recon-design

**ADAPT step A3.** Reconstructs the design system that already ships. Shared: `rules/tier2/figma-structure.md`, `rules/tier2/knowledge-base.md`, `rules/tier1/13-local-sketch-first.md`, `sync/FIGMA-SYNC.md`.

**Gate:** `stages.adapt.reconProduct.approved == true` (product recon confirmed first).

**Principle:** extracted tokens/components are a **starter baseline, not authority** (per best practice — extraction initializes, it is not pixel-perfect truth). Everything is an assumption until confirmed. **Read-only** Figma access in this skill — no `use_figma` writes (adoption is not a build).

## Steps

1. **Read the Figma file** (read-only): `get_metadata` for the page/section/frame tree; `search_design_system` for the component library and token variables; `get_screenshot` for visual reference. Do not modify anything.
2. **Extract tokens from code** per `rules/tier2/code-recon.md`: colors, typography, spacing, radius, elevation from the repo's theme/CSS. Organize into the **three-layer DTCG taxonomy** (primitive → semantic → component). Reconcile against the Figma variables — **flag mismatches, never merge silently**.
3. **Build the component inventory**, sorted by reuse frequency (most-used first), each with the states it ships (default/hover/disabled/error where visible).
4. **Draft the docs** (marked `STATUS: DRAFT — awaiting operator confirmation`):
   - `sync/figma-map.md` — file/page/section structure, cover, component index (by reuse), token variable system, layer/component naming conventions.
   - `Design/design-system/tokens.md` — extracted three-layer tokens (Figma ∪ code, mismatches flagged).
   - `Design/design-system/component-inventory.md` — component list + states + Figma node refs.
   - design portions of `sync/source-conventions.md` (naming, section placement, do/don't) — appended for `adapt-materialize-product` to consolidate.
5. **Append to `Product/assumptions.md`** the design assumptions to confirm (e.g. "Assumed `color/brand/500` in code == `color/primary` in Figma"; token mismatches listed as BLOCK items).

---

## Artifact chain review

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Confirm figma-map ↔ tokens ↔ component-inventory agree. Any Figma-vs-code token mismatch is a **BLOCK item** (geist-02). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

Every inventory component must reference a real Figma node; every semantic token must trace to a primitive. Gaps/mismatches → surface at REVIEW, do not auto-resolve.

---

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply. **Operator-alignment gate for the design system.**

### What to review
- [ ] `sync/figma-map.md` — file structure, component index, token system, naming
- [ ] `Design/design-system/tokens.md` — three-layer tokens; **Figma-vs-code mismatches flagged**
- [ ] `Design/design-system/component-inventory.md` — components + states + refs
- [ ] Design assumptions appended to `Product/assumptions.md` — **confirm or correct**
- [ ] Gates / consistency: CLEAR | BLOCKED (token mismatches block)
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (read-only recon)

### How to respond
- `approved` — design recon confirmed; continue (auto-runs `adapt-adopt-figma-existing`)
- `revised: [corrections]` — apply and re-present
- `blocked: [reason]` — halt (e.g. unresolved token mismatch)

### After approval
- Mark docs `STATUS: CONFIRMED`; `stages.adapt.reconDesign = { done: true, approved: true }` (both product + design pipeline-state)
- **Next skill:** `adapt-adopt-figma-existing` — lock the file as design source of truth + build the registry
- **Docs:** [`sync/FIGMA-SYNC.md`](../../sync/FIGMA-SYNC.md) · [`OPERATOR-GUIDE.md`](../../OPERATOR-GUIDE.md)

### Where you are
- Journey: ADAPT
- Step: A3 · Product: `[product-slug]`

### Optional paths
- `decompose: [component-area] — [reason]` — recon a large component area (e.g. data tables) in a scoped inner pass.
