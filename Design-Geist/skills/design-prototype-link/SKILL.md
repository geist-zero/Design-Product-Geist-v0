---
name: design-prototype-link
description: >-
  Optional cross-cutting quality skill. Record interactive prototype links for the flow's
  critical paths (built in the adopted Figma file), note gaps, and attach the prototype
  design-link to the Jira Design story. Operator-invoked before close.
---

# design-prototype-link

**Cross-cutting quality (optional, operator-invoked).** Shared: `rules/tier2/ux-method-foundations.md`, `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`, `../../Product-Geist/sync/JIRA-SYNC.md`.

**Gate:** the flow's `hifi.approved == true`.

## Steps

1. Identify the flow's critical paths (top tasks from the feature spec).
2. Link existing Figma prototype flows for those paths; **create prototype wiring only if the operator requests it at REVIEW** (Figma change class M — G25 two-phase applies if new frames/wiring are built).
3. Write `Design/flows/[flowSlug]/prototype/prototype-links.md` — per critical path: prototype URL, entry frame, covered steps, gaps.
4. Attach the prototype design-link to the `Design — [slug]` Jira Story via Figma-for-Jira (does not change Story status).
5. Record links in the ledger + `figma-links.md`.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Every critical path has a resolving prototype link or a documented gap. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `prototype-links.md` — critical paths, URLs, gaps
- [ ] Prototype design-link attached to the Jira Design Story
- [ ] Ledger + `figma-links.md` updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Jira + Figma touched)

### How to respond
- `approved` — `crossCutting.prototype.approved = true`
- `revised: [feedback]` · `blocked: [reason]` · `approved — defer figma` (if new wiring was proposed)

### After approval
- `stages.flows.[flowSlug].crossCutting.prototype = { done: true, approved: true }`
- **Next skill:** another quality skill, or `product-refresh-design-handoff` to close.

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`
