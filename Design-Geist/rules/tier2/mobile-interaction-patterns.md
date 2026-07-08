# Interaction patterns — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. Applies when an in-scope platform row in `sync/platform-profile.md` has a UI (touch, pointer, or both). Conventions resolve **per platform row** — there is no universal default.

## Rules

1. **Touch/pointer targets** meet the strictest applicable bar for each in-scope platform row (`rules/tier2/evidence-and-sources.md` § Touch target bars). Resolve from the profile, not an assumed stack.
2. **Spacing:** adjacent small targets separated so hit regions do not overlap.
3. **No dead-ends** — every screen has a forward path or explicit exit.
4. **Non-blocking feedback** for info; modals for destructive/blocking only.
5. **Platform baseline** — follow the in-scope platform's official guidance (HIG / M3 / web platform / framework) unless a deviation is documented with `Evidence:` and approved at REVIEW.
6. **Navigation choice** — conditional (below); REVIEW BLOCK when ambiguous.
7. **RTL / i18n** — mirror directional UI when the product supports RTL locales.

## Core design stance

1. User-centered, not technology-centered — needs first, then solutions.
2. Obvious over documented — if instructions are required, the design failed.
3. Group related elements by proximity; frequent actions prominent, infrequent in secondary surfaces.
4. Smart defaults; flexible input; prefer bounded options over open text.
5. Loading feedback within ~1s; skeletons for content load; empty states offer alternatives.
6. Must-haves first; optimize the critical path when needs conflict.

## Navigation patterns (conditional — no universal default)

| Pattern | When to consider | Caution |
|---------|------------------|---------|
| Bottom tab / nav bar | 3–5 top-level destinations, touch primary | Max ~5 items; label selected |
| Top tabs | Subsections within a screen | Reachability on large screens |
| Navigation drawer / rail | Many peer sections, infrequent switching | Hides destinations; prefer bar/rail when ≤5 primary |
| Sidebar / global nav (web) | Desktop breakpoints, many sections | Collapse on narrow viewports |
| No global nav | Single-task or embedded flow | Ensure exit path |

**Decision procedure:** when ambiguous → competitor inventory + Tier B docs → REVIEW BLOCK before locking the flow's pattern. Match the existing product's established navigation from `figma-map.md` / `component-inventory.md` first.

## Responsive approaches

| Approach | When | Check |
|----------|------|-------|
| Responsive | Single codebase, fluid layouts | Media/container queries |
| Adaptive | Distinct layouts per breakpoint class | Document breakpoint set from the profile |
| Hybrid | Content pages fluid; critical flows adapted | Note per `[flowSlug]` |

Breakpoint sets and window-size classes come from the relevant platform row's conventions in `platform-profile.md`; used by `design-flow-responsive`.

## Enforceable checks

1. Document the chosen nav pattern per flow with rationale + `Evidence:`.
2. Deviations from the platform baseline require explicit justification.
3. RTL: mirror directional elements when the locale set requires.
4. Before hi-fi: clear forward path on every screen; targets meet the in-scope bar; smart defaults; errors guide recovery; loading uses skeletons; grouping matches the conceptual model.
