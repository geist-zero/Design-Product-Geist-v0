# Design work requirements — design before build (Geist-v0)

> Tier 2 — load when a skill cites it. The `Design — [slug]` Jira Story **precedes and gates** engineering implementation for a Feature Epic. Default behavior, not optional. Companions: `rules/tier2/platform-profile.md`, `rules/tier2/engineering-requirements.md`.

**When this applies:** `product-feature-write-spec`, `product-feature-sync-jira`, `product-refresh-design-handoff`, `update-with`.

## Figma fidelity expectation

Design deliverables follow incremental fidelity bands (wireframe → optional mockup → hi-fi) per `Design-Geist/sync/FIGMA-SYNC.md`, built in the **adopted** Figma file. Tokens and components propagate to screens via instances and variant properties — not one-shot exports. Reference in the spec's `## Design scope` when Figma is in scope.

## Core rule — design before build

1. Every feature with UI has a **`Design — [slug]`** Story before its engineering platform Stories.
2. Each in-scope `engineering` platform Story (from `platform-profile.md`) lists the `Design — [slug]` Story in `Blocked by` until the design handoff is Done.
3. Engineering Stories move out of blocked only at the Product close step (`product-refresh-design-handoff`), when the Design Story is Done with a resolving Figma design-link in the ledger.
4. A `DevOps — [slug]` Story (when the product uses one) may parallel Design.

## `feature-spec.md` — Design scope template

```markdown
## Design scope

### Deliverables (per in-scope UI platform)
| Deliverable | Required when | Notes |
|-------------|---------------|-------|
| Flow wireframes | UI in scope | reuse adopted layout + components |
| Hi-fi spec | UI in scope | adopted components; new needs → productPending (G26) |
| Responsive specs | a resizable/web platform row in scope | breakpoints from platform-profile |
| Accessibility target | a11y target set | per-platform touch-target bar from the profile |
| Handoff package | before build | screen inventory, states, tokens, links |

### Reuse
- Existing components/patterns to reuse (from component-inventory.md)
- New components needed → design registry `productPending`

### Design open questions
- [ ] … (each becomes a design task or an explicit ASSUMPTION)
```

## Consistency check — design lens

1. `## Design scope` matches the `Design — [slug]` Story and the flow's deliverables.
2. Every engineering Story with UI impact has a valid `Blocked by` design dependency.
3. Design deliverables cover all in-scope UI platforms from the profile.
4. Reusable UI is flagged for adopted-component instancing (`rules/tier2/figma-component-architecture.md`).
