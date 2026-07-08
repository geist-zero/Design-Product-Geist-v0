# Design tokens — [product-name]

> STATUS: DRAFT — awaiting operator confirmation. Produced by `adapt-recon-design` (Figma variables ∪ code tokens). Three-layer DTCG taxonomy. Figma-vs-code mismatches are BLOCK items.

## Primitive

| Token | Value (code) | Value (Figma) | Match? |
|-------|--------------|---------------|--------|
| `color/blue/500` | `[#...]` | `[#...]` | yes/no |
| `space/4` | `[8px]` | `[8]` | yes/no |

## Semantic

| Token | → primitive |
|-------|-------------|
| `color/primary` | `color/blue/500` |
| `surface/raised` | `[...]` |

## Component

| Token | → semantic |
|-------|------------|
| `button/bg` | `color/primary` |

## Mismatches (BLOCK)

- `[list any code↔Figma disagreements — operator resolves before trust]`
