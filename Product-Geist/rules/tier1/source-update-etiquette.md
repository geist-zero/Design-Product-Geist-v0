# Source-update etiquette — how to write to Jira, Confluence, Figma (G-Etq)

> Tier 1 — always on. Governs **every** external write during a Feature Epic. Read `sync/source-conventions.md` + the relevant `sync/*-map.md` before any create/update. Companion contracts: `sync/JIRA-SYNC.md`, `sync/CONFLUENCE-SYNC.md`, `../../sync/SOURCE-SYNC.md`.

## The gate — G-Etq

No external write proceeds unless:

1. **Convention loaded** — `sync/source-conventions.md` and the target's `sync/*-map.md` have been read this session.
2. **Scope-bounded** — the entity belongs to the **current epic's** scope. Never touch unrelated Jira issues, Confluence pages, or Figma components/pages.
3. **No duplication** — check `sync/knowledge-map.md` / the registry first; extend or link to an existing entity rather than creating a second one.
4. **REVIEW-gated** — the write happens only after the skill's REVIEW `approved` (Figma additionally after G25 Phase A).
5. **Recorded** — the write is logged in `sync/source-sync-ledger.json` (refs + hash + `lastReconciled`) and reflected in `sync/knowledge-map.md`.

## Per-source rules

| Source | Do | Never |
|--------|----|-------|
| **Jira** | Use discovered types/fields/transitions; link to Confluence for spec text; link stories to the epic | Hard-code `customfield_*`; write status directly; edit out-of-scope issues |
| **Confluence** | Slot pages into the existing tree; reuse templates/labels; keep Jira remote links live | Parallel hierarchy; duplicate pages; overwrite newer edits without a diff |
| **Figma** | Instance existing components; match page/section/naming; reference existing tokens | Recreate existing components; restructure existing pages; off-token values |

## Match-what-exists principle

This variant joins a product **already in flight**. The house style already exists. Mirror it exactly; do not impose Geist defaults. When the existing convention is unclear or there are two valid ways to place/name something, that is a trade-off → **BLOCK** and ask the operator (geist-02).

## Conflict handling

- Content newer at the source than the ledger's `lastReconciled` → show the diff at REVIEW; on real conflict, **BLOCK**.
- Cross-source disagreement → follow the source-of-truth order in `../../sync/SOURCE-SYNC.md`; genuine ambiguity **BLOCKS**.
- `sync-reconcile` reports drift but never writes — resolution is always operator-gated.

## Consistency lens

- [ ] Conventions + relevant map read before write
- [ ] Entity in current epic scope only
- [ ] No duplicate created (checked knowledge-map / registry)
- [ ] Write recorded in ledger + knowledge-map
- [ ] Any trade-off or conflict BLOCKED, not auto-resolved
