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

## Hard rules (G-Nav)

1. **Never** auto-continue Design → Design after `design-flow-handoff` — next is always `product-refresh-design-handoff`. Design does not start another flow or close the workflow. Optional cross-cutting quality skills are operator-invoked, not auto-chained, and still hand back to the Product close.
2. G25: no Figma MCP before the scope's sketches are approved (applies to mockups, responsive, and any quality skill that annotates Figma).
3. G26: no hi-fi Figma before in-scope components exist in the registry.
4. New scope discovered mid-flow rounds back to Product — Design does not expand the epic.
5. Platform-specific behavior (breakpoints, touch targets, asset densities, motion norms) comes only from `sync/platform-profile.md` — never an assumed stack.

## Decomposition (G-Dec)

`decompose: [screen-cluster] — [reason]` at a sketch/wireframe REVIEW pushes a frame and descends into a scoped inner sub-flow; resume on pop (LIFO). An inner Design frame returns to its outer step — it is not a new flow and does not trigger `product-refresh-design-handoff`.

## Auto-continue

On bare `approved`: apply state updates, run the primary next skill. Two-phase: Phase A `approved` → auto-run Phase B unless `approved — defer figma`.
