---
name: design-a11y-audit
description: >-
  Optional cross-cutting quality skill. WCAG 2.2 accessibility audit of the flow, with
  per-platform touch-target bars from the platform profile and G9 findings disposition.
  Operator-invoked before close.
---

# design-a11y-audit

**Cross-cutting quality (optional, operator-invoked).** Shared: `rules/tier2/evidence-and-sources.md`, `rules/tier2/error-prevention-and-trust.md`, `rules/tier2/mobile-interaction-patterns.md`, `rules/tier2/findings-disposition-and-dependency-reopen.md` (**G9**), `rules/tier1/source-update-etiquette.md`, `sync/FIGMA-SYNC.md`.

**Gate:** the flow's `hifi.approved == true`. **Target:** WCAG 2.2 **AA** by default (or the level set in `product-context.md`).

**G9 preflight:** if `crossCutting.findingsQueue[]` (or heuristic disposition) still has open items that list `design-a11y-audit` in `blocksForward`, consistency is **BLOCKED** until `update-with` clears them (or operator accepts residual majors).

## Steps

1. Resolve the **applicable touch-target bar per in-scope platform row** from `sync/platform-profile.md` (`rules/tier2/evidence-and-sources.md` § Touch target bars) — e.g. HIG 44pt for an Apple row, M3 48dp for Android, WCAG 24px for web.
2. **G9 — Surface coverage.** Load in-scope surfaces from the platform profile + bind; emit `## Surface coverage` in the audit artifact.
3. Audit each flow screen against the enforceable AA checks: target size (2.5.8), focus not obscured (2.4.11), drag alternatives (2.5.7), text contrast (1.4.3), non-text contrast (1.4.11).
4. Cover motion/reduced-motion, screen-reader semantics, and keyboard/switch operability as the in-scope platforms require.
5. Write `Design/flows/[flowSlug]/quality/a11y-audit.md` — per-screen pass/fail, issues table (SC, screen, **Surface**, severity, fix), resolved touch-target bar per platform, plus **`## Findings disposition`** per G9.
6. Optional: annotate Figma frames with a11y issues (change class S) per conventions; update `findingsQueue` when present.
7. Critical/major with `blocksForward` → **Next skill is `update-with`**; do not silently fix.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Every in-scope platform's bar is resolved from the profile (no assumed stack).

**G9 minimum:** surface coverage + disposition for critical/major; open critical `blocksForward` without disposition choice → BLOCKED.

Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `a11y-audit.md` — per-screen WCAG 2.2 AA pass/fail; per-platform bar resolved from profile
- [ ] **Surface coverage** + **Findings disposition** (G9)
- [ ] Failing SCs + recommended `update-with` scope / Jira timing
- [ ] Optional Figma annotations (if made)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (only if Figma annotated)

### How to respond
- `approved` — continue only when G9 allows
- `approved — backfill first` — run `update-with`
- `approved — schedule only` — propose Jira Dependencies then continue (no open Design reopen)
- `approved — accept residual: [ids]` — majors only
- `revised: [feedback]` · `blocked: [reason]`

### After approval
- `stages.flows.[flowSlug].crossCutting.a11y = { done: true, approved: true }`; update `findingsQueue` as disposed
- **Next skill (G9):** `update-with` when open Design/Product locks block forward; otherwise another quality skill or `product-refresh-design-handoff`
- **Docs:** [`rules/tier2/findings-disposition-and-dependency-reopen.md`](../../rules/tier2/findings-disposition-and-dependency-reopen.md)

### Where you are
- Journey: FEATURE EPIC · Cross-cutting quality · Flow: `[flowSlug]`
