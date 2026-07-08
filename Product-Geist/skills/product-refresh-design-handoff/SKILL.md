---
name: product-refresh-design-handoff
description: >-
  Feature close step. Refresh the design handoff from Design's Figma + Jira status,
  reconcile the cross-source ledger, unblock engineering stories, and set
  workflow.completed. Mandatory close for every Feature Epic (G-Nav).
---

# product-refresh-design-handoff

**Feature close step (mandatory).** The only skill that closes a Feature Epic. Shared: `rules/tier1/15-workflow-navigation.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/platform-profile.md`, `sync/JIRA-SYNC.md`, `../../sync/SOURCE-SYNC.md`.

**Gate:** `design-flow-handoff` approved for the epic's `[flowSlug]` (`stages.flows.[flowSlug].handoff.approved == true`).

## Steps

1. **Reconcile** (read + reconcile per `../../sync/SOURCE-SYNC.md`): pull the epic's Jira stories, Confluence spec, and Figma design-links; diff against the ledger. Present drift at REVIEW.
2. Refresh `Product/design-handoff.md` for the epic: live Figma links, final component list, design decisions.
3. **Unblock engineering:** transition each in-scope `engineering` platform Story (from `sync/platform-profile.md`) out of "Blocked by Design" now that the Design Story is Done (via discovered transitions; per `## Contract` below).
4. Update the ledger + `sync/knowledge-map.md`: mark the epic's rows `in-sync`, stamp `lastReconciled`.
5. Set `feature-state.json.workflow.completed = true` and the epic's `stages` closed. If the epic has open sub-features/`flowBatches`, **do not** close (G-Nav) — close only when all children/batches are done.

## Contract (ENGINEERING-HANDOFF-IN)

Engineering Stories move out of blocked only when the corresponding `Design — [slug]` Story is Done with a resolved Figma design-link in the ledger. Never unblock on assumption.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. `design-handoff.md` links must resolve; ledger must be clean; no unresolved `decompositionStack[]` frame (G-Nav). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `design-handoff.md` refreshed with live Figma links
- [ ] Reconcile drift report — CLEAR or resolved
- [ ] Engineering Stories unblocked (Design Done + design-link verified)
- [ ] `workflow.completed` set (only if no open children/batches/frames)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Jira + Figma verified)

### How to respond
- `approved` — epic closed
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `feature-state.json.workflow.completed = true`
- **Next skill:** `product-feature-bind` for the next epic, OR `sync-reconcile` for a portfolio drift check. Never auto-chain to another Design flow (G-Nav).
- **Docs:** [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md) · [`../../sync/SOURCE-SYNC.md`](../../../sync/SOURCE-SYNC.md)

### Where you are
- Journey: FEATURE EPIC · Step: Close · Epic: `[feature-slug]`

### Optional paths
- Batched epic with remaining batches → next batch's Design sub-flow, not a new bind (G-Nav rule 6).
