# Platform profile — discovery + obey (technology-agnostic)

> Tier 2 — the variant's replacement for a fixed platform enum and any default stack. Cited by `adapt-recon-product`, `adapt-materialize-product`, `product-feature-bind`, `product-feature-write-spec`, `product-feature-sync-jira`, `product-refresh-design-handoff`, and (Design) `design-refresh-tasks`, `design-flow-handoff`, plus every quality/cross-cutting skill. Companion: `sync/platform-profile.md`.

## Principle

Geist-v0 has **no static technology structure**. The set of platforms — and every platform-specific convention (touch targets, breakpoints, asset densities, motion) — comes only from `sync/platform-profile.md`, which is discovered from the code repo at ADAPT and confirmed by the operator. Never assume `Web` / `Mobile` / `Backend`; never default to any stack (no KMP/Compose or other default). A product may be mobile, web, hybrid, native, backend-only, multi-platform, or anything else — the profile records what is actually there.

## Discover (read-only, at ADAPT)

1. From `code-structure.md`, identify each shippable platform (app targets, service boundaries, web front-ends, CLIs) and its stack.
2. Draft one row per platform in `platform-profile.md` with `role`, Jira label/component, and delivery conventions.
3. List every platform inference in `assumptions.md` for operator confirmation.

## Obey (during a Feature Epic)

- **Platform tasks** in `feature-spec.md` = the in-scope `engineering` rows + a `design` row (+ `devops` when applicable). Nothing else.
- **Jira stories** = one per platform task, named per `jira-map.md`; engineering rows `blocked by` the Design row.
- **Quality skills** read per-platform conventions from the profile: a11y touch targets, responsive breakpoints, asset densities/formats, motion norms.
- A platform not present in the profile must be **added there first** (operator-confirmed) before any story, spec, or quality artifact references it.

## BLOCK conditions (geist-02)

- A feature references a platform with no profile row → BLOCK; add + confirm the row.
- Two valid stack/convention interpretations → BLOCK; ask the operator.
- Contradiction between `platform-profile.md` and `code-structure.md` → BLOCK.
