---
name: design-asset-export
description: >-
  Optional cross-cutting quality skill. Define the export strategy and asset manifest for the
  feature's assets (icons, illustrations, images), with formats and densities resolved per
  platform from the platform profile, then export via Figma. Operator-invoked before close.
---

# design-asset-export

**Cross-cutting quality (optional, operator-invoked).** Shared: `rules/tier2/figma-doc-chrome.md`, `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`.

**Gate:** the flow's `handoff.approved == true` (typically after `design-engineering-handoff`).

## Steps

1. Read `engineering-handoff.md`, the flow's component/asset usage, and `sync/platform-profile.md`.
2. Write `Design/assets/export-strategy.md`:
   - **Per in-scope platform** (from the profile) — formats + densities + naming convention (e.g. `@1x/@2x/@3x` PNG/PDF for an Apple row; `mdpi…xxxhdpi` + vector for Android; `SVG` + `1x/2x` raster for web). Only platforms that exist in the profile.
3. Classify each asset (icon / illustration / image / animation) and map it to the export settings for each consuming platform.
4. Export via Figma MCP; write `Design/assets/asset-manifest.md` — asset → Figma node → exported variants → consuming platform.
5. Update the ledger; refresh export node labels (`rules/tier2/figma-doc-chrome.md`).

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Densities/formats trace to profile rows (no fixed platform assumptions). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `export-strategy.md` — per-platform formats/densities from the profile
- [ ] `asset-manifest.md` — asset → node → variants → consuming platform
- [ ] Exports produced; ledger + node labels updated
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] **MULTI-SYSTEM SYNC: CLEAR | BLOCKED** (Figma export touched)

### How to respond
- `approved` — `crossCutting.assetExport.approved = true`
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.assetExport = { done: true, approved: true }`
- **Next skill:** `product-refresh-design-handoff` to close.

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`
