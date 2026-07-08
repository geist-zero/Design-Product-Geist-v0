---
name: design-sync-push
description: >-
  Design-side gated write-back. Push design task status and Figma design-link proof to the
  Jira Design story, and reconcile design rows in the ledger. Reconciles first, presents the
  exact writes at REVIEW, and pushes only after approval.
---

# design-sync-push

**Design write-back utility.** The design-side counterpart to Product `sync-push`; keeps the Jira `Design — [slug]` Story and the ledger's design rows in step with the local flow state. Shared: `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`, `../../sync/SOURCE-SYNC.md`, `../../Product-Geist/sync/JIRA-SYNC.md`.

**Gate:** an active flow with a mapped Jira Design Story. Scope guard (G-Etq): only the current flow's design entities.

## Steps

1. **Reconcile first:** pull the current `Design — [slug]` Story status + attached design-link and diff against the ledger. Newer source edit → show diff; genuine conflict → **BLOCK**.
2. Determine the design writes: status transition (via discovered transitions only), Figma-for-Jira design-link attach/refresh, and any label/field updates per `jira-map.md`. Do **not** touch engineering Stories (Product unblocks them at close).
3. Present the exact writes at REVIEW. Push only after approval.
4. Record in `sync/source-sync-ledger.json` (design refs `in-sync`, design-link recorded) + `figma-links.md`.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. A Design Story is Done only with a resolving design-link. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Reconcile diff — no unresolved conflict
- [ ] Exact Jira Design-Story writes (transition, design-link, labels) — scope-bounded
- [ ] Engineering Stories untouched
- [ ] Ledger + `figma-links.md` updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Jira + Figma)

### How to respond
- `approved` — perform the listed writes
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- Writes applied; ledger design rows `in-sync`
- **Next skill:** back to the flow step in progress, or `product-refresh-design-handoff` to close
- **Docs:** [`sync/FIGMA-SYNC.md`](../../sync/FIGMA-SYNC.md) · [`../../Product-Geist/sync/JIRA-SYNC.md`](../../../Product-Geist/sync/JIRA-SYNC.md)

### Where you are
- Journey: FEATURE EPIC · Design write-back · Flow: `[flowSlug]`
