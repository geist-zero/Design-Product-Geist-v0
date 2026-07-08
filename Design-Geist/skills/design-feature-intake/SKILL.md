---
name: design-feature-intake
description: >-
  Feature step F7b. Register the epic -> flow mapping, write the flow intake brief
  from the Jira Epic + Confluence spec, and link the Jira Epic to the Design flow.
---

# design-feature-intake

**Feature step F7b.** Shared: `rules/tier1/10-session-and-gates.md`, `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`, `../../sync/SOURCE-SYNC.md`.

**Gate:** `design-refresh-tasks` complete for the epic.

## Steps

1. Resolve `[flowSlug]` for the epic (default = `[epic-slug]`; if different, record the mapping).
2. Read the Jira Epic + linked Confluence spec page + Product `feature-spec.md` `## Design scope`.
3. Create `Design/flows/[epic-slug]/brief.md` — flow goal, screens in scope, reused components (from registry), new components needed (→ `productPending`), links to Jira Epic + Confluence spec.
4. Register `featureIntake.[epic-slug] = { flowSlug, jiraEpic, confluenceSpec }` in design `pipeline-state.json`; seed `stages.flows.[flowSlug]`.

## Contract (FEATURE-INTAKE-IN)

The flow inherits scope only from the approved Jira Epic + Confluence spec. Do not expand scope; new needs round-trip to Product.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Brief scope ⊆ spec scope. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `Design/flows/[epic-slug]/brief.md` (scope, reused vs new components)
- [ ] `featureIntake` mapping registered (epic ↔ flowSlug ↔ Jira Epic)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED

### How to respond
- `approved` — continue (auto-runs `design-flow-bind`)
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `featureIntake.[epic-slug].flowSlug` set
- **Next skill:** `design-flow-bind`

### Where you are
- Journey: FEATURE EPIC · Step: F7b · Epic: `[feature-slug]` · Flow: `[flowSlug]`
