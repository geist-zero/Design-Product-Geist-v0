# Figma component architecture — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. Component and instance discipline in the **adopted** Figma file. Mandatory when creating or extending UI that appears more than once or has more than one visual state. Composes with `rules/tier2/component-registry.md`, `rules/tier2/screen-composition.md`, `sync/FIGMA-SYNC.md`.

Design language system: **tokens → components → patterns → pages**.

## Principle

> If it appears more than once or has more than one visual state → **component (or component set)**, not a loose frame. Variants derive from **token variables** and documented properties — not duplicate layers with manual overrides.

## §1 — Plan before MCP write (local spec first)

| Reuse signal | Action |
|--------------|--------|
| 2+ screens or 2+ states | Component set — reuse an adopted component if one exists |
| Icon glyph in 2+ contexts | Icon component from the adopted system |
| One-off frame | Frame OK — document why not a component |

Before Figma MCP, the local spec lists **Anatomy**, **Variant axes**, **Token map** (semantic color/type/spacing per variant), **States**. A needed component that does not exist in the adopted system is recorded as `productPending` in the registry (G26 blocks hi-fi until it exists).

## §2 — Token binding

- Fills, strokes, text → the product's semantic Color variables (Light + Dark resolved).
- Typography → the adopted text styles; spacing/radius → Dimension tokens.
- **No raw hex** on component layers → readiness fail.

## §3 — Variant model

- Component properties = user-meaningful axes; variants = property combinations mapped to tokens.
- One state pattern per family (variant axis or nested component) — document the choice.
- Do not create separate components per color — use variables + properties.
- Extend on product-specific pages; do not edit adopted library masters in place (`rules/tier2/design-system-structure.md`).

## §4 — Instance discipline on flow pages

- Wireframes / Hi-Fi / Responsive: **instance** the adopted library + product-specific components.
- Detached copy or override on a hi-fi/responsive/handoff page → fix or promote to a component **before that step's REVIEW is approved**.

## §5 — REVIEW checklist

- `Component planned: yes | n/a (one-off)`
- `Token-bound layers: pass | fail`
- `Variant axes documented: yes | n/a`
- `Instances not detached on flow pages: pass | fail`
- `New components exist or tracked productPending (G26): pass | fail`

Log in the skill's `reviewSpotChecks[]` when component architecture is checked.
