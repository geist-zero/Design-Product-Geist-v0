# Artifact paths (Geist-v0 — Design)

> Tier 1 — always on. Canonical Design runtime locations.

```
[project-root]/
  Design/
    00-DESIGN-BIND.md
    design-system/
      tokens.md  component-inventory.md
      figma-component-registry.json
      figma/figma-library-state.json     # mode: adopt-existing
    flows/[flowSlug]/
      brief.md  context.md
      sketches/*.md  component-gap.md  flow-overview.md  figma-page-plan.md
      wireframes.md  hifi-spec.md  handoff.md  figma-links.md
  sessions/design/[date]-[slug]/
    pipeline-state.json  accumulated-knowledge.md
  sync/                                   # shared with Product
    platform-profile.md                    # platform set + per-platform design conventions
    figma-map.md  source-conventions.md  source-sync-ledger.json  ...
```

Rules:
- The design system is **adopted** from the existing Figma file, not forked.
- Source maps live in the shared `sync/` folder; design substance under `Design/`.
