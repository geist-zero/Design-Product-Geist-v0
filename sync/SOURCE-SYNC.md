# Cross-source sync — Geist-v0

The contract that ties the four sources of an existing product together: **Jira** (planning/status), **Confluence** (docs), **Figma** (design), and the **code repo** (shipped truth). Read this before any cross-source operation.

Module contracts: [`../Product-Geist/sync/JIRA-SYNC.md`](../Product-Geist/sync/JIRA-SYNC.md) · [`../Product-Geist/sync/CONFLUENCE-SYNC.md`](../Product-Geist/sync/CONFLUENCE-SYNC.md) · [`../Design-Geist/sync/FIGMA-SYNC.md`](../Design-Geist/sync/FIGMA-SYNC.md).

Used by every adapt/feature/close skill and, centrally, by `sync-reconcile`.

---

## Model — read + reconcile, gated write-back

Geist-v0 does **not** do live bi-directional auto-sync (high conflict risk). Instead:

```mermaid
flowchart LR
  SRC[Jira Confluence Figma Code] -->|pull| RECON[sync-reconcile]
  RECON -->|diff vs ledger| DRIFT[Drift report at REVIEW]
  DRIFT -->|operator approves| WRITE[Gated write-back skills]
  WRITE -->|record| LEDGER[source-sync-ledger.json]
  LEDGER --> RECON
```

1. **Read** — pull current state from each source.
2. **Reconcile** — diff against the ledger; classify each entity `in-sync | drifted | new | orphaned`.
3. **Gate** — present drift at REVIEW; the operator decides.
4. **Write-back** — only through explicit skills (`product-feature-sync-jira`, `product-refresh-design-handoff`, `design-flow-handoff`), never from `sync-reconcile` itself.

---

## Source of truth per data type

| Data type | Source of truth | Consumers |
|-----------|-----------------|-----------|
| Epics, stories, tasks, workflow status | **Jira** | everyone |
| Specs, problem defs, product context, decisions | **Confluence** | Product, Design |
| Design (screens, components, tokens) | **Figma** (existing file) | Design, Engineering |
| Shipped behavior, real tokens, module boundaries | **Code repo** (read-only baseline) | Product, Design |
| Cross-references between the above | **the ledger** (this file's runtime instance) | `sync-reconcile` |

When two sources disagree, the source-of-truth column wins **for its data type**; any genuine ambiguity **BLOCKS** per geist-02.

---

## The ledger — `sync/source-sync-ledger.json`

Runtime file at the bound-project root. Machine-readable map; `sync/knowledge-map.md` is its human companion. Schema:

```json
{
  "version": 1,
  "product": "[product-name]",
  "generatedAt": "",
  "lastReconciled": "",
  "sources": {
    "jira": { "baseUrl": "", "projectKey": "", "epicLinkFieldId": "", "storyPointsFieldId": "", "connected": false },
    "confluence": { "baseUrl": "", "spaceKey": "", "homePageId": "", "connected": false },
    "figma": { "fileKey": "", "url": "", "mode": "adopt-existing", "connected": false },
    "code": { "repoPath": "", "vcsRemote": "", "commit": "" }
  },
  "entities": [
    {
      "id": "[epic-slug]",
      "kind": "epic | story | design-task | spec | flow | component | token-set",
      "sourceOfTruth": "jira | confluence | figma | code",
      "refs": {
        "local": "Product/features/[slug]/feature-spec.md",
        "jira": "PROJ-123",
        "confluence": "pageId or url",
        "figma": "nodeId or page name",
        "code": "path/to/module"
      },
      "hash": "",
      "lastReconciled": "",
      "driftStatus": "in-sync | drifted | new | orphaned",
      "notes": ""
    }
  ]
}
```

- **`hash`** — content fingerprint of the local artifact (or a source-provided version/etag) used to detect drift.
- **`driftStatus`** — set by `sync-reconcile`; `new` = present in a source but not the ledger; `orphaned` = in the ledger but gone from its source.
- Rows are seeded at ADAPT (`adapt-connect-sources` skeleton, recon skills fill refs) and updated on every gated write-back.

---

## Conflict-resolution order (cross-source)

Applied by `sync-reconcile` when the same logical entity differs across sources:

1. **Status** → Jira wins (transition, don't overwrite).
2. **Spec text** → Confluence wins on merge; local wins on an approved push.
3. **Design** → Figma wins; the code baseline is reference only.
4. **Shipped reality** → code wins for "what actually exists" (e.g. a token value); a mismatch with Figma is a **BLOCK**, not an auto-fix.
5. Anything not covered, or two equally valid options → **BLOCK** and ask (geist-02).

`sync-reconcile` reports; it never resolves silently.

---

## Etiquette dependency

All write-back obeys `rules/tier1/source-update-etiquette.md` (deployed in both modules): match discovered conventions in `sync/*-map.md` + `sync/source-conventions.md`, touch only in-scope entities, no duplicates, record every write in the ledger.
