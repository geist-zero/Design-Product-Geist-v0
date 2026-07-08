# Session and gates (Geist-v0 — Design)

> Tier 1 — always on.

## Design resolution

1. `designPath` = `Design/` at the bound project root.
2. Active session: latest `sessions/design/[date]-[slug]/pipeline-state.json`.
3. Coordinates from `Product/00-PRODUCT-BIND.md` + `Design/design-system/figma/figma-library-state.json` (`mode: adopt-existing`).

## State files

| File | Role |
|------|------|
| `sessions/design/[session]/pipeline-state.json` | adapt + per-flow stages, featureIntake |
| `Design/design-system/figma-component-registry.json` | adopted components + productPending (SSOT for composition) |
| `Design/design-system/tokens.md` | three-layer tokens (confirmed) |
| `sync/source-sync-ledger.json` | shared cross-source map |
| `Design/flows/[flowSlug]/figma-links.md` | live Figma node URLs |

## Gates

| Gate | Definition |
|------|------------|
| **ADAPT (design)** | `stages.adapt.reconDesign.approved` + `adoptFigma.approved` |
| **G25** | local sketches approved before any Figma MCP for the scope (`13-local-sketch-first.md`) |
| **G26** | in-scope components exist in registry `adopted[]` (no `productPending`) before hi-fi |
| **G-Etq** | conventions + figma-map + registry read before any Figma write |
| **geist-02** | token mismatch / trade-off → BLOCK |
