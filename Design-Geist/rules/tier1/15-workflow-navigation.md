# Workflow navigation (Geist-v0 — Design)

> Tier 1 — always on. Next-skill routing for the Design side. Complements Product `15-workflow-navigation.md` and `GEIST-WORKFLOW.md`.

## Design routing

**ADAPT (design side):**
```
adapt-recon-design → adapt-adopt-figma-existing → (back to Product) adapt-materialize-product
```

**FEATURE EPIC (per epic, after Product F6):**
```
design-refresh-tasks → design-feature-intake → design-flow-bind
  → design-flow-sketches (G25) → design-flow-wireframes → [design-flow-mockups?]
  → design-flow-hifi-spec → [design-flow-responsive?] → design-flow-handoff
  → (return to Product) product-refresh-design-handoff
```

The per-flow chain (bind → handoff) auto-continues within one epic on bare `approved`.

**Optional flow bands:**
- `design-flow-mockups` — optional mid-fi between wireframes and hi-fi (`approved — skip mockups` to bypass).
- `design-flow-responsive` — conditional after hi-fi when an in-scope platform row in `sync/platform-profile.md` is resizable (`responsive.skipped` otherwise).

**Optional cross-cutting quality (operator-invoked after `design-flow-handoff`, before the Product close):**
```
design-heuristic-review · design-a11y-audit · design-prototype-link
  · design-engineering-handoff · design-asset-export
```
These never auto-chain and never substitute for the mandatory `product-refresh-design-handoff` close. Gated write-back: `design-sync-push`.

**G9 (when quality runs):** open critical/major findings with `blocksForward` → primary next is **`update-with`**, not eng handoff or Product close. See `rules/tier2/findings-disposition-and-dependency-reopen.md`.

## Hard rules (G-Nav)

1. **Never** auto-continue Design → Design after `design-flow-handoff` — next is always `product-refresh-design-handoff`. Design does not start another flow or close the workflow. Optional cross-cutting quality skills are operator-invoked, not auto-chained, and still hand back to the Product close.
2. **G9:** if the operator ran `design-heuristic-review` / `design-a11y-audit` and disposition has open `blocksForward` Design/Product locks, next is **`update-with`** (or hold) — do **not** continue to `design-engineering-handoff` / `product-refresh-design-handoff` until cleared (or majors accepted residual).
3. G25: no Figma MCP before the scope's sketches are approved (applies to mockups, responsive, and any quality skill that annotates Figma).
4. G26: no hi-fi Figma before in-scope components exist in the registry.
5. New scope discovered mid-flow rounds back to Product — Design does not expand the epic.
6. Platform-specific behavior (breakpoints, touch targets, asset densities, motion norms) comes only from `sync/platform-profile.md` — never an assumed stack.

## Decomposition (G-Dec)

`decompose: [screen-cluster] — [reason]` at a sketch/wireframe REVIEW pushes a frame and descends into a scoped inner sub-flow; resume on pop (LIFO). An inner Design frame returns to its outer step — it is not a new flow and does not trigger `product-refresh-design-handoff`.

## Auto-continue

On bare `approved`: apply state updates, run the primary next skill. Two-phase: Phase A `approved` → auto-run Phase B unless `approved — defer figma`.
