# Design-Geist (Geist-v0) — index

Design pipeline for the **brownfield / Jira** variant. Defines *how the next feature looks and behaves* inside the product's **existing Figma file** and design system, with status tracked in **Jira**.

| Surface | Path |
|---------|------|
| Operator guide | [`OPERATOR-GUIDE.md`](OPERATOR-GUIDE.md) |
| Always-on rules | [`rules/tier1/`](rules/tier1/) (incl. local-sketch-first + etiquette) |
| Conditional rules | [`rules/tier2/`](rules/tier2/) |
| Skills | [`skills/`](skills/) |
| Figma sync contract | [`sync/FIGMA-SYNC.md`](sync/FIGMA-SYNC.md) |
| Cross-source contract | [`../sync/SOURCE-SYNC.md`](../sync/SOURCE-SYNC.md) |
| Runtime templates | [`scaffold/`](scaffold/) |
| Deploy script | [`scripts/deploy-to-cursor.sh`](scripts/deploy-to-cursor.sh) |

## Skills

**Adaptation (Journey ADAPT):**
- `adapt-recon-design` — extract tokens/components from the existing Figma file + code (gated)
- `adapt-adopt-figma-existing` — record the existing Figma file as design source of truth; build the component registry from what exists

**Feature Epic (Journey FEATURE EPIC):**
- `design-refresh-tasks` (F7a) · `design-feature-intake` (F7b) · `design-flow-bind` · `design-flow-sketches` (G25) · `design-flow-wireframes` · `design-flow-mockups` (optional) · `design-flow-hifi-spec` (+ full motion `interaction-spec`) · `design-flow-responsive` (conditional) · `design-flow-handoff`

**Cross-cutting quality (optional, operator-invoked before close):**
- `design-heuristic-review` · `design-a11y-audit` · `design-prototype-link` · `design-engineering-handoff` · `design-asset-export` · `design-sync-push` (gated write-back)

Design never opens or closes a workflow — after `design-flow-handoff`, control returns to Product for close (G-Nav). Platform-specific behavior comes only from `sync/platform-profile.md`.
