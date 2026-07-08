# Local sketch-first — md alignment before Figma (G25, Geist-v0)

> Tier 1 — always on. **Gate G25:** no Figma MCP until local markdown sketches are REVIEW-approved for that scope. Companion: `sync/FIGMA-SYNC.md`.

## Purpose

Align with the operator on cheap, reviewable **local md** before touching the existing Figma file. In this variant, sketches also declare exactly which **adopted** components each screen reuses and which are **missing** — so Figma work never invents or duplicates.

## Sketch formats

ASCII box layouts · mermaid screen/flow diagrams · bullet hierarchy · state callouts (empty/loading/error).

## Folders

| Scope | Path |
|-------|------|
| Per flow | `Design/flows/[flowSlug]/sketches/` |

## Mandatory sketch skill

| Skill | When | Outputs | Sets |
|-------|------|---------|------|
| `design-flow-sketches` | after `design-flow-bind`, before wireframes | `sketches/*`, `component-gap.md` (adopted vs pending), `flow-overview.md`, `figma-page-plan.md` (existing pages) | `stages.flows.[slug].sketches.approved` |

## Two-phase REVIEW (Figma-touching skills)

### Phase A — local only (no Figma MCP)
1. Write/update local md.
2. Emit `LOCAL SKETCH: ready`; REVIEW (md paths only).
3. On `approved`: set `*.localApproved = true`.

### Phase B — Figma (after Phase A approved)
1. Verify G25 (sketch gate + band `localApproved`), G-Etq, and for hi-fi G26.
2. Load `/figma-use`; run MCP per `sync/FIGMA-SYNC.md` — instance adopted components inside existing pages.
3. On `approved`: set `*.approved = true`; update `figma-links.md` + ledger.

**Never** run Phase A and Phase B in the same REVIEW unless the operator explicitly requests combined approval.

## State keys

```json
"flows": {
  "[slug]": {
    "bind": { "approved": false },
    "sketches": { "done": false, "approved": false },
    "wireframes": { "done": false, "localApproved": false, "approved": false },
    "hifi": { "done": false, "localApproved": false, "approved": false },
    "handoff": { "done": false, "approved": false }
  }
}
```

## Exceptions

- `adapt-adopt-figma-existing` — structural adoption only; no screen content (like the root fork exception).
- `adapt-recon-design` — read-only Figma; no writes.
