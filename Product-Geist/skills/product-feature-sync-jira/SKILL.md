---
name: product-feature-sync-jira
description: >-
  Feature step F6. Push the approved feature spec to Jira (stories/tasks under the
  Epic) and Confluence (spec page + remote link). Read+reconcile, gated, convention-matching.
---

# product-feature-sync-jira

**Feature step F6.** Publishes the approved spec to Jira + Confluence. Shared: `rules/tier1/source-update-etiquette.md`, `rules/tier2/jira-structure.md`, `rules/tier2/confluence-structure.md`, `rules/tier2/platform-profile.md`, `sync/JIRA-SYNC.md`, `sync/CONFLUENCE-SYNC.md`, `../../sync/SOURCE-SYNC.md`.

**Gate:** `stages.spec.approved == true`.

## Steps

1. **Preflight etiquette (G-Etq):** read `sync/source-conventions.md`, `sync/jira-map.md`, `sync/confluence-map.md`. Reconcile current Jira/Confluence state for this epic (are stories/pages already present?).
2. **Confluence:** create or update the `Spec — [feature]` page from `feature-spec.md`, placed under the discovered parent, using the discovered template. Add a Jira remote link to the Epic.
3. **Jira:** from `feature-spec.md` → `## Platform tasks`, create/update one Story/Task per platform row under the Epic (discovered Epic Link/parent), named per convention. The platform set comes only from `sync/platform-profile.md` (`rules/tier2/platform-profile.md`). Set estimates if the story-points field exists. **Do not** create duplicates — match existing stories by summary; update rather than re-create.
4. Add "blocked by" links from each in-scope `engineering` row's Story to the `Design — [slug]` Story, via discovered link types (per the profile's role model).
5. Record every created/updated entity in `sync/source-sync-ledger.json` + `sync/knowledge-map.md` (`feature-state.json.links.jiraStories[]`, `.confluenceSpec`).

**All writes are post-REVIEW.** Any drift or conflict (e.g. a story already Done, a newer Confluence edit) → present at REVIEW, **BLOCK** on genuine conflict.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Jira stories ↔ `## Platform tasks` ↔ ledger must be 1:1. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] Confluence spec page created/updated + linked to Epic (no duplicate page)
- [ ] Jira stories/tasks under Epic, named per convention (no duplicates)
- [ ] "Blocked by" links set
- [ ] Ledger + knowledge-map updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Jira + Confluence touched)

### How to respond
- `approved` — continue (auto-runs `design-refresh-tasks` — F7)
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.sync.approved = true`; `feature-state.json.links` populated
- **Next skill:** `design-refresh-tasks` → `design-feature-intake` (F7, Design-Geist)
- **Docs:** [`sync/JIRA-SYNC.md`](../../sync/JIRA-SYNC.md) · [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md)

### Where you are
- Journey: FEATURE EPIC · Step: F6 · Epic: `[feature-slug]`

Do **not** stop here — F7 and the Product close stage are part of the workflow.
