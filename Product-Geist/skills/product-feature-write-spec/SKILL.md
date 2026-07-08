---
name: product-feature-write-spec
description: >-
  Feature step F5. Write the feature spec with platform tasks + engineering
  requirements, grounded in the existing architecture and design system. Sub-feature
  decomposition check. The spec becomes a Confluence page at F6.
---

# product-feature-write-spec

**Feature step F5.** Shared: `rules/tier1/11-artifact-chain-and-consistency.md`, `rules/tier2/knowledge-base.md`, `rules/tier2/platform-profile.md`, `sync/CONFLUENCE-SYNC.md`, `.cursor/rules/geist-02-never-assume-tradeoffs.mdc`.

**Gate:** `stages.exploreSolutions.approved == true`.

## Steps

1. Load `solution-options.md` (selected direction), `Product/code-structure.md`, `sync/platform-profile.md`, `Design/design-system/component-inventory.md`.
2. Write `Product/features/[slug]/feature-spec.md`:
   - Summary, scope, acceptance criteria.
   - **`## Platform tasks`** — one row per in-scope platform from `sync/platform-profile.md` (a `Design` row plus each in-scope `engineering` row, `DevOps` when applicable), named per `sync/jira-map.md` convention. The platform set comes **only** from the profile — no fixed enum, no assumed stack (`rules/tier2/platform-profile.md`). A platform not yet in the profile → BLOCK and add its row first. These become Jira stories at F6.
   - **`## Engineering requirements`** — grounded in `code-structure.md` (which modules change, reuse, constraints).
   - **`## Design scope`** — which existing components are reused, any new components needed (feeds design `productPending`).
3. **Sub-feature decomposition check:** if the feature spans multiple distinct flows/screens beyond threshold, propose child features under `Product/features/[slug]/[child]/`, each running its own spine. This is a trade-off → present at REVIEW; on `decompose:` push a frame.
4. Do **not** publish to Confluence yet (that is F6) — the spec is local and reviewable here.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Platform tasks + engineering requirements must trace to real modules/components. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `feature-spec.md` — scope, acceptance, `## Platform tasks`, `## Engineering requirements`, `## Design scope`
- [ ] Reuse of existing components/modules explicit; new components flagged
- [ ] Sub-feature decomposition decision (proceed whole vs `decompose:`)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (local until F6)

### How to respond
- `approved` — continue (auto-runs `product-feature-sync-jira`)
- `revised: [feedback]` · `blocked: [reason]` · `decompose: [subpart] — [reason]`

### After approval
- `stages.spec.approved = true`
- **Next skill:** `product-feature-sync-jira`
- **Docs:** [`sync/CONFLUENCE-SYNC.md`](../../sync/CONFLUENCE-SYNC.md)

### Where you are
- Journey: FEATURE EPIC · Step: F5 · Epic: `[feature-slug]`

### Optional paths
- `decompose: [child] — [reason]` — spec spans multiple flows; spawn child feature(s).
