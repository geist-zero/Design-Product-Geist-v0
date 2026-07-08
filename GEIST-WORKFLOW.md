# Geist-v0 workflow — single operator guide

Everything an operator needs to run **Geist-v0** on an **existing** product: adapt to the live Jira + Confluence + Figma + code repo, then run a Feature Epic. Module detail: [`Product-Geist/OPERATOR-GUIDE.md`](Product-Geist/OPERATOR-GUIDE.md) and [`Design-Geist/OPERATOR-GUIDE.md`](Design-Geist/OPERATOR-GUIDE.md).

This variant is backed by **Jira** (planning/status), **Confluence** (docs), and the **existing Figma file** (adopted, not forked), over any technology stack. It is **technology-agnostic**: the project's real platforms (mobile, web, hybrid, native, backend, …) are discovered from the code repo into [`sync/platform-profile.md`](Product-Geist/scaffold/sync/platform-profile.md) and drive every platform-specific decision — there is no fixed platform list or default stack. All external writes are read-and-reconcile against [`sync/SOURCE-SYNC.md`](sync/SOURCE-SYNC.md) and REVIEW-gated.

---

## The two journeys

```mermaid
flowchart TB
  subgraph adapt [Journey ADAPT once per product]
    A1[adapt-connect-sources]
    A2[adapt-recon-product]
    A3[adapt-recon-design]
    A4[adapt-materialize-product]
    A5[adapt-adopt-figma-existing]
    A1 --> A2 --> A3 --> A4 --> A5
  end
  subgraph feat [Journey FEATURE EPIC per epic]
    S1[Product starts F1-F5]
    S2[Product syncs Jira F6]
    S3[Design continues F7 plus flow]
    S4[Product closes]
    S1 --> S2 --> S3 --> S4
  end
  adapt --> feat
```

---

## The workflow spine

Every Feature Epic follows the same four stages (identical shape to root Geist; backends swapped):

| Stage | Owner | What happens | Completion signal |
|-------|-------|--------------|-------------------|
| 1. Product starts | Product-Geist | Bind (adopt/create Jira Epic), research, define, spec | Spec artifact approved |
| 2. Product syncs Jira | Product-Geist | Push spec → Jira stories/tasks + Confluence page | Jira rows exist; `MULTI-SYSTEM SYNC: CLEAR` |
| 3. Design continues | Design-Geist | Local sketches (G25) → Figma build in existing file → optional mockups/responsive → Jira design status; optional cross-cutting quality (heuristic, a11y, prototype, engineering-handoff, asset-export) | Design handoff approved |
| 4. Product closes | Product-Geist | `product-refresh-design-handoff` (**mandatory**), reconcile ledger, unblock engineering per profile, `workflow.completed` | `workflow.completed == true` |

A Feature Epic is **not done** until Product closes it. Cross-cutting quality skills and `update-with` are optional, operator-invoked, and never replace the mandatory close.

---

## Journey ADAPT — join an existing product (once)

Precondition: Jira + Confluence + Figma MCP connected; code repo path available.

| # | Skill | Reads | Produces (drafts, then operator-gated) |
|---|-------|-------|----------------------------------------|
| A1 | `adapt-connect-sources` | Jira/Confluence/Figma MCP handshake | `sync/source-sync-ledger.json` skeleton, discovered Jira field IDs |
| A2 | `adapt-recon-product` | Jira epics/issues (JQL), Confluence, **code repo** | `Product/existing-features.md`, `Product/product-context.md`, `Product/code-structure.md`, **`sync/platform-profile.md`** (discovered platforms + per-platform conventions), `sync/jira-map.md`, `sync/confluence-map.md`, `Product/assumptions.md` |
| A3 | `adapt-recon-design` | Figma file, code UI tokens | `sync/figma-map.md`, extracted `Design/design-system/*`, design `sync/source-conventions.md` |
| A4 | `adapt-materialize-product` | confirmed A2/A3 outputs | `sync/navigation-map.md`, `sync/knowledge-map.md`, `sync/source-conventions.md` (final), ledger Product rows |
| A5 | `adapt-adopt-figma-existing` | Figma file | `Design/design-system/figma-component-registry.json`, `figma-library-state.json` (`mode: adopt-existing`) |

**Every recon skill STOPS at REVIEW so the operator confirms/corrects assumptions before anything is trusted.** Brownfield extraction is a *starter baseline*, not authority.

---

## Journey FEATURE EPIC — ship the next feature (per epic)

```mermaid
flowchart LR
  PF1[product-feature-bind F1]
  PF2[research - problem - solutions F2-F4]
  PF5[product-feature-write-spec F5]
  PF6[product-feature-sync-jira F6]
  F7["F7: design-refresh-tasks + design-feature-intake"]
  DFsk[design-flow-sketches G25]
  DF[wireframes - hifi - handoff]
  PC[product-refresh-design-handoff]
  PF1 --> PF2 --> PF5 --> PF6 --> F7 --> DFsk --> DF --> PC
```

| Stage | Skills |
|-------|--------|
| 1. Product starts | `product-feature-bind` (adopt or create Jira Epic) → research → define → explore → `product-feature-write-spec` (may decompose into sub-features) |
| 2. Product syncs Jira | `product-feature-sync-jira` (F6) — stories/tasks under the Epic + Confluence spec page |
| 3. Design continues | **F7 (mandatory)**: `design-refresh-tasks` → `design-feature-intake`; then `design-flow-bind` → **`design-flow-sketches` (G25)** → `design-flow-wireframes` → `design-flow-hifi-spec` (in the **existing** Figma file, reusing adopted components) → `design-flow-handoff` (Jira design status + Figma-for-Jira link) |
| 4. Product closes | `product-refresh-design-handoff` → reconcile ledger → `workflow.completed` |

Do **not** stop after F6 — F7 and the Product close stage are part of the workflow.

### Epic ↔ flow mapping

| Concept | Slug / path |
|---------|-------------|
| Product feature epic | `[epic-slug]` → `Product/features/[epic-slug]/` |
| Jira Epic | issue key recorded in `feature-state.json` `links.jiraEpic` |
| Design pipeline key | `[flowSlug]` → `stages.flows.[flowSlug]` |
| F7 intake brief | `Design/flows/[epic-slug]/brief.md` |

**Default:** `[epic-slug]` = `[flowSlug]`. When they differ, F7 registers `featureIntake.[epic-slug].flowSlug`.

---

## After each skill — REVIEW protocol

Every gated skill: **artifact chain review** → **consistency check** → **REVIEW BLOCK** → stop until `approved`. Utility skills end with a **Completion report** (no stop). Templates: [`.cursor/rules/geist-03-skill-operator-guidance.mdc`](../.cursor/rules/geist-03-skill-operator-guidance.mdc).

- **What to review** — artifacts written; gates CLEAR | BLOCKED; **`MULTI-SYSTEM SYNC: CLEAR | BLOCKED`** when Jira / Confluence / Figma were touched.
- **How to respond** — `approved` (auto-runs next skill) · `revised: [feedback]` · `blocked: [reason]` · `decompose: [subpart] — [reason]` · `approved — stop` / `approved — hold`.
- **Where you are** — journey, step, epic, Jira Epic key.

**Auto-continue:** On bare `approved`, the agent runs the primary next skill in the same turn.

**Workflow boundary (G-Nav):** After `design-flow-handoff`, next is always `product-refresh-design-handoff` — never auto-chain to another Design flow. After Product close, the next epic starts with `product-feature-bind`.

**Two-phase REVIEW (G25):** Figma-touching skills present Phase A (local md) first — no Figma MCP; Phase B (Figma sync) only after Phase A `approved`.

**Source-update etiquette:** Before any external write, read `sync/source-conventions.md` + the relevant `sync/*-map.md`; match existing conventions; never duplicate existing issues/pages/components; touch only in-scope entities; conflicts **BLOCK** (geist-02). See `rules/tier1/source-update-etiquette.md` in each module.

---

## Cross-source reconciliation

`sync-reconcile` (Product-Geist) pulls current Jira + Confluence + Figma + code state, diffs against `sync/source-sync-ledger.json`, and surfaces drift at REVIEW. Write-back happens only through the explicit gated skills above. Full contract: [`sync/SOURCE-SYNC.md`](sync/SOURCE-SYNC.md).

---

## Where things live

| Surface | Product-Geist | Design-Geist |
|---------|---------------|--------------|
| Operator guide | `OPERATOR-GUIDE.md` | `OPERATOR-GUIDE.md` |
| Always-on rules (deployed) | `rules/tier1/` (incl. `source-update-etiquette.md`) | `rules/tier1/` (incl. local-sketch-first + etiquette) |
| Conditional rules | `rules/tier2/` | `rules/tier2/` |
| Skills | `skills/*/SKILL.md` | `skills/*/SKILL.md` |
| Sync contracts | `sync/JIRA-SYNC.md`, `sync/CONFLUENCE-SYNC.md` | `sync/FIGMA-SYNC.md` |
| Cross-source contract | \.\./sync/SOURCE-SYNC.md (shared) | \.\./sync/SOURCE-SYNC.md (shared) |
| Runtime templates | `scaffold/` | `scaffold/` |
| Deploy scripts | `scripts/` | `scripts/` |

Runtime (bound product) mirrors root Geist — `Product/`, `Design/`, `sessions/` — plus **one** extra folder, `sync/`, holding the ledger and source maps.
