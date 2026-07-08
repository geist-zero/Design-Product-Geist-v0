# Product-Geist (Geist-v0) — index

Product pipeline for the **brownfield / Jira** variant. Defines *what to build next* on an existing product, backed by **Jira** (epics/stories/tasks) and **Confluence** (docs).

| Surface | Path |
|---------|------|
| Operator guide | [`OPERATOR-GUIDE.md`](OPERATOR-GUIDE.md) |
| Always-on rules | [`rules/tier1/`](rules/tier1/) |
| Conditional rules | [`rules/tier2/`](rules/tier2/) |
| Skills | [`skills/`](skills/) |
| Jira sync contract | [`sync/JIRA-SYNC.md`](sync/JIRA-SYNC.md) |
| Confluence sync contract | [`sync/CONFLUENCE-SYNC.md`](sync/CONFLUENCE-SYNC.md) |
| Cross-source contract | [`../sync/SOURCE-SYNC.md`](../sync/SOURCE-SYNC.md) |
| Runtime templates | [`scaffold/`](scaffold/) |
| Deploy script | [`scripts/deploy-to-cursor.sh`](scripts/deploy-to-cursor.sh) |

## Skills

**Adaptation (Journey ADAPT):**
- `adapt-connect-sources` — verify MCP connections, discover Jira schema, seed ledger
- `adapt-recon-product` — reconstruct product knowledge (incl. the discovered `platform-profile.md`) from Jira + Confluence + code (gated)
- `adapt-materialize-product` — lock knowledge base + platform profile, write navigation + knowledge maps + conventions

**Feature Epic (Journey FEATURE EPIC):**
- `product-feature-bind` (F1) · `product-feature-research-discovery` (F2) · `product-feature-define-problem` (F3) · `product-feature-explore-solutions` (F4) · `product-feature-write-spec` (F5) · `product-feature-sync-jira` (F6) · `product-refresh-design-handoff` (close)

**Cross-cutting:**
- `sync-reconcile` — read + reconcile drift across all four sources (read-only)
- `sync-push` — gated write-back of local changes to Jira/Confluence
- `update-with` — cross-domain revision cascade with an impact-analysis WAIT gate

## Technology-agnostic

No fixed platform enum, no default stack. The project's real platforms are discovered into [`scaffold/sync/platform-profile.md`](scaffold/sync/platform-profile.md) and drive every platform-specific decision. See [`rules/tier2/platform-profile.md`](rules/tier2/platform-profile.md).
