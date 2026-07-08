---
name: design-flow-handoff
description: >-
  Design flow step 5. Produce the flow handoff, mark the Jira Design story Done with
  the Figma design-link, and reconcile the ledger. Returns control to Product (G-Nav).
---

# design-flow-handoff

**Design flow step 5 (terminal for Design).** Shared: `rules/tier1/15-workflow-navigation.md`, `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`, `../../sync/SOURCE-SYNC.md`, `../../Product-Geist/sync/JIRA-SYNC.md`.

**Gate:** `hifi.approved == true` and responsive done or skipped (`responsive.approved` or `responsive.skipped`).

## Steps

1. Write `Design/flows/[flowSlug]/handoff.md` — final screens, component list, tokens, interaction notes, links to Jira Epic + Confluence spec + Figma frames.
2. **Jira:** attach the Hi-Fi frame(s) to the `Design — [slug]` Story via the Figma-for-Jira design link; transition the Story to **Done** using the discovered transition. Do not touch engineering Stories (Product unblocks them at close).
3. Reconcile the flow's rows in `sync/source-sync-ledger.json`: design refs `in-sync`, design-link recorded.
4. Update `figma-links.md`.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Design Story Done requires a resolving design-link. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `handoff.md` complete with resolving links
- [ ] `Design — [slug]` Jira Story Done + Figma design-link attached
- [ ] Ledger reconciled (design rows in-sync)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Jira + Figma)

### How to respond
- `approved` — Design flow done
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].handoff.approved = true`
- **Next skill:** `product-refresh-design-handoff` (**mandatory** — G-Nav; never auto-chain to another Design flow)
- **Docs:** [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md)

### Where you are
- Journey: FEATURE EPIC · Design flow · Step: 5 (terminal) · Flow: `[flowSlug]`

### Optional paths
- Before running the close, the operator may invoke cross-cutting quality skills for the flow: `design-heuristic-review`, `design-a11y-audit`, `design-prototype-link`, `design-engineering-handoff`, `design-asset-export`. These are optional and operator-invoked; bare `approved` still routes to `product-refresh-design-handoff`.
