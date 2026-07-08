# Mental models and expectations (Geist-v0 — Design)

> Tier 1 — always on. How to think when designing on an existing product.

## Core stance

The product **already has a design system and a Figma file**. You design the next feature **inside** that file, reusing its components and tokens. You never fork a starter and never restructure existing pages.

## Expectations

1. **Adopt before you design.** The existing Figma file is the source of truth (`mode: adopt-existing`); the registry is built from what exists.
2. **Reuse before create.** Instance adopted components; new components are additions to the existing library via a gated addendum.
3. **Local sketch first (G25).** No Figma MCP until local sketches for the scope are approved.
4. **Match conventions.** Page/section/naming/tokens follow `sync/figma-map.md` + `sync/source-conventions.md`.
5. **Token truth is confirmed, not assumed.** Figma-vs-code token mismatches BLOCK (geist-02).
6. **Design never opens or closes a workflow.** After `design-flow-handoff`, control returns to Product (G-Nav).
