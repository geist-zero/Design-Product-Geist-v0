# Figma structure — discovery + obey (existing file)

> Tier 2 — cited by `adapt-recon-design`, `adapt-adopt-figma-existing`, `design-flow-wireframes`, `design-flow-hifi-spec`. Companion: `sync/FIGMA-SYNC.md`, `sync/figma-map.md`. Load `/figma-use` before any `use_figma`.

## Discover (read-only, at ADAPT)

1. `get_metadata` the file → page/section/frame tree.
2. `search_design_system` → component library (record by reuse frequency) + token variables.
3. `get_screenshot` for visual reference.
4. Capture page/layer/component naming conventions into `figma-map.md`.

## Obey (during Feature Epic Figma writes)

- **Reuse before create** — instance components from the registry; never recreate.
- New components are additions placed where the library already lives, via a gated addendum; then registry `adopted[]` updated.
- Match page/section conventions; do not restructure existing pages.
- Reference existing token variables; introduce no off-token values.
- G25: no Figma MCP until local sketches for the scope are approved.
- At handoff, attach the frame to the Jira Story (Figma-for-Jira design link) and record it in the ledger.

## BLOCK conditions (geist-02)

- A component a flow needs is missing (`productPending`) → add via addendum before hi-fi (G26).
- Figma token value ≠ code baseline → BLOCK, operator resolves.
- Two valid placements/naming options → BLOCK, ask.
