# Engineering requirements — Product-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. Cross-cutting engineering dimensions for a Feature Epic on an existing product. Platforms come from `sync/platform-profile.md`; planning lives in Jira, docs in Confluence. Design gate: `rules/tier2/design-work-requirements.md`.

**When this applies:** `product-feature-explore-solutions`, `product-feature-write-spec`, `product-feature-sync-jira`, `update-with`.

## Platforms and phases

Engineering scope is expressed against the **in-scope engineering rows** of `platform-profile.md` — never a fixed surface enum. Common cross-cutting phases (include only those the product uses):

| Phase | Scope | Jira label (per `jira-map.md`) |
|-------|-------|-------------------------------|
| **Contract / mock** | API contracts, stubs, fake data | `[label]` |
| **Per-platform build** | One Story per in-scope engineering row (`ios`, `web`, `backend`, …) | `[per-platform label]` |
| **Real backend / integration** | Production services, data, auth | `[label]` |
| **Tests** | Per-phase test strategy | `[label]` |
| **Analytics** | Events, funnels, consent | `[label]` |
| **CI/CD** | Build, test, deploy enablers | `[label]` |

Encode phase + platform via the discovered Jira naming convention (e.g. `[platform-key] — [slug]`) and labels/components. Omit phases a platform does not need; tag unknowns `ASSUMPTION — needs validation`.

## Planning granularity

Engineering **execution** stays gated by the design handoff (Design gate below). **Planning** detail is staged:

| Layer | When | Granularity |
|-------|------|-------------|
| `feature-spec.md` `## Engineering requirements` | F5 | Feature-level intent per in-scope platform (contract vs real, test strategy) — not per-screen tasks |
| Jira stories | F6 | One Story per in-scope platform row; engineering rows `blocked by` the Design row |
| Post-design breakdown | after Design Story Done | Per-deliverable subtasks once the blocking `Design — [slug]` Story is Done |

This reduces churn when design changes scope; it does not permit engineering UI work before the design handoff is Done.

## `feature-spec.md` — Engineering requirements template

```markdown
## Engineering requirements

### In-scope platforms (from platform-profile.md)

| Platform key | In MVP | Notes |
|--------------|--------|-------|
| [key] | yes/no | [stack, reuse of existing modules from code-structure.md] |

### Per platform
- Contracts / integration points (reuse existing services where possible)
- Modules that change vs. new (trace to `code-structure.md`)
- Constraints (min OS, browser support, offline, perf) — only as the platform requires

### Test strategy
| Phase | Test scope |
|-------|------------|
| [phase] | [scope] |

### Analytics / CI-CD (when in scope)
- Events + owners; required checks before merge
```

## Consistency check — engineering lens

1. In-scope platforms in the spec match rows in `platform-profile.md` and Stories in Jira.
2. Engineering requirements trace to real modules/components in `code-structure.md`.
3. Each engineering Story is `blocked by` the `Design — [slug]` Story per `rules/tier2/design-work-requirements.md`.
4. No platform appears that is not a confirmed profile row (geist-02 BLOCK).
