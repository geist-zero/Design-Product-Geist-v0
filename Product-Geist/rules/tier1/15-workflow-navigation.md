# Workflow navigation (Geist-v0 — Product)

> Tier 1 — always on. Canonical next-skill routing after REVIEW `approved`. Complements `GEIST-WORKFLOW.md`.

## Track detection

Read `sessions/product/[session]/pipeline-state.json`, active `feature-state.json`, and any `decompositionStack[]`:

| Track | When |
|-------|------|
| `adapt` | `stages.adapt.approved != true` |
| `feature-iteration` | ADAPT-READY, active `feature-state.json` |
| `reconcile` | operator invoked `sync-reconcile` |
| `decomposing` | non-empty `decompositionStack[]` with an open frame — resume innermost first |

## Primary routing

**ADAPT (once):**
```
adapt-connect-sources → adapt-recon-product → adapt-recon-design (Design)
  → adapt-adopt-figma-existing (Design) → adapt-materialize-product
  → [ADAPT-READY] product-feature-bind
```
(Order note: recon-design must be confirmed before materialize consolidates conventions; adopt-figma and materialize both feed `stages.adapt.approved`.)

**FEATURE EPIC:**
```
product-feature-bind → product-feature-research-discovery → product-feature-define-problem
  → product-feature-explore-solutions → product-feature-write-spec
  → product-feature-sync-jira → design-refresh-tasks → design-feature-intake
  → design-flow-bind → design-flow-sketches → design-flow-wireframes
  → [design-flow-mockups?] → design-flow-hifi-spec → [design-flow-responsive?]
  → design-flow-handoff → [optional cross-cutting quality] → product-refresh-design-handoff
  → [next epic] product-feature-bind
```

**Optional cross-cutting quality (operator-invoked, between `design-flow-handoff` and the close):**
```
design-heuristic-review · design-a11y-audit · design-prototype-link
  · design-engineering-handoff · design-asset-export
```
Never auto-chained. Bare `approved` after `design-flow-handoff` still routes to `product-refresh-design-handoff`; the operator invokes any of these explicitly before closing.

**G9:** critical/major findings with `blocksForward` → **`update-with`** first (disposition + Surface coverage per `Design-Geist/rules/tier2/findings-disposition-and-dependency-reopen.md`). Resume the held quality skill or Product close only after the queue is cleared. Jira timing for schedule/eng-verify: `rules/tier2/jira-structure.md` § Quality findings → Jira timing.

## Hard rules (G-Nav)

1. Never auto-continue Design → Design after `design-flow-handoff` — next is always `product-refresh-design-handoff`.
2. Always set `workflow.completed` via `product-refresh-design-handoff`.
3. Start the next epic with `product-feature-bind`.
4. Never begin a Feature Epic before ADAPT-READY.
5. `sync-reconcile` is a utility — it reports; it never auto-runs a write-back skill. `sync-push` / `design-sync-push` perform gated write-back only after REVIEW.
6. Batched epic: after a batch closes and batches remain, continue the next batch's Design sub-flow in the same epic — not a new bind.
7. Cross-cutting quality skills (`design-heuristic-review`, `design-a11y-audit`, `design-prototype-link`, `design-engineering-handoff`, `design-asset-export`) and `update-with` are optional and operator-invoked — never auto-chained, and they do not alter the mandatory `design-flow-handoff → product-refresh-design-handoff` close spine.
8. **G9:** open `blocksForward` Design/Product locks after quality → next is `update-with` (or hold); do not close / unblock eng until cleared (or majors accepted residual).

## Decomposition (G-Dec)

`decompose: [subpart] — [reason]` at any REVIEW pushes a frame onto `decompositionStack[]`, holds the outer step, and descends into a scoped inner flow; resume `resumeTo` on pop (LIFO). Depth ≥ 3 → BLOCK-to-confirm. A workflow never closes with an unresolved frame.

## Auto-continue

On bare `approved` (not `revised/blocked/stop/hold/defer/decompose`): apply state updates, then run the primary next skill in the same turn. Two-phase REVIEW: Phase A `approved` → auto-run Phase B unless `approved — defer figma`.
