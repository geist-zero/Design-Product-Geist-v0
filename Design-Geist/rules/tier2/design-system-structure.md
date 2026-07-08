# Design system structure — adopt-existing integrity

> Tier 2 — load when a skill cites it. On a brownfield product the design system is **adopted** from the existing Figma file (`mode: adopt-existing`), not forked from a template. Preserve the file's real page map, collection names, and semantic token paths as discovered in `sync/figma-map.md`.

## Core principle

Match what exists. The adopted file's structure — pages, component library, token collections, naming — is the source of truth. Additions are **additive** and follow the observed conventions; they never rename or delete existing structure without operator confirmation.

## Rules

1. **Observed page map is authoritative.** Record it in `figma-map.md`; new flow pages append using the file's existing naming pattern.
2. **Token collections keep their existing names and semantic paths.** New tokens extend the existing scale; a genuinely new primitive is a `productPending`-style addition flagged at REVIEW.
3. **Component home:** reusable components live where the adopted file already keeps them; flow pages **instance** components only.
4. **Unchanged layers:** reference the adopted values directly; do not restyle in place.
5. **Changed/added layers:** document the delta + evidence in `Design/design-system/`; cascade via `update-with` if changed after flows started.
6. **Additive by default:** no destructive deletes or renames without impact analysis + operator confirmation (`rules/tier1/source-update-etiquette.md`, geist-02).

## Never

- Introduce a parallel token or component scheme alongside the adopted one.
- Rename or move existing pages/collections to match a template.
- Treat an extracted/inferred convention as authoritative before it is confirmed in `assumptions.md`.
