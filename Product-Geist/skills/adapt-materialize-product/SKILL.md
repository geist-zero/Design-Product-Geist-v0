---
name: adapt-materialize-product
description: >-
  Journey ADAPT step A4. After product + design recon are confirmed, lock the
  knowledge base and write the cross-source navigation map, knowledge map, and
  source-conventions. Populates ledger Product rows. Gate: reconProduct + reconDesign approved.
---

# adapt-materialize-product

**ADAPT step A4.** Turns confirmed recon into the standing context the Feature Epic journey obeys. Shared: `rules/tier2/knowledge-base.md`, `rules/tier2/platform-profile.md`, `rules/tier1/source-update-etiquette.md`, `sync/SOURCE-SYNC.md`.

**Gate:** `stages.adapt.reconProduct.approved == true` AND `stages.adapt.reconDesign.approved == true` (design side must be confirmed first so `figma-map.md` and design conventions exist).

## Steps

1. Confirm the confirmed inputs exist and are marked `STATUS: CONFIRMED`: `Product/existing-features.md`, `product-context.md`, `code-structure.md`, `sync/platform-profile.md`, `sync/jira-map.md`, `sync/confluence-map.md`, `sync/figma-map.md`.
2. Write `sync/source-conventions.md` — consolidate the per-source "house style" (naming, hierarchy, placement, do/don't) from all four maps into the single doc that `source-update-etiquette` dereferences at write time.
3. Write `sync/navigation-map.md` — for a Feature Epic, exactly what artifact/issue/page/frame gets created or updated, where, and in what order across Jira + Confluence + Figma + local. Mirror the journey in `GEIST-WORKFLOW.md`, grounded in this product's actual conventions.
4. Write `sync/knowledge-map.md` — human-readable master index tying local artifact ↔ Jira ↔ Confluence ↔ Figma ↔ code, one row per major entity (companion to `source-sync-ledger.json`).
5. Mark `sync/platform-profile.md` `STATUS: CONFIRMED` — from here the profile is the locked, authoritative platform set that every spec, Jira story, and quality skill obeys.
6. Finalize ledger: reconcile `entities[]` refs, set `driftStatus: in-sync` for confirmed baseline rows, stamp `lastReconciled`.
7. Set `stages.adapt.materialize` and, once `adopt-adopt-figma-existing` (A5) is also approved, `stages.adapt.approved = true` (the ADAPT-READY gate for Feature Epics).

**No external writes.** This skill only writes local knowledge + ledger. Source write-back begins in the Feature Epic journey.

---

## Artifact chain review

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Confirm navigation-map + knowledge-map + source-conventions are consistent with the confirmed maps and the ledger. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

Every entity in `knowledge-map.md` must have a matching ledger row; every source convention must trace to a `*-map.md`. Gaps → BLOCK.

---

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `sync/platform-profile.md` — locked `STATUS: CONFIRMED`; platform set + conventions authoritative
- [ ] `sync/source-conventions.md` — consolidated house style per source
- [ ] `sync/navigation-map.md` — cross-source Feature-Epic map
- [ ] `sync/knowledge-map.md` — master index ↔ ledger rows
- [ ] `sync/source-sync-ledger.json` baseline reconciled
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED

### How to respond
- `approved` — knowledge base locked; ADAPT complete once A5 approved
- `revised: [feedback]` — edit maps and re-present
- `blocked: [reason]` — halt

### After approval
- `stages.adapt.materialize = { done: true, approved: true }`; set `stages.adapt.approved = true` if `adoptFigma.approved`
- **Next skill:** `adapt-adopt-figma-existing` if not yet done, else `product-feature-bind` (first Feature Epic)
- **Docs:** [`sync/SOURCE-SYNC.md`](../../../sync/SOURCE-SYNC.md) · [`OPERATOR-GUIDE.md`](../../OPERATOR-GUIDE.md)

### Where you are
- Journey: ADAPT
- Step: A4 · Product: `[product-slug]`

### Optional paths
- If A5 (`adapt-adopt-figma-existing`) already approved, ADAPT is complete — proceed to `product-feature-bind`.
