# Code reconnaissance — design tokens (read-only)

> Tier 2 — cited by `adapt-recon-design`. The code repo is the shipped-truth baseline for design tokens; read-only for the pipeline. Product companion: `../../Product-Geist/rules/tier2/code-recon.md`.

## Extract (read-only)

1. Locate the token source (theme file, CSS custom properties, `tokens.json`, Tailwind/Style Dictionary config).
2. Read colors, typography, spacing, radius, elevation.
3. Organize into the **three-layer DTCG taxonomy**: primitive → semantic → component.
4. Reconcile against the Figma variables from `adapt-recon-design` — record every mismatch.

## Align with the operator

- Token extraction is a **starter baseline, not authority**.
- Each Figma-vs-code mismatch is a **BLOCK item** in `Product/assumptions.md` — the operator picks the source of truth; no silent merge (geist-02).

## Never

- Write to the repo.
- Trust extracted tokens before the recon REVIEW confirms them.
