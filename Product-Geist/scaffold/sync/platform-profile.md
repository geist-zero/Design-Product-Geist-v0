# Platform profile — [product-name]

> STATUS: DRAFT — awaiting operator confirmation. Derived by `adapt-recon-product` from `code-structure.md`; locked by `adapt-materialize-product`. The single source of truth for **which platforms exist** and **how each behaves**. There is no fixed technology list — every row comes only from what this product actually ships (mobile, web, hybrid, native, backend, CLI, service, etc.).

## Platforms (discovered)

One row per delivery platform found in the code repo. `key` is a stable slug reused in Jira story names, ledger rows, and every quality skill. Add a row before anything references a new platform.

| key | Stack / tech | In scope | Role | Jira label/component | Notes |
|-----|--------------|----------|------|----------------------|-------|
| `[e.g. ios]` | `[e.g. Swift / SwiftUI]` | yes / no / TBD | engineering | `[label]` | `[native iOS app]` |
| `[e.g. android]` | `[e.g. Kotlin / Compose]` | yes / no / TBD | engineering | `[label]` | `[native Android]` |
| `[e.g. web]` | `[e.g. React / Next.js]` | yes / no / TBD | engineering | `[label]` | `[responsive web]` |
| `[e.g. backend]` | `[e.g. Python / FastAPI]` | yes / no / TBD | engineering | `[label]` | `[API / services]` |

**Roles:**
- `design` — always present as a workstream (the `Design — [slug]` Jira Story); upstream blocker for engineering rows.
- `engineering` — each shippable platform above.
- `devops` — optional; include when any engineering platform ships and the project tracks it.

## Delivery conventions (per platform — fill only what applies)

Drives the quality / cross-cutting skills. UI-less platforms (e.g. backend) leave UI columns `n/a`.

| key | Touch-target norm | Viewport / breakpoints | Asset formats + densities | Motion norm |
|-----|-------------------|------------------------|---------------------------|-------------|
| `[ios]` | `[Apple HIG 44×44 pt]` | `[iPhone logical classes]` | `[@1x/@2x/@3x PNG/PDF]` | `[HIG easing]` |
| `[android]` | `[Material 48×48 dp]` | `[dp buckets]` | `[mdpi…xxxhdpi, vector]` | `[M3 motion]` |
| `[web]` | `[WCAG 24×24 px AA]` | `[mobile / tablet / desktop px]` | `[SVG, 1x/2x raster]` | `[prefers-reduced-motion]` |
| `[backend]` | n/a | n/a | n/a | n/a |

## Jira story generation

For each Feature Epic: one `Design — [slug]` Story **+** one Story per in-scope `engineering` row (named per `sync/jira-map.md`) **+** optional `DevOps — [slug]`. Engineering rows are **blocked by** the Design row. No platform appears in a spec, story, or quality artifact unless it is an in-scope row here.

## Feasibility default

**None.** Geist-v0 assumes no stack. Feasibility is always assessed against the actual per-platform stack recorded above. If the operator introduces a platform mid-journey, add its row here first — an unrecorded platform is a BLOCK (geist-02).
