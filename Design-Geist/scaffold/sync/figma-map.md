# Figma map — [product-name]

> STATUS: DRAFT — awaiting operator confirmation. Produced by `adapt-recon-design`. How to produce/obey: `rules/tier2/figma-structure.md`.

How **this** product's existing Figma file is organized. Read before any Figma write. Mode: `adopt-existing`.

## File

| Field | Value |
|-------|-------|
| URL | `[figmaUrl]` |
| File key | `[fileKey]` |

## Page / section structure

```
[Cover]
[Foundations]  (tokens, styles)
[Components]   (library)
[Flows]
  [existing flow pages]
```

## Component library (by reuse frequency)

| Component | Node id | Variants / states | Tokens used |
|-----------|---------|-------------------|-------------|
| `[Button]` | `[id]` | `[default/hover/disabled]` | `[color/primary, radius/md]` |

## Token system (three-layer)

| Layer | Examples |
|-------|----------|
| Primitive | `[color/blue/500, space/4]` |
| Semantic | `[color/primary, surface/raised]` |
| Component | `[button/bg, card/radius]` |

## Naming conventions (observed)

- Pages: `[pattern]`
- Layers/components: `[pattern]`

## Do / Don't

- Do: instance existing components; match page/section conventions; reference existing token variables.
- Don't: recreate an existing component; restructure existing pages; introduce off-token values (Figma-vs-code mismatch BLOCKS).
