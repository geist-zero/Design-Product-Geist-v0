# Design-Geist (Geist-v0) — operator guide

Runbook for the Design pipeline of the brownfield / Jira variant. Cross-framework journeys: [`GEIST-WORKFLOW.md`](../GEIST-WORKFLOW.md). Pipeline mechanics: [`rules/tier1/`](rules/tier1/).

**One skill per session** — artifact chain review → consistency check → REVIEW → stop until `approved`. Auto-run next skill on bare `approved` per [`rules/tier1/15-workflow-navigation.md`](rules/tier1/15-workflow-navigation.md).

Design works inside the product's **existing** Figma file — it does not fork a starter. Every screen reuses adopted components; new components are additions to the existing library, never duplicates (`rules/tier1/source-update-etiquette.md`). Platform-specific behavior (breakpoints, touch-target bars, asset densities, motion norms) comes only from `sync/platform-profile.md` — there is no assumed stack.

---

## Journey ADAPT (design side, once)

| Step | Skill | Artifact | Sources |
|------|-------|----------|---------|
| A3 | `adapt-recon-design` | `sync/figma-map.md`, `Design/design-system/tokens.md`, `Design/design-system/component-inventory.md`, design portions of `sync/source-conventions.md` | Figma file, code UI |
| A5 | `adapt-adopt-figma-existing` | `Design/design-system/figma-component-registry.json`, `Design/design-system/figma/figma-library-state.json` (`mode: adopt-existing`) | Figma file |

**Every recon step STOPS at REVIEW.** Extracted tokens/components are a starter baseline — operator confirms before the journey trusts them. Token/registry gaps between code and Figma **BLOCK** (geist-02).

---

## Journey FEATURE EPIC (design side, per epic)

Runs after Product F6. Prerequisite: `stages.adapt.approved` (design adoption complete).

| Step | Skill | Artifact | Figma / Jira |
|------|-------|----------|--------------|
| F7a | `design-refresh-tasks` | refresh `sync/source-sync-ledger.json` design rows | JQL re-query for new epics |
| F7b | `design-feature-intake` | `Design/flows/[epic-slug]/brief.md`; register `featureIntake` | link Jira Epic ↔ `[flowSlug]` |
| 1 | `design-flow-bind` | `Design/flows/[flowSlug]/brief.md` | — |
| 2 | `design-flow-sketches` (**G25**) | `Design/flows/[flowSlug]/sketches/*`, `component-gap.md`, `figma-page-plan.md` | local md only — no Figma MCP |
| 3 | `design-flow-wireframes` | `wireframes.md` → Figma Wireframes section | existing file, reuse components |
| 3b | `design-flow-mockups` (optional) | `mockups.md` → Figma Mockups section | mid-fi visual exploration; skippable |
| 4 | `design-flow-hifi-spec` | `hifi-spec.md` + `interaction-spec.md` (full motion) → Figma Hi-Fi section | existing file, reuse components |
| 4b | `design-flow-responsive` (conditional) | `responsive.md` → Figma responsive annotations | when a resizable platform row is in scope |
| 5 | `design-flow-handoff` | `handoff.md` | Jira design status Done; link Figma to issue (Figma-for-Jira) |

Then control returns to Product: `product-refresh-design-handoff` (G-Nav).

### Per-flow chain

```mermaid
flowchart LR
  B[flow-bind] --> S[flow-sketches G25] --> W[flow-wireframes] --> M["flow-mockups?"] --> H[flow-hifi-spec] --> R["flow-responsive?"] --> HO[flow-handoff] --> PC[product-refresh-design-handoff]
```

---

## Cross-cutting quality (optional, operator-invoked before the close)

Run any of these on an approved flow between `design-flow-handoff` and the Product close. None auto-chain; bare `approved` after handoff still routes to `product-refresh-design-handoff`.

| Skill | Produces |
|-------|----------|
| `design-heuristic-review` | Nielsen 10 + cognitive walkthrough findings (severity-rated) |
| `design-a11y-audit` | WCAG 2.2 AA audit; per-platform touch-target bars from the profile |
| `design-prototype-link` | Prototype links for critical paths + Jira design-link |
| `design-engineering-handoff` | Cross-platform engineering-readiness package + unblock chain |
| `design-asset-export` | Export strategy + asset manifest; densities/formats per profile |
| `design-sync-push` | Gated design status/proof write-back to Jira |

Blocker/major findings route to Product `update-with`, not a silent patch.

---

## Gates

| Gate | Requirement |
|------|-------------|
| **G25** | Local sketches approved before any Figma MCP for that scope (`rules/tier1/13-local-sketch-first.md`) |
| **G26** | Every component the flow needs already **exists in the adopted Figma file** (registry has no `productPending` for in-scope components) or is added via a gated addendum before hi-fi |
| **Etiquette** | Read `sync/source-conventions.md` + `sync/figma-map.md` before any Figma write; match page/section/naming conventions; extend the existing library, never duplicate |

Figma writes only after REVIEW approval and only inside the existing file's conventions.
