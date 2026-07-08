# Figma sync — Design-Geist (Geist-v0)

Operational Figma MCP contract for the brownfield variant: adopt the product's **existing** Figma file (no starter fork), reuse its components, and add feature work inside its conventions. Cross-source ledger: [`../../sync/SOURCE-SYNC.md`](../../sync/SOURCE-SYNC.md). Discovered structure: `sync/figma-map.md`. G25 gate: `rules/tier1/13-local-sketch-first.md`.

Used by `adapt-recon-design`, `adapt-adopt-figma-existing`, `design-flow-wireframes`, `design-flow-hifi-spec`, `design-flow-handoff`, `sync-reconcile`.

**Load `/figma-use` before any `use_figma` call.**

## Difference from root Geist

Root Geist forks a Geist Design Starter (`mode: fork-from-template`). Geist-v0 **adopts the existing product file** (`mode: adopt-existing`). There is no starter structure to rely on — the file's real pages, sections, components, and token variables are the source of truth, captured in `sync/figma-map.md` and `Design/design-system/figma-component-registry.json`.

## Universal micro-loop

```
Preflight (read figma-map + registry + source-conventions)
  → Parent audit (does the target page/section/component already exist?)
  → Inspect (get_metadata / search_design_system)
  → Plan one op
  → Execute (use_figma) — only after G25 + REVIEW
  → Validate (get_screenshot / get_metadata)
  → Log (ledger + figma-links.md)
  → repeat or REVIEW
```

## Adoption reads (A3/A5, read-only)

| Read | Tool | Captured in |
|------|------|-------------|
| File page/section tree | `get_metadata` | `sync/figma-map.md` |
| Component library | `search_design_system` | `figma-component-registry.json` |
| Token variables (color/number/string) | `search_design_system` / `get_metadata` | `Design/design-system/tokens.md` |
| Visual reference | `get_screenshot` | inline in maps |

## Fidelity bands (feature work, inside the existing file)

| Band | Prerequisite | Figma target |
|------|--------------|--------------|
| Wireframes | `flows.[slug].sketches.approved` + `wireframes.localApproved` | a Wireframes section that matches the file's existing page convention |
| Hi-Fi | `wireframes.approved` + `hifi.localApproved` + G26 (components exist) | Hi-Fi section, reusing adopted components + tokens |

## Guards

1. **Reuse before create** — never recreate a component that exists in the registry; instance it. New components are additions via a gated addendum, placed where the library already lives.
2. **Match conventions** — page names, section order, layer naming, and token references follow `sync/figma-map.md` + `sync/source-conventions.md`.
3. **Scope only** — touch only frames/components for the current epic; never restructure existing pages.
4. **G25** — no Figma MCP until local sketches for the scope are approved.
5. **Design-link to Jira** — at handoff, attach the Figma frame to the Jira Story via the Figma-for-Jira design link; record it in the ledger.
6. Token value mismatch between Figma and code baseline → **BLOCK** (geist-02), surfaced to the operator, not auto-fixed.

## Local ↔ Figma map

| Local | Figma |
|-------|-------|
| `Design/flows/[slug]/wireframes.md` | Wireframes section frames |
| `Design/flows/[slug]/hifi-spec.md` | Hi-Fi section frames |
| `Design/flows/[slug]/figma-links.md` | live node URLs |
| `Design/design-system/figma-component-registry.json` | component index (SSOT for composition) |
