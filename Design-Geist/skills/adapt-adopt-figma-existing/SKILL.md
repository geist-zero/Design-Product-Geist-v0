---
name: adapt-adopt-figma-existing
description: >-
  Journey ADAPT step A5. Record the product's existing Figma file as the design
  source of truth (mode adopt-existing) and build figma-component-registry.json from
  what already exists. Replaces root design-adopt-figma-fork. Gate: reconDesign approved.
---

# adapt-adopt-figma-existing

**ADAPT step A5.** The Geist-v0 replacement for root `design-adopt-figma-fork` — there is no fork; we adopt the live file. Shared: `rules/tier2/figma-structure.md`, `rules/tier2/component-registry.md`, `sync/FIGMA-SYNC.md`.

**Gate:** `stages.adapt.reconDesign.approved == true`.

## Steps

1. Write `Design/design-system/figma/figma-library-state.json`: `fileKey`, `url`, `mode: adopt-existing`, adopted page list (from `sync/figma-map.md`). This is the design source-of-truth record.
2. Build `Design/design-system/figma-component-registry.json` from the confirmed `component-inventory.md`: one `adopted[]` entry per existing component (name, Figma node id, variants/states, the tokens it consumes). Leave `productPending: []` (populated per-flow when a flow needs a component that does not yet exist).
3. Reinterpret **G26** for brownfield: a flow's components are considered "built" when they already exist in `adopted[]`. Anything a flow needs that is missing goes to `productPending[]` and must be added via a gated addendum before hi-fi.
4. Update the ledger: figma rows `driftStatus: in-sync`; `sources.figma.mode = adopt-existing`, `connected: true`.
5. Set `stages.adapt.adoptFigma = { done: true, approved: true }` on approval; if `materialize.approved` is already set, set `stages.adapt.approved = true` in both pipeline-states (ADAPT-READY).

**No screen content is created** — this is structural adoption only, mirroring the root fork skill's "no product screen content" exception to G25.

---

## Artifact chain review

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Confirm registry `adopted[]` matches `component-inventory.md` and `figma-map.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

Every `adopted[]` entry resolves to a real node id; token references exist in `tokens.md`. Gaps → BLOCK.

---

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `figma-library-state.json` (`mode: adopt-existing`, file key + adopted pages)
- [ ] `figma-component-registry.json` — `adopted[]` complete and node-accurate
- [ ] Ledger figma rows in-sync
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED

### How to respond
- `approved` — Figma adopted; ADAPT is complete (with A4)
- `revised: [feedback]` — fix registry and re-present
- `blocked: [reason]` — halt

### After approval
- `stages.adapt.adoptFigma = { done: true, approved: true }`; set `stages.adapt.approved = true` when `materialize.approved`
- **Next skill:** `adapt-materialize-product` if not yet approved, else `product-feature-bind` (first Feature Epic)
- **Docs:** [`sync/FIGMA-SYNC.md`](../../sync/FIGMA-SYNC.md) · [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md)

### Where you are
- Journey: ADAPT
- Step: A5 · Product: `[product-slug]`

### Optional paths
- If `adapt-materialize-product` is still pending, run it next to complete ADAPT before Feature Epics.
