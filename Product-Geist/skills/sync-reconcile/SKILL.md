---
name: sync-reconcile
description: >-
  Cross-source read+reconcile. Pull current Jira + Confluence + Figma + code state,
  diff against source-sync-ledger.json, classify drift, and present it at REVIEW.
  Never writes back — resolution is via gated skills only.
---

# sync-reconcile

**Cross-cutting utility.** The read side of the read-and-reconcile model. Shared: `../../sync/SOURCE-SYNC.md`, `sync/JIRA-SYNC.md`, `sync/CONFLUENCE-SYNC.md`, `../../Design-Geist/sync/FIGMA-SYNC.md`, `rules/tier1/source-update-etiquette.md`.

**Gate:** `stages.adapt.approved == true` (a ledger exists). Runs anytime an operator wants a drift check (before a new epic, before close, or on demand).

## Steps

1. Read `sync/source-sync-ledger.json`.
2. **Pull current state** (read-only) from each connected source:
   - Jira: statuses/fields for ledger issues (JQL/bulk fetch).
   - Confluence: version/lastModified for ledger pages.
   - Figma: `get_metadata` for ledger nodes; design-link presence.
   - Code: current commit vs `sources.code.commit`.
3. **Classify each entity**: `in-sync` (hash/version match) · `drifted` (source changed vs ledger) · `new` (in a source, not the ledger) · `orphaned` (in the ledger, gone from its source).
4. Apply the source-of-truth + conflict order from `../../sync/SOURCE-SYNC.md` to describe **what a resolution would do** — but do not perform it.
5. Write a drift report to `sessions/product/[session]/reconcile-report.md`; update ledger `driftStatus` + `lastReconciled` only (metadata, not content write-back).

**This skill never writes to Jira/Confluence/Figma.** Any resolution is routed to the appropriate gated skill (`product-feature-sync-jira`, `product-refresh-design-handoff`, `design-flow-handoff`) after the operator decides.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `reconcile-report.md` — per-entity `in-sync | drifted | new | orphaned`
- [ ] Proposed resolutions (which gated skill would handle each) — **not yet applied**
- [ ] Genuine cross-source conflicts flagged as BLOCK (geist-02)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (read-only pull)

### How to respond
- `approved` — accept the report; operator chooses which gated skill to run for each drift item
- `revised: [feedback]` — re-scope the reconcile
- `blocked: [reason]` — halt

### After approval
- Ledger `driftStatus` + `lastReconciled` refreshed (metadata only)
- **Next skill:** operator-chosen gated write-back skill per drift item, or `product-feature-bind` if all in-sync
- **Docs:** [`../../sync/SOURCE-SYNC.md`](../../../sync/SOURCE-SYNC.md)

### Where you are
- Journey: cross-cutting reconcile · Product: `[product-slug]`

### Optional paths
- Run before starting a new epic (baseline check) or before `product-refresh-design-handoff` (close check).
