---
name: design-a11y-audit
description: >-
  Optional cross-cutting quality skill. WCAG 2.2 accessibility audit of the flow, with
  per-platform touch-target bars resolved from the platform profile. Produces a per-screen
  pass/fail report; may annotate Figma. Operator-invoked before close.
---

# design-a11y-audit

**Cross-cutting quality (optional, operator-invoked).** Shared: `rules/tier2/evidence-and-sources.md`, `rules/tier2/error-prevention-and-trust.md`, `rules/tier2/mobile-interaction-patterns.md`, `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`.

**Gate:** the flow's `hifi.approved == true`. **Target:** WCAG 2.2 **AA** by default (or the level set in `product-context.md`).

## Steps

1. Resolve the **applicable touch-target bar per in-scope platform row** from `sync/platform-profile.md` (`rules/tier2/evidence-and-sources.md` § Touch target bars) — e.g. HIG 44pt for an Apple row, M3 48dp for Android, WCAG 24px for web.
2. Audit each flow screen against the enforceable AA checks: target size (2.5.8), focus not obscured (2.4.11), drag alternatives (2.5.7), text contrast (1.4.3), non-text contrast (1.4.11).
3. Cover motion/reduced-motion, screen-reader semantics, and keyboard/switch operability as the in-scope platforms require.
4. Write `Design/flows/[flowSlug]/quality/a11y-audit.md` — per-screen pass/fail, issues table (SC, screen, severity, fix), resolved touch-target bar per platform.
5. Optional: annotate Figma frames with a11y issues (change class S) per conventions.
6. Failures → recommend `update-with` on the affected step; do not silently fix.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Every in-scope platform's bar is resolved from the profile (no assumed stack). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `a11y-audit.md` — per-screen WCAG 2.2 AA pass/fail; per-platform bar resolved from profile
- [ ] Failing SCs + recommended `update-with` scope
- [ ] Optional Figma annotations (if made)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (only if Figma annotated)

### How to respond
- `approved` — audit accepted; `crossCutting.a11y.approved = true`
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.a11y = { done: true, approved: true }`
- **Next skill:** another quality skill, or `product-refresh-design-handoff` to close. Failures → `update-with` first.

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`
