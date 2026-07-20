---
name: design-heuristic-review
description: >-
  Optional cross-cutting quality skill. Expert heuristic evaluation (Nielsen 10 + cognitive
  walkthrough) across in-scope platform surfaces. Produces a severity-rated findings report
  with G9 disposition; may annotate Figma. Operator-invoked before close.
---

# design-heuristic-review

**Cross-cutting quality (optional, operator-invoked).** Shared: `rules/tier2/ux-method-foundations.md`, `rules/tier2/error-prevention-and-trust.md`, `rules/tier2/evidence-and-sources.md`, `rules/tier2/findings-disposition-and-dependency-reopen.md` (**G9**), `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`.

**Gate:** the flow's `hifi.approved == true` (usually run after `design-flow-handoff`, before `product-refresh-design-handoff`).

## Steps

1. Load in-scope surfaces from `sync/platform-profile.md` + bind/feature platform scope. Load the flow's hi-fi frames + `handoff.md`; identify the top 3 user tasks from the feature spec.
2. **G9 — Surface coverage.** Walk the active flow (and note other in-scope UI platforms / flows with `handoff.approved`). Emit `## Surface coverage` in the quality artifact.
3. **Nielsen's 10 heuristics** evaluation across the flow's screens; note each issue with heuristic #, screen, **Surface**, and severity (critical / major / minor / cosmetic).
4. **Cognitive walkthrough** (C-NNG-COGWALK) for the top 3 tasks: at each step — will the user know what to do, see the control, understand the feedback?
5. Evaluate against any product-specific principles recorded in `product-context.md` / design system.
6. Write `Design/flows/[flowSlug]/quality/heuristic-review.md` — findings table + **`## Findings disposition`** (ID, severity, class, Surface, earliest artifact/step, blocksForward, suggested action, status) per G9.
7. Optional: annotate Figma frames with findings (change class S — annotation only) per conventions; mirror open blockers to `pipeline-state.json` → `crossCutting.findingsQueue[]`.
8. Critical/major with `blocksForward` → **Next skill is `update-with`** (do not silently patch; do not jump to eng handoff / Product close).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Findings trace to real screens; severities justified.

**G9 minimum:** surface coverage present; disposition table present; every critical/major has class + Surface; critical + `blocksForward` + `open` without operator disposition choice → BLOCKED; in-scope surface with zero rows and no N/A → BLOCKED.

Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `heuristic-review.md` — Nielsen 10 + cognitive walkthrough, severity-rated
- [ ] **Surface coverage** + **Findings disposition** (G9)
- [ ] Suggested `update-with` scope / Jira timing for non-Design classes
- [ ] Optional Figma annotations (if made)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (only if Figma annotated)

### How to respond
- `approved` — continue only when G9 allows (no open critical `blocksForward`)
- `approved — backfill first` — run `update-with` for reopen / product-lock items
- `approved — schedule only` — propose Jira Dependencies then continue (no open Design reopen)
- `approved — accept residual: [ids]` — majors only; log accept; clear those blocksForward
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.heuristic = { done: true, approved: true }`; update `findingsQueue` as disposed
- **Next skill (G9):**

| Disposition state | Primary next |
|-------------------|--------------|
| No open `blocksForward` (or only schedule/eng-verify) | Another quality skill (`design-a11y-audit`, …) or `product-refresh-design-handoff` |
| Open `reopen-design` / hard `product-lock` / `counsel-legal` with blocksForward | **`update-with`** — resume this quality path after queue cleared |

- **Docs:** [`rules/tier2/findings-disposition-and-dependency-reopen.md`](../../rules/tier2/findings-disposition-and-dependency-reopen.md)

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`

### Optional paths
- Blocker/major → `update-with` (reopens the affected step) before close.
