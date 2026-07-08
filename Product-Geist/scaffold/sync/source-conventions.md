# Source conventions — [product-name]

> Produced by `adapt-materialize-product` (consolidates the `*-map.md` house styles). The single doc `source-update-etiquette` dereferences before any external write.

## Jira

- Naming: `[epic pattern]` / `[story pattern]`
- Status flow: via transitions in `jira-map.md` only
- Labels/components: `[conventions]`
- Never: hard-code field IDs; edit out-of-scope issues

## Confluence

- Spec page title: `[pattern]`; placement under `[parent]`
- Templates: `[which to reuse]`
- Never: parallel hierarchy; overwrite newer edits without diff

## Figma

- Page/section: `[conventions]`; layer naming `[pattern]`
- Components: instance from library; additions placed in `[Components page]`
- Tokens: reference existing variables; no off-token values
- Never: recreate existing components; restructure existing pages

## Code (read-only)

- Feature location: `[pattern]`; token source: `[path]`
- Never: write to the repo from the design/product pipeline (reference only)

## Global

- Every write is REVIEW-gated and recorded in the ledger.
- Conventions conflict or ambiguity → BLOCK (geist-02).
