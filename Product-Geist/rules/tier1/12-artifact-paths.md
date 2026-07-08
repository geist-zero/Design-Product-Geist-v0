# Artifact paths (Geist-v0 — Product)

> Tier 1 — always on. Canonical runtime locations. Same skeleton as root Geist + one `sync/` folder.

```
[project-root]/
  Product/
    00-PRODUCT-BIND.md
    product-context.md  existing-features.md  code-structure.md  assumptions.md
    design-handoff.md              # refreshed at close
    features/[slug]/
      feature-brief.md  discovery.md  problem-definition.md  solution-options.md
      feature-spec.md  feature-state.json
  sessions/product/[date]-[slug]/
    pipeline-state.json  accumulated-knowledge.md  reconcile-report.md
  sync/                            # the only new folder vs root Geist
    source-sync-ledger.json
    platform-profile.md            # discovered platform set + per-platform conventions
    jira-map.md  confluence-map.md  figma-map.md
    source-conventions.md  navigation-map.md  knowledge-map.md
```

Rules:
- Substance docs are ordinary artifacts under `Product/` — no separate knowledge tree.
- All source-organization maps live together in `sync/`.
- Design artifacts live under `Design/` (see Design module `12-artifact-paths.md`).
