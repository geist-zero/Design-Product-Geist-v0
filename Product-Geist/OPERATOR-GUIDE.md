# Product-Geist (Geist-v0) — operator guide

Runbook for the Product pipeline of the brownfield / Jira variant. Cross-framework journeys: [`GEIST-WORKFLOW.md`](../GEIST-WORKFLOW.md). Pipeline mechanics: [`rules/tier1/`](rules/tier1/).

**One skill per session** — artifact chain review → consistency check → REVIEW → stop until `approved`. On bare **`approved`**, the agent auto-runs the primary next skill per [`rules/tier1/15-workflow-navigation.md`](rules/tier1/15-workflow-navigation.md). Use `approved — stop` to halt.

---

## Journey ADAPT (once per product)

Adapt the framework onto an existing product before any feature work.

| Step | Skill | Artifact | Sources |
|------|-------|----------|---------|
| A1 | `adapt-connect-sources` | `sync/source-sync-ledger.json` (skeleton), `sync/jira-map.md` field stubs | Jira + Confluence + Figma MCP |
| A2 | `adapt-recon-product` | `Product/existing-features.md`, `Product/product-context.md`, `Product/code-structure.md`, `sync/platform-profile.md`, `sync/jira-map.md`, `sync/confluence-map.md`, `Product/assumptions.md` | Jira, Confluence, code repo |
| A3 | (Design) `adapt-recon-design` | see Design guide | Figma, code |
| A4 | `adapt-materialize-product` | `sync/navigation-map.md`, `sync/knowledge-map.md`, `sync/source-conventions.md`, ledger Product rows | confirmed A2/A3 |

**Gate ADAPT-READY:** A1–A4 approved and `sync/source-conventions.md` locked before any Feature Epic write-back. Enforced in `rules/tier1/10-session-and-gates.md`.

---

## Journey FEATURE EPIC (per epic)

Six product steps per epic, plus mandatory F7 and Product close.

**Gate:** `stages.adapt.approved == true` in `sessions/product/[session]/pipeline-state.json`.
**Artifacts:** under `Product/features/[slug]/` per `rules/tier1/12-artifact-paths.md`.

| Step | Skill | Artifact | Jira / Confluence |
|------|-------|----------|-------------------|
| 1 | `product-feature-bind` | `feature-brief.md` | Adopt existing or create Epic (Backlog) |
| 2 | `product-feature-research-discovery` | `discovery.md` | — |
| 3 | `product-feature-define-problem` | `problem-definition.md` | — |
| 4 | `product-feature-explore-solutions` | `solution-options.md` | — |
| 5 | `product-feature-write-spec` | `feature-spec.md` (+ engineering requirements; **sub-feature decomposition check**) | — |
| 6 | `product-feature-sync-jira` | — | Stories/tasks under Epic + Confluence spec page |
| **F7** | `design-refresh-tasks` → `design-feature-intake` | — | link Epic ↔ `[flowSlug]`; register `featureIntake` |
| Close | `product-refresh-design-handoff` | `design-handoff.md` refreshed | reconcile ledger; `workflow.completed` |

### Feature lifecycle sequence

```mermaid
flowchart LR
  F1[feature-bind] --> F2[research problem solutions] --> F5[write-spec may decompose] --> F6[sync-jira] --> H1[design-refresh-tasks] --> H2[design-feature-intake] --> D[design flow] --> PC[product-refresh-design-handoff] --> WC[workflow.completed]
```

**Sub-features:** when step 5 finds the feature spans multiple distinct flows beyond threshold, it proposes child features under `Product/features/[parent]/[child]/`, each running its own full spine. Parent closes only when all children close.

---

## Utilities

| Skill | Direction |
|-------|-----------|
| `sync-reconcile` | Pull Jira/Confluence/Figma/code → diff ledger → REVIEW (read side; never writes) |
| `sync-push` | Gated write-back of local changes to Jira/Confluence (write side; reconcile → REVIEW → push) |
| `update-with` | Cross-domain revision cascade (Product + Design + Figma) with an impact-analysis WAIT gate |
| `product-refresh-design-handoff` | **Close step** — refresh handoff from Design Figma/status, reconcile ledger, unblock engineering per the platform profile, set `workflow.completed` |

---

## Technology-agnostic platform profile

There is **no fixed platform list and no default stack**. `adapt-recon-product` discovers the project's real platforms (mobile, web, hybrid, native, backend, CLI, …) from the code repo into [`sync/platform-profile.md`](scaffold/sync/platform-profile.md); the operator confirms it, and `adapt-materialize-product` locks it. From then on the profile is the single source of platform behavior: which Jira stories a feature spawns, per-platform touch-target bars, breakpoints, asset densities, and motion norms. An unrecorded platform is a BLOCK (`rules/tier2/platform-profile.md`).

---

## Backends at a glance

| Data | Source of truth | Contract |
|------|-----------------|----------|
| Planning / status (epics, stories, tasks) | **Jira** | [`sync/JIRA-SYNC.md`](sync/JIRA-SYNC.md) |
| Docs (specs, problem defs, context) | **Confluence** | [`sync/CONFLUENCE-SYNC.md`](sync/CONFLUENCE-SYNC.md) |
| Design | **Figma** (existing file) | [`../Design-Geist/sync/FIGMA-SYNC.md`](../Design-Geist/sync/FIGMA-SYNC.md) |
| Shipped truth | **Code repo** (read-only) | `rules/tier2/code-recon.md` |
| Cross-source map | ledger | [`../sync/SOURCE-SYNC.md`](../sync/SOURCE-SYNC.md) |

Jira/Confluence/Figma MCP writes only after REVIEW approval. Never hard-code Jira `customfield_*` IDs — discover them at `adapt-connect-sources`.
