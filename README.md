# Geist-v0

**A technology-agnostic, brownfield product+design framework for Cursor.** Geist-v0 adapts itself onto an **already-existing** product — its live **Jira** project, **Confluence** space, **Figma** file, and **code repository** — then runs a gated **Feature Epic** journey that takes a new feature from problem definition through design handoff to close, keeping every external source reconciled through a local ledger.

- **Existing products only** — it joins a product already in flight and mirrors the conventions already in place, rather than bootstrapping from scratch.
- **Technology-agnostic** — no fixed platform list and no default stack. The project's real platforms (mobile, web, hybrid, native, backend, CLI, …) are discovered from the code repo into a **platform profile** that drives every platform-specific decision.
- **Read + reconcile, gated write-back** — sources are pulled and diffed against a ledger; nothing is written back to Jira/Confluence/Figma except through explicit, REVIEW-approved skills.

---

## Table of contents

1. [Who it's for](#who-its-for)
2. [Architecture](#architecture)
3. [Capabilities](#capabilities)
4. [Install & setup](#install--setup)
5. [Quickstart](#quickstart)
6. [Workflows](#workflows)
7. [Schemas](#schemas)
8. [Concepts & glossary](#concepts--glossary)
9. [Repo map](#repo-map)

---

## Who it's for

Product and design teams working inside Cursor on a **live** product who want an agentic, review-gated workflow for shipping the next feature — without a human hand-transferring context between Jira, Confluence, Figma, and the codebase. Geist-v0 is the right fit when:

- The product already ships and has a Jira project, a Confluence space, a Figma file, and a code repo.
- You want AI-run product/design steps that **stop for operator approval** at every stage.
- You need platform-specific rigor (a11y bars, breakpoints, asset densities, motion) **derived from what the project actually is**, not a hardcoded assumption.

Mechanics are authoritative in [`GEIST-WORKFLOW.md`](GEIST-WORKFLOW.md) and the module runbooks ([Product](Product-Geist/OPERATOR-GUIDE.md) · [Design](Design-Geist/OPERATOR-GUIDE.md)); this README is the front door and does not restate them.

---

## Architecture

```mermaid
flowchart TB
  subgraph sources [Existing product sources]
    JIRA[Jira - planning/status]
    CONF[Confluence - docs]
    FIGMA[Figma - design, adopted]
    CODE[Code repo - shipped truth]
  end
  subgraph kb [Operator-confirmed knowledge base - local]
    PROFILE[platform-profile.md]
    MAPS[jira/confluence/figma maps + knowledge-map]
    LEDGER[source-sync-ledger.json]
  end
  subgraph journeys [Journeys]
    ADAPT[ADAPT - once per product]
    FEAT[FEATURE EPIC - per feature]
  end
  sources -->|read-only recon| ADAPT
  ADAPT -->|confirm + lock| kb
  kb --> FEAT
  FEAT -->|gated write-back| sources
  FEAT -->|record| LEDGER
```

Two modules, one skeleton each:

- **Product-Geist** — decides *what to build next*: bind → research → define → explore → spec → sync (Jira + Confluence).
- **Design-Geist** — decides *how it looks & behaves* inside the adopted Figma file: intake → sketches → wireframes → hi-fi → handoff, plus optional cross-cutting quality.

---

## Capabilities

| Capability | Skills |
|------------|--------|
| **ADAPT** (join an existing product) | `adapt-connect-sources`, `adapt-recon-product`, `adapt-recon-design`, `adapt-materialize-product`, `adapt-adopt-figma-existing` |
| **Feature Epic spine** | `product-feature-bind` → research → define → explore → `product-feature-write-spec` → `product-feature-sync-jira` → `design-refresh-tasks` → `design-feature-intake` → `design-flow-bind` → `design-flow-sketches` → `design-flow-wireframes` → `design-flow-hifi-spec` → `design-flow-handoff` → `product-refresh-design-handoff` |
| **Optional design bands** | `design-flow-mockups` (mid-fi), `design-flow-responsive` (conditional on a resizable platform) |
| **Cross-cutting quality** | `design-heuristic-review`, `design-a11y-audit`, `design-prototype-link`, `design-engineering-handoff`, `design-asset-export` |
| **Revision + reconcile** | `sync-reconcile` (read), `sync-push` / `design-sync-push` (gated write), `update-with` (cross-domain revision cascade) |
| **Dynamic platform profile** | `sync/platform-profile.md` + `rules/tier2/platform-profile.md` — the technology-agnostic backbone |

---

## Install & setup

**Prerequisites**

- **Cursor** with agent skills enabled.
- **MCP servers** connected and authenticated for **Jira**, **Confluence**, and **Figma**.
- A local checkout of the product's **code repository** (path available to paste).
- A bound product project root that will hold runtime artifacts (`Product/`, `Design/`, `sessions/`, `sync/`).

**Deploy the framework into a project**

```bash
# From the Geist-v0 root, deploy both modules into the bound project's .cursor/
bash Product-Geist/scripts/deploy-to-cursor.sh <bound-project-root>
bash Design-Geist/scripts/deploy-to-cursor.sh <bound-project-root>
```

**Verify integrity**

```bash
bash scripts/verify-doc-integrity.sh
# Expect: RESULT: CLEAR
```

The verifier checks required surfaces, skill counts, per-skill REVIEW structure, and guards that keep the framework honest: **no hardcoded Jira `customfield_*` IDs**, **no fixed platform enum / default stack**, and **Jira/Confluence/Figma as the only backends** (no other doc backend referenced anywhere in source).

---

## Quickstart

**1. Run ADAPT once** (per product). Confirm every assumption before proceeding — extraction is a baseline, not authority.

```
adapt-connect-sources      # verify MCP, discover Jira schema, seed the ledger
adapt-recon-product        # reconstruct product knowledge + platform-profile.md  → REVIEW (confirm assumptions)
adapt-recon-design         # extract tokens/components from the adopted Figma file  → REVIEW
adapt-materialize-product  # lock the knowledge base + platform profile            → REVIEW
adapt-adopt-figma-existing # record the Figma file as design source of truth        → REVIEW
# → ADAPT-READY
```

**2. Run your first Feature Epic.** Reply `approved` to auto-continue; the chain stops at each REVIEW.

```
product-feature-bind → research → define → explore → write-spec → sync-jira
  → design-refresh-tasks → design-feature-intake → design-flow-bind
  → design-flow-sketches (G25) → design-flow-wireframes → design-flow-hifi-spec
  → design-flow-handoff → product-refresh-design-handoff   # mandatory close
```

Every gated skill: **artifact chain review → consistency check → REVIEW BLOCK → stop until `approved`**. Responses: `approved`, `revised: [feedback]`, `blocked: [reason]`, `decompose: [subpart] — [reason]`, or `approved — stop`.

---

## Workflows

**ADAPT (once)**

```mermaid
flowchart LR
  A1[connect-sources] --> A2[recon-product] --> A3[recon-design] --> A4[materialize] --> A5[adopt-figma] --> RDY[ADAPT-READY]
```

**Feature Epic spine (per feature)**

```mermaid
flowchart LR
  P[Product: bind→spec] --> S[sync Jira + Confluence] --> D[Design: sketches→handoff] --> C[Product close]
```

**Read + reconcile, gated write-back**

```mermaid
flowchart LR
  SRC[Jira/Confluence/Figma/Code] -->|pull| R[sync-reconcile] -->|diff vs ledger| DR[drift @ REVIEW] -->|approve| W[gated write-back] -->|record| L[ledger] --> R
```

**Decomposition (G-Dec)** — `decompose: [subpart] — [reason]` at any REVIEW pushes a frame and descends into a scoped inner flow, resumed on pop (LIFO). A workflow never closes with an unresolved frame.

**Optional cross-cutting quality** — invoked by the operator between `design-flow-handoff` and the mandatory close; never auto-chained.

---

## Schemas

### `sync/platform-profile.md` (the technology-agnostic backbone)

| Field | Meaning |
|-------|---------|
| `key` | Stable platform slug, reused in Jira story names, ledger rows, quality skills |
| `Stack / tech` | Discovered stack for that platform |
| `In scope` | yes / no / TBD |
| `Role` | `design` (always), `engineering` (each shippable platform), `devops` (optional) |
| Delivery conventions | Touch-target norm, viewport/breakpoints, asset formats+densities, motion norm — per platform |

No fixed enum; rows come only from what the product ships. An unrecorded platform is a BLOCK.

### `sync/source-sync-ledger.json`

| Field | Meaning |
|-------|---------|
| `sources.jira` | `baseUrl`, `projectKey`, discovered `epicLinkFieldId`, `storyPointsFieldId`, statuses |
| `sources.confluence` | `baseUrl`, `spaceKey`, `homePageId` |
| `sources.figma` | `fileKey`, `url`, `mode: adopt-existing` |
| `sources.code` | `repoPath`, `vcsRemote`, `commit` |
| `entities[].id` | Entity slug (e.g. `[epic-slug]`) |
| `entities[].kind` | `epic \| story \| design-task \| spec \| flow \| component \| token-set` |
| `entities[].sourceOfTruth` | `jira \| confluence \| figma \| code` |
| `entities[].refs` | Cross-source references (`local`, `jira`, `confluence`, `figma`, `code`) |
| `entities[].hash` | Content fingerprint for drift detection |
| `entities[].driftStatus` | `in-sync \| drifted \| new \| orphaned` |

### `sessions/product/[session]/pipeline-state.json`

| Field | Meaning |
|-------|---------|
| `stages.adapt.*` | `connectSources`, `reconProduct`, `reconDesign`, `materialize`, `adoptFigma` (`done`/`approved`) + `approved` (ADAPT-READY) |
| `features` | Per-feature progress map |
| `workflow.completed` | Set only by the Product close step |
| `decompositionStack[]` | Open G-Dec frames (LIFO) |
| `links` | `jira`, `confluence`, `figma`, `codeRepo` |

### `Product/features/[slug]/feature-state.json`

| Field | Meaning |
|-------|---------|
| `stages` | `bind`, `research`, `defineProblem`, `exploreSolutions`, `spec`, `sync` (`status`/`approved`) |
| `platformsInScope[]` | Subset of `platform-profile.md` rows this feature targets |
| `subFeatures[]` / `flowBatches[]` | Decomposition children / batches |
| `links` | `jiraEpic`, `jiraStories[]`, `confluenceSpec`, `flowSlug` |

### `Design/design-system/figma-component-registry.json`

| Field | Meaning |
|-------|---------|
| `mode` | `adopt-existing` |
| `figmaFileKey` | The adopted product Figma file |
| `adopted[]` | Components that already exist in the file (compose from these) |
| `productPending[]` | Components a flow needs that do **not** yet exist — G26 blocks hi-fi until empty for in-scope items |

---

## Concepts & glossary

| Term | Meaning |
|------|---------|
| **ADAPT-READY** | ADAPT approved end-to-end; the knowledge base + platform profile are locked and Feature Epics may begin. |
| **Platform profile** | The discovered, operator-confirmed set of platforms + per-platform conventions; the only source of platform behavior. |
| **Knowledge base** | The operator-confirmed docs produced at ADAPT (existing features, product context, code structure, source maps, navigation/knowledge maps, conventions). |
| **Read + reconcile** | Pull → diff vs ledger → present drift at REVIEW; write-back only through gated skills. |
| **G-Nav** | After `design-flow-handoff`, the next step is always `product-refresh-design-handoff`; Design never opens or closes a workflow. |
| **G-Dec** | Recursive decomposition of an over-complex subpart into a scoped inner flow, resumed on pop. |
| **G25** | Local sketches/specs must be approved before any Figma MCP write for that scope. |
| **G26** | In-scope components must exist in the adopted Figma file before hi-fi. |
| **G-Etq** | Source-update etiquette: match discovered conventions, touch only in-scope entities, never duplicate, record every write, gate on REVIEW. |
| **geist-02** | Any two-valid-option trade-off or cross-source contradiction BLOCKS for operator decision. |

---

## Repo map

| Path | Purpose |
|------|---------|
| [`GEIST-WORKFLOW.md`](GEIST-WORKFLOW.md) | Operator spine — ADAPT + Feature Epic journeys (authoritative mechanics) |
| [`sync/SOURCE-SYNC.md`](sync/SOURCE-SYNC.md) | Cross-source read+reconcile + ledger contract |
| [`scripts/`](scripts/) | `verify-doc-integrity.sh`, `merge-deploy-manifest.sh` |
| [`Product-Geist/`](Product-Geist/README.md) | Product module — Jira/Confluence-aware; ADAPT + Feature Epic + reconcile/revision skills |
| `Product-Geist/rules/tier1` · `tier2` | Always-on mechanics · conditional method rules (incl. `platform-profile.md`) |
| `Product-Geist/sync` | `JIRA-SYNC.md`, `CONFLUENCE-SYNC.md` |
| `Product-Geist/scaffold` | Runtime templates (incl. `sync/platform-profile.md`, ledger, state files) |
| [`Design-Geist/`](Design-Geist/README.md) | Design module — adopts the existing Figma file; flow + quality skills |
| `Design-Geist/rules/tier1` · `tier2` | Always-on (incl. local-sketch-first G25) · UX method rules |
| `Design-Geist/sync` | `FIGMA-SYNC.md` |
| `Design-Geist/scaffold` | Runtime templates (registry, pipeline state) |

Both module folders mirror the same skeleton (`OPERATOR-GUIDE.md`, `README.md`, `rules/`, `sync/`, `skills/`, `scaffold/`, `scripts/`); only contents differ. The bound product runtime adds one folder beyond the classic Geist layout — `sync/` — holding the ledger and the source maps.
