# Knowledge map — [product-name]

> Produced by `adapt-materialize-product`. Human-readable master index tying each entity across sources. Machine companion: `source-sync-ledger.json`.

| Entity | Kind | SoT | Local | Jira | Confluence | Figma | Code |
|--------|------|-----|-------|------|------------|-------|------|
| `[feature-a]` | epic | jira | `Product/features/feature-a/` | `PROJ-123` | `[spec url]` | `[flow page]` | `[module path]` |
| `[design-system]` | token-set | figma | `Design/design-system/tokens.md` | — | — | `[Foundations page]` | `[theme path]` |

## How to use

- Look up any entity here before creating a duplicate anywhere.
- On drift (`sync-reconcile`), the ledger flags the row; update this map when the entity changes.
- Every row must have a matching `entities[]` row in `source-sync-ledger.json`.
