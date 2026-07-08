---
name: sync-push
description: >-
  Gated write-back of local changes to Jira and Confluence. The write side that complements
  read-only sync-reconcile. Reconciles first, presents the exact writes at REVIEW, and only
  pushes convention-matching, scope-bounded, non-duplicating changes after approval.
---

# sync-push

**Cross-cutting utility (write side).** The counterpart to read-only `sync-reconcile`. Shared: `rules/tier1/source-update-etiquette.md`, `rules/tier2/jira-structure.md`, `rules/tier2/confluence-structure.md`, `rules/tier2/platform-profile.md`, `sync/JIRA-SYNC.md`, `sync/CONFLUENCE-SYNC.md`, `../../sync/SOURCE-SYNC.md`.

**Gate:** `stages.adapt.approved == true` (ledger + conventions exist). Used to push out-of-band local edits (e.g. after `update-with`) when a dedicated stage skill (`product-feature-sync-jira`, `product-refresh-design-handoff`) is not the right vehicle.

**Scope guard (G-Etq):** only entities in the current epic's scope; never touch unrelated Jira issues or Confluence pages.

## Steps

1. **Reconcile first:** pull the current state of the target entities (like `sync-reconcile`) and diff against `sync/source-sync-ledger.json`. A source edit newer than `lastReconciled` → show the diff; genuine conflict → **BLOCK** (geist-02).
2. Determine the exact writes from the local change set:
   - **Jira:** field/summary/label updates and status transitions (via discovered transitions only), platform stories per `platform-profile.md`. Never write status directly; never hard-code `customfield_*`.
   - **Confluence:** update the mapped page(s) from local docs, preserving the existing tree/template; keep Jira remote links live. No duplicate pages.
3. Match the discovered naming/placement conventions exactly (`sync/source-conventions.md`, `sync/jira-map.md`, `sync/confluence-map.md`).
4. Present every proposed write at REVIEW. **Push only after approval.**
5. Record each write in the ledger (refs + hash + `lastReconciled`) and `sync/knowledge-map.md`.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Local ↔ Jira/Confluence ↔ ledger stay 1:1. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Reconcile diff — no unresolved conflict
- [ ] Exact Jira writes (fields, transitions, stories) — convention-matching, scope-bounded, no duplicates
- [ ] Exact Confluence page updates — existing tree, remote links live
- [ ] Ledger + knowledge-map updates
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Jira + Confluence touched)

### How to respond
- `approved` — perform the listed writes
- `revised: [feedback]` — adjust the write set and re-present
- `blocked: [reason]` — halt (e.g. unresolved conflict)

### After approval
- Writes applied; ledger + knowledge-map updated
- **Next skill:** back to the pipeline step in progress, or `sync-reconcile` for a fresh drift check
- **Docs:** [`sync/JIRA-SYNC.md`](../../sync/JIRA-SYNC.md) · [`sync/CONFLUENCE-SYNC.md`](../../sync/CONFLUENCE-SYNC.md)

### Where you are
- Journey: cross-cutting write-back · Product: `[product-slug]`

### Optional paths
- Design-side status/proof writes → `design-sync-push`.
