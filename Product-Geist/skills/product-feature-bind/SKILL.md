---
name: product-feature-bind
description: >-
  Feature step F1. Start a feature/epic on the existing product: create
  Product/features/[slug]/, feature-brief.md, and adopt an existing Jira Epic or
  create a new one (no stories yet). Gate: ADAPT complete.
---

# product-feature-bind

**Feature step F1.** Shared: `rules/tier1/10-session-and-gates.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/jira-structure.md`, `rules/tier2/platform-profile.md`, `rules/tier2/knowledge-base.md`, `sync/JIRA-SYNC.md`.

**Gate:** `stages.adapt.approved == true` in `sessions/product/[session]/pipeline-state.json` (ADAPT-READY). If not, run Journey ADAPT first.

**Artifact paths:** `Product/features/[slug]/` + parent `sessions/product/`.

## Bootstrap

Ask:
- [ ] Feature name → `[feature-slug]`
- [ ] One-line feature goal
- [ ] Does a Jira Epic already exist for this? (paste key) or create new?
- [ ] Platforms in scope (a subset of the rows in `sync/platform-profile.md`)

## Steps

1. Load standing context: `Product/product-context.md`, `Product/existing-features.md`, `sync/platform-profile.md`, `sync/jira-map.md`, `sync/knowledge-map.md`. **Check `existing-features.md` for overlap** — if the feature extends something shipped, note reuse in the brief. Confirm every in-scope platform is a confirmed row in `platform-profile.md` (unrecorded platform → BLOCK).
2. Create `Product/features/[feature-slug]/`; initialize `feature-state.json` from `scaffold/Product/features/_template/feature-state.json`.
3. **Jira Epic** (per `source-update-etiquette` + `jira-map.md`):
   - If the operator gave an existing key → adopt it; record in `feature-state.json.links.jiraEpic`; do **not** create a duplicate.
   - Else create one Epic (Backlog) using the discovered epic naming convention. No stories yet (those come at F6).
4. Write `feature-brief.md` (goal, in-scope platforms from the profile, reuse notes from overlap check, links to Jira Epic + relevant Confluence context, success-criteria stub); record `platformsInScope[]` in `feature-state.json`.
5. Add/refresh the epic row in `sync/source-sync-ledger.json` + `sync/knowledge-map.md`.

## Artifact chain review

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

Confirm no duplicate epic; brief matches product context + overlap check. BLOCKED → resolve before REVIEW.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Feature slug + `feature-brief.md` (with overlap/reuse notes)
- [ ] Jira Epic adopted or created (Backlog) — **no stories yet, no duplicate**
- [ ] Ledger + knowledge-map row added
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED

### How to respond
- `approved` — continue (auto-runs `product-feature-research-discovery`)
- `revised: [feedback]` · `blocked: [reason]` · `decompose: [subpart] — [reason]`

### After approval
- `stages.bind.approved = true` in `feature-state.json`
- **Next skill:** `product-feature-research-discovery`
- **Docs:** [`OPERATOR-GUIDE.md`](../../OPERATOR-GUIDE.md) · [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md)

### Where you are
- Journey: FEATURE EPIC · Step: F1 · Epic: `[feature-slug]`

### Optional paths
- Existing Jira Epic adopted vs new — operator choice at bootstrap.
