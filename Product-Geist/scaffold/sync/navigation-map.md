# Navigation map — [product-name]

> Produced by `adapt-materialize-product`. The cross-source map of a Feature Epic: what is created/updated, where, in what order. Grounded in this product's real conventions (`jira-map.md`, `confluence-map.md`, `figma-map.md`).

## Feature Epic — source touch order

| Step | Skill | Jira | Confluence | Figma | Local |
|------|-------|------|------------|-------|-------|
| F1 bind | `product-feature-bind` | adopt/create Epic (Backlog) | — | — | `features/[slug]/feature-brief.md` |
| F2–F4 | research/define/explore | — | (draft notes) | — | discovery, problem, solutions |
| F5 spec | `product-feature-write-spec` | — | draft `Spec — [feature]` | — | `feature-spec.md` |
| F6 sync | `product-feature-sync-jira` | stories/tasks under Epic | publish spec page + remote link | — | ledger rows |
| F7 | `design-refresh-tasks` → `design-feature-intake` | link Epic ↔ flow | — | — | `flows/[slug]/brief.md` |
| Design | sketches → wireframes → hi-fi | design status | — | frames in existing pages | flow specs, `figma-links.md` |
| Handoff | `design-flow-handoff` | Design Story Done + design-link | — | Hi-Fi frames | `handoff.md` |
| Close | `product-refresh-design-handoff` | reconcile statuses | update spec if needed | verify links | `design-handoff.md`, ledger |

## Rules

- Order is Product → Jira → Design → Figma → close (the spine).
- Every external write follows `source-conventions.md` and is recorded in the ledger.
- Nothing outside the current epic's scope is touched.
