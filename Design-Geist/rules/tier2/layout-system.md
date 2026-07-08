# Layout system — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. The layout contract a flow obeys: screen zones, spacing rhythm, section separation, and default placement. On a brownfield product the layout system is **adopted** from the existing Figma file + code, not invented — record it in `Design/design-system/` and reconcile deltas.

**Applies to:** `design-flow-wireframes`, `design-flow-mockups`, `design-flow-hifi-spec`, `design-flow-responsive`. Composes with `rules/tier2/screen-composition.md`, `rules/tier2/component-registry.md`, `sync/FIGMA-SYNC.md`.

**Inputs:** `sync/figma-map.md`, `Design/design-system/tokens.md`, `sync/platform-profile.md` (per-platform viewports/breakpoints).

## A. App shell (adopt what exists)

Read the existing navigation model from the adopted Figma file and code. Record:

| Field | Content |
|-------|---------|
| Primary nav pattern | `tabs` \| `drawer` \| `rail` \| `sidebar` \| `stack` \| `none` (as observed) |
| Evidence | `Evidence: figma — [node]` / `Evidence: codebase — [path]` |
| Top bar / header | present / hidden — height + surface token |
| Bottom / global nav | present / hidden — item count, label rules |
| Safe-area handling | per in-scope platform row |
| Content max width | token or px + breakpoint class (web rows) |

A new global nav pattern for one flow is a trade-off → BLOCK; reconcile against the adopted shell first.

## B. Screen zone model

Typical vertical stack: `statusSafeArea → header → scrollContent → stickyFooter → navChrome`. Bind each zone to the product's semantic surface tokens (`surface/*`) from `tokens.md`. Maps to placement modes in `rules/tier2/screen-composition.md`.

## C. Spacing rhythm

All layout spacing uses tokens from the adopted `tokens.md` — **no ad-hoc px** in specs; Figma construction binds Dimension variables only.

| Role | Resolves to | Used for |
|------|-------------|----------|
| Page gutter | one spacing token | screen horizontal inset |
| Section gap | one spacing token | between major blocks, flow shelves |
| List item padding | one spacing token | row vertical padding |
| Inline gap | one spacing token | icon + label, toolbar items |
| Component grid gap | one spacing token | variant grids, horizontal toolbars |

Document the role→token mapping in `Design/design-system/`. Reuse the product's existing scale; flag any missing token as a `productPending` need.

## D. Section separation patterns

Full-bleed, inset (Page gutter), section gap, and shelf gap — never manual Y nudging. Parent shelves: vertical auto-layout, `clipsContent: false`, padding ≥ Section gap token.

## E. Screen class → default placement

| Screen class | Default placement | Zone emphasis |
|--------------|-------------------|---------------|
| list / feed | fill | header + scrollContent |
| detail | fill | scrollContent |
| form | fill | scrollContent + stickyFooter |
| empty / loading | center | scrollContent |
| modal / sheet | sheet | stickyFooter optional |
| chrome-only | top or bottom | navChrome or header |

Placement enum used by composition plans and the registry: `fill | center | top | bottom | sheet`.

## F. Platform matrix (from the profile)

For each in-scope UI platform row, record its viewport/frame reference and shell variant from `platform-profile.md`. Deviations from the platform baseline require `Evidence:` + REVIEW note.

## Consistency check

BLOCKED when: spacing uses ad-hoc px instead of adopted tokens; a flow contradicts the adopted shell without a documented, approved override; or a required token is missing without a `productPending` entry.
