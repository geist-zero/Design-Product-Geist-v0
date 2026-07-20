---
name: design-engineering-handoff
description: >-
  Optional cross-cutting quality skill. Aggregate engineering-readiness package for the
  feature across all in-scope platforms — readiness checklist, per-platform notes, G9
  quality findings by surface, and the unblock chain (Product performs the actual Jira
  unblock at close). Operator-invoked.
---

# design-engineering-handoff

**Cross-cutting quality (optional, operator-invoked).** Aggregates the flow handoff(s) into an engineering-readiness package. Shared: `rules/tier2/engineering-requirements.md` (Product), `rules/tier2/design-work-requirements.md` (Product), `rules/tier2/findings-disposition-and-dependency-reopen.md` (**G9**), `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`, `../../Product-Geist/sync/JIRA-SYNC.md`.

**Gate:** the flow's `handoff.approved == true`. Delegates the per-flow handoff package to `design-flow-handoff`; this skill assembles the cross-platform readiness view.

**G9 pre-eng backfill:** before REVIEW may `approved`, open critical/major `reopen-design` / `product-lock` items must be `done` or (majors only) `accepted-residual`. Otherwise consistency is **BLOCKED** — run `update-with` first.

## Steps

1. Read the flow `handoff.md`(s), `component-inventory.md`, tokens, and `sync/platform-profile.md`.
2. Load open quality disposition from `Design/flows/[flowSlug]/quality/*` and optional `crossCutting.findingsQueue[]`.
3. Write `Design/engineering-handoff.md`:
   - **Readiness checklist** — states covered (`rules/tier2/ux-screen-states.md`), tokens/components resolved, a11y target met (if audited), open issues.
   - **Per in-scope platform** (from the profile) — implementation notes, reused modules (trace to `code-structure.md`), platform-specific concerns.
   - **`## Quality findings — by surface`** — eng-verify / roadmap-schedule / counsel-legal rows from G9 disposition (IDs, surfaces, suggested Jira Dependencies / Blocked by); publish blockers called out.
   - **Unblock chain** — which engineering Story unblocks when the `Design — [slug]` Story is Done (Product executes the transition at close). Confirm Design/Product Story Done status is not claimed while G9 Design/Product locks remain open.
4. Asset export detail is delegated to `design-asset-export`.
5. Record in the ledger. Does **not** transition engineering Jira Stories (that is `product-refresh-design-handoff`).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Every in-scope platform row has readiness notes; the unblock chain matches the Jira `blocked by` links.

**G9:** pre-eng backfill gate satisfied; quality findings by surface present when disposition exists; open `reopen-design` / `product-lock` → **BLOCKED**.

Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `engineering-handoff.md` — readiness checklist + per-platform notes + unblock chain
- [ ] **Quality findings — by surface** (G9) + publish blockers if any
- [ ] Pre-eng backfill gate: no open Design/Product locks
- [ ] Traces to `code-structure.md` modules and the platform profile
- [ ] Ledger updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (read-only unless Figma annotated)

### How to respond
- `approved` — `crossCutting.engineeringHandoff.approved = true` (only when G9 allows)
- `approved — backfill first` — run `update-with` then re-present
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.engineeringHandoff = { done: true, approved: true }`
- **Next skill:** `design-asset-export` (if assets needed), or `product-refresh-design-handoff` to close and unblock engineering (still blocked if critical G9 locks reopen).
- **Docs:** [`rules/tier2/findings-disposition-and-dependency-reopen.md`](../../rules/tier2/findings-disposition-and-dependency-reopen.md)

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`
