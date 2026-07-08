# Code reconnaissance — read-only baseline

> Tier 2 — cited by `adapt-recon-product` (and Design's `adapt-recon-design`). The code repo is the **shipped-truth baseline**; it is read-only for the pipeline.

## Investigate (read-only)

1. Map top-level structure and identify the tech stack (package manifests, build config).
2. **Identify the delivery platforms** — app targets, service boundaries, web front-ends, CLIs — and their per-platform stacks. These become the rows of `sync/platform-profile.md` (`rules/tier2/platform-profile.md`). Record only what exists; assume no fixed platform set.
3. Locate module/package boundaries and where features live.
4. Find the design-token source (theme file, CSS custom properties, tokens.json) — feeds the design system extraction.
5. Note established patterns (state management, styling, naming).
6. Where the repo contradicts Jira/Confluence/Figma, record it as an **assumption/BLOCK item** — do not silently pick a winner.

## Align with the operator

- The operator pastes the repo path; confirm it is the right repo and branch.
- Every non-trivial inference goes into `Product/assumptions.md` for confirmation.
- Extraction is a **starter baseline, not authority** — the operator's confirmation makes it trusted.

## Never

- Write to, refactor, or run the repo as part of product/design pipeline work (reference only).
- Treat extracted tokens/patterns as authoritative before REVIEW.
