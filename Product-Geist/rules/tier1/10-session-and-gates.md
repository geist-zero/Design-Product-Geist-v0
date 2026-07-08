# Session and gates (Geist-v0 — Product)

> Tier 1 — always on. Session resolution, state files, and gate definitions.

## Product resolution

1. `productPath` = `Product/` at the bound project root.
2. Active session: latest `sessions/product/[date]-[slug]/pipeline-state.json`.
3. Product coordinates: `Product/00-PRODUCT-BIND.md` (`jiraBaseUrl`, `jiraProjectKey`, `confluenceSpaceKey`, `figmaUrl`, `codeRepoPath`).

## State files

| File | Role |
|------|------|
| `sessions/product/[session]/pipeline-state.json` | ADAPT + feature stages, workflow, decomposition |
| `Product/features/[slug]/feature-state.json` | per-epic stages + links (jiraEpic, stories, confluenceSpec, flowSlug) |
| `sync/source-sync-ledger.json` | cross-source entity map + drift |
| `sessions/product/[session]/reconcile-report.md` | last `sync-reconcile` output |

## Gates

| Gate | Definition |
|------|------------|
| **ADAPT-READY** | `stages.adapt.approved == true` — connect + reconProduct + reconDesign + materialize + adoptFigma all approved. Required before any Feature Epic. |
| **F5→F6** | `stages.spec.approved` before Jira/Confluence write |
| **F6→F7** | `stages.sync.approved` before design intake |
| **Close** | `design-flow-handoff` approved before `product-refresh-design-handoff` |
| **G-Etq** | conventions + relevant map read before any external write (`source-update-etiquette`) |
| **geist-02** | trade-off/contradiction → BLOCK |

## Sync scopes

Jira: `epic | stories | status | all`. Confluence: `spec-page`. See `sync/JIRA-SYNC.md` / `sync/CONFLUENCE-SYNC.md`.
