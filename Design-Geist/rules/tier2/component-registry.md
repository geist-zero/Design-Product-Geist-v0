# Component registry — adopt-existing

> Tier 2 — cited by `adapt-adopt-figma-existing`, `design-flow-wireframes`, `design-flow-hifi-spec`. Schema owner for `Design/design-system/figma-component-registry.json`.

## Purpose

The single source of truth for what components exist in the adopted Figma file, so no skill recreates one. Read before composing any screen.

## Schema

```json
{
  "mode": "adopt-existing",
  "figmaFileKey": "",
  "adopted": [
    { "name": "Button", "nodeId": "", "variants": ["default","hover","disabled"], "tokens": ["button/bg"] }
  ],
  "productPending": [
    { "name": "NeededComponent", "neededByFlow": "[slug]", "reason": "" }
  ]
}
```

## Rules

- `adopted[]` = real nodes in the existing file. Populate from the confirmed `component-inventory.md` at A5.
- `productPending[]` = components a flow needs that do not exist yet. **G26** blocks hi-fi while any in-scope item is pending.
- Adding a component: build it in the existing library (gated addendum), then move it from `productPending[]` to `adopted[]`.
- Never duplicate an `adopted[]` component; instance it.

## Preflight (before Figma MCP)

1. Read the registry.
2. For each screen component, confirm it is in `adopted[]`. If not, it must be a `productPending[]` item resolved before hi-fi.
