# Artifact chain and consistency (Geist-v0 — Design)

> Tier 1 — always on. The review procedure every gated Design skill runs.

## Phase 0 — artifact chain review

Read top → bottom for the flow:
`brief.md` → `context.md` → `sketches/*` (+ `component-gap.md`, `figma-page-plan.md`) → `wireframes.md` → `hifi-spec.md` → Figma → `handoff.md`.

Auto-fix clear errors; **BLOCK on trade-offs / token mismatches** (geist-02). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

- Reused components exist in the registry `adopted[]`; pending components resolved before hi-fi (G26).
- Figma frames slot into existing pages per `figma-map.md`; naming matches conventions.
- Token references resolve to confirmed variables; no off-token values.
- Every Figma write recorded in `figma-links.md` + the ledger.
- **G9 quality lens** (when heuristic/a11y/eng-handoff ran): Surface coverage present; critical/major findings have disposition class + Surface; open `blocksForward` Design/Product locks block eng handoff / dependent quality skills (`rules/tier2/findings-disposition-and-dependency-reopen.md`).

BLOCKED → resolve before REVIEW BLOCK.

## Multi-system proof

When Figma / Jira were touched, emit **`MULTI-SYSTEM SYNC: CLEAR | BLOCKED`**.
