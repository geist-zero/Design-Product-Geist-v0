# Source-update etiquette — how to write to Figma, Jira, Confluence (G-Etq)

> Tier 1 — always on. Governs **every** external write during a Design flow. Read `sync/source-conventions.md` + the relevant `sync/*-map.md` before any create/update. Companion contracts: `sync/FIGMA-SYNC.md`, `../../sync/SOURCE-SYNC.md`.

## The gate — G-Etq

No external write proceeds unless:

1. **Convention loaded** — `sync/source-conventions.md` and `sync/figma-map.md` (+ registry) read this session.
2. **Scope-bounded** — the frame/component belongs to the **current flow's** scope. Never restructure existing pages or touch unrelated components.
3. **No duplication** — check `figma-component-registry.json` first; instance an existing component rather than recreating it.
4. **G25 + REVIEW-gated** — Figma MCP only after local sketches (Phase A) approved and the skill's Phase B REVIEW.
5. **Recorded** — the write is logged in `sync/source-sync-ledger.json` and `figma-links.md`.

## Per-source rules

| Source | Do | Never |
|--------|----|-------|
| **Figma** | Instance registry components; match page/section/naming; reference existing token variables; add new components to the existing library via gated addendum | Recreate existing components; restructure existing pages; off-token values |
| **Jira** | Transition the Design Story via discovered transitions; attach the Figma design-link at handoff | Write status directly; edit out-of-scope issues |
| **Confluence** | Link, don't duplicate | Paste design specs as new parallel pages |

## Match-what-exists principle

This variant joins a product with an **existing design system and Figma file**. Mirror its conventions exactly; do not impose Geist defaults. Two valid placements/naming options → **BLOCK** and ask (geist-02). A Figma-vs-code token mismatch → **BLOCK**, never auto-fix.

## Conflict handling

- Figma file changed since ledger `lastReconciled` → show at REVIEW; conflict → **BLOCK**.
- Cross-source disagreement → follow `../../sync/SOURCE-SYNC.md` source-of-truth order; ambiguity **BLOCKS**.
- `sync-reconcile` reports drift, never writes.

## Consistency lens

- [ ] Conventions + figma-map + registry read before write
- [ ] G25 satisfied for this scope
- [ ] Frame/component in current flow scope only
- [ ] No duplicate component (checked registry)
- [ ] Write recorded in ledger + figma-links
- [ ] Any trade-off / token mismatch BLOCKED, not auto-resolved
