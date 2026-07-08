---
name: design-refresh-tasks
description: >-
  Feature step F7a. Re-query Jira for the epic's Design story and refresh the
  ledger's design rows, so Design sees the latest planning state before intake.
---

# design-refresh-tasks

**Feature step F7a.** Shared: `rules/tier1/10-session-and-gates.md`, `sync/FIGMA-SYNC.md`, `../../sync/SOURCE-SYNC.md`, `../../Product-Geist/sync/JIRA-SYNC.md`.

**Gate:** Product `stages.sync.approved == true` for the epic (F6 done).

## Steps

1. JQL-query Jira for the epic and its `Design — [slug]` Story (and any related design tasks) using `sync/jira-map.md` conventions.
2. Reconcile the epic's design rows in `sync/source-sync-ledger.json` (`driftStatus`, refs). Report new/changed design work.
3. Refresh the design `pipeline-state.json` `featureIntake` stub for the epic (flowSlug still to be set at intake).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Ledger design rows match Jira. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Completion report

Utility skill — no STOP.

### Next skill
`design-feature-intake` (F7b) — link the Jira Epic to a Design `[flowSlug]`.

### Where you are
- Journey: FEATURE EPIC · Step: F7a · Epic: `[feature-slug]`
