---
name: design-engineering-handoff
description: >-
  Optional cross-cutting quality skill. Aggregate engineering-readiness package for the
  feature across all in-scope platforms — readiness checklist, per-platform notes, and the
  unblock chain (Product performs the actual Jira unblock at close). Operator-invoked.
---

# design-engineering-handoff

**Cross-cutting quality (optional, operator-invoked).** Aggregates the flow handoff(s) into an engineering-readiness package. Shared: `rules/tier2/engineering-requirements.md` (Product), `rules/tier2/design-work-requirements.md` (Product), `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`, `../../Product-Geist/sync/JIRA-SYNC.md`.

**Gate:** the flow's `handoff.approved == true`. Delegates the per-flow handoff package to `design-flow-handoff`; this skill assembles the cross-platform readiness view.

## Steps

1. Read the flow `handoff.md`(s), `component-inventory.md`, tokens, and `sync/platform-profile.md`.
2. Write `Design/engineering-handoff.md`:
   - **Readiness checklist** — states covered (`rules/tier2/ux-screen-states.md`), tokens/components resolved, a11y target met (if audited), open issues.
   - **Per in-scope platform** (from the profile) — implementation notes, reused modules (trace to `code-structure.md`), platform-specific concerns.
   - **Unblock chain** — which engineering Story unblocks when the `Design — [slug]` Story is Done (Product executes the transition at close).
3. Asset export detail is delegated to `design-asset-export`.
4. Record in the ledger. Does **not** transition engineering Jira Stories (that is `product-refresh-design-handoff`).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Every in-scope platform row has readiness notes; the unblock chain matches the Jira `blocked by` links. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `engineering-handoff.md` — readiness checklist + per-platform notes + unblock chain
- [ ] Traces to `code-structure.md` modules and the platform profile
- [ ] Ledger updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (read-only unless Figma annotated)

### How to respond
- `approved` — `crossCutting.engineeringHandoff.approved = true`
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.engineeringHandoff = { done: true, approved: true }`
- **Next skill:** `design-asset-export` (if assets needed), or `product-refresh-design-handoff` to close and unblock engineering.

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`
