# Screen composition — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. Per-screen composition execution: laying out components and screens so content is visible, non-overlapping, and fills the frame. Layout defaults live in `rules/tier2/layout-system.md`; component discipline in `rules/tier2/figma-component-architecture.md` + `rules/tier2/component-registry.md`.

**Applies to:** `design-flow-wireframes`, `design-flow-mockups`, `design-flow-hifi-spec`, `design-flow-responsive`.

## Plan before MCP

Every wireframe, hi-fi screen, and preview Figma write requires a local **composition plan** first (in the flow's per-screen md or inventory):

- Placement mode (default from `layout-system.md` screen class unless override cited).
- Planned instances from the registry (`rules/tier2/component-registry.md`) — adopted components first; new needs flagged `productPending` (G26).
- Vertical zones; full-bleed vs inset.

## Flow shelf layout

Each fidelity band on a flow page:

| Requirement | Rule |
|-------------|------|
| Parent section frame | Vertical auto-layout of sub-flow rows, `clipsContent: false`, padding = Section gap token |
| Sub-flow rows | One horizontal auto-layout row per sub-flow/branch from the approved route map; row gap = Section gap token |
| Screen frames | One frame per screen/state, left-to-right in journey order; sibling gap = Section gap token |
| Route arrows | Absolute-positioned annotations mirroring the approved route map — exempt from the overlap check |
| No overlap | Sibling bounds must not intersect (except route arrows / annotated by-design overlays) |
| Dimensions | Duplicate the platform's registered frame size (from `platform-profile.md` / adopted frames) — no ad-hoc sizes |
| Instances | From the registry only |

## Modal surfaces (scrim)

Bottom sheets, dialogs, and overlay loading states render over a **scrim** that dims content behind. Wireframes: neutral gray (no token binding). Mockups/Hi-Fi: token-bound scrim (`surface/scrim` or the product's documented equivalent), Light + Dark resolved. A modal screen without a scrim is a composition BLOCK.

## Placement modes

`fill` (full-screen modules), `center` (empty/loading/compact), `top` (banners), `bottom` (tab/nav), `sheet` (bottom/action sheets — scrim required).

## Construction rules

1. Screen templates use semantic surface tokens for Light/Dark — not raw hex.
2. Previews use standalone frames at the platform's registered dimensions.
3. Full-screen modules fill frame height — no floating small box in a large empty frame.
4. Variant grids horizontal, `clipsContent: false`; gap = Component grid gap token.
5. Compose from registry instances — do not recreate adopted components as custom frames/shapes on flow screens.

## Theme / surface audit

Every screen container uses a registered Theme Light/Dark frame and semantic surface tokens per zone. BLOCK on: raw hex fills, Light frame bound to a Dark-only token (or vice versa), missing Theme variant on paired previews, or a chrome module with the wrong zone surface.

## Pre-REVIEW checklist

- [ ] No overlapping sibling bounds (route arrows exempt)
- [ ] Parent + screen frames `clipsContent: false`
- [ ] All variant states visible in the screenshot
- [ ] Full-screen types fill frame height
- [ ] Composition plan documented with registry instances
- [ ] Token spacing everywhere (screens, sections, components, variants) — no ad-hoc px
- [ ] Modal screens show the scrim
- [ ] Route arrows match the approved route map
- [ ] Light/Dark containers use correct semantic surface tokens per zone
