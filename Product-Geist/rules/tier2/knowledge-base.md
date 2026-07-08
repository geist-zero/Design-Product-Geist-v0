# Foundation knowledge base — produce + obey

> Tier 2 — cited by the adapt skills and every Feature Epic skill. Defines the doc set the variant reconstructs and then obeys.

## The doc set (folded into the existing skeleton — no new folder tree)

| Doc | Home | Produced by |
|-----|------|-------------|
| `existing-features.md` | `Product/` | `adapt-recon-product` |
| `product-context.md` | `Product/` | `adapt-recon-product` |
| `code-structure.md` | `Product/` | `adapt-recon-product` |
| `tokens.md`, `component-inventory.md`, `figma-component-registry.json` | `Design/design-system/` | `adapt-recon-design` / `adapt-adopt-figma-existing` |
| `platform-profile.md` | `sync/` | `adapt-recon-product` (locked by `adapt-materialize-product`) |
| `jira-map.md`, `confluence-map.md`, `figma-map.md` | `sync/` | recon skills |
| `source-conventions.md`, `navigation-map.md`, `knowledge-map.md` | `sync/` | `adapt-materialize-product` |
| `source-sync-ledger.json` | `sync/` | `adapt-connect-sources` + reconcile |

## Produce (operator-aligned)

1. Every doc is drafted with `STATUS: DRAFT — awaiting operator confirmation`.
2. Recon skills STOP at REVIEW; the operator confirms/corrects via `assumptions.md`.
3. On approval, mark `STATUS: CONFIRMED`. Only confirmed docs are trusted downstream.

## Obey (during Feature Epics)

- Load `product-context.md`, `existing-features.md`, `platform-profile.md`, and the relevant `*-map.md` as standing context before any spec or design work. The platform profile is the only source of platform-specific behavior — never assume a stack.
- Reuse/extend existing features and components; check `knowledge-map.md` before creating anything.
- All external writes follow `source-conventions.md` and `rules/tier1/source-update-etiquette.md`.

## Never

- Trust an unconfirmed draft.
- Duplicate an entity already in `knowledge-map.md`.
- Let the knowledge base drift silently — `sync-reconcile` keeps it honest.
