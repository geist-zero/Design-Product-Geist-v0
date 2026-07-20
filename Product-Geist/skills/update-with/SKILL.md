---
name: update-with
description: >-
  Revise completed artifacts across BOTH Product and Design using operator feedback.
  Cascades from the earliest affected artifact top-to-bottom and cross-domain
  (Product -> Design -> Figma), reconciling Jira/Confluence via gated push. Use when the
  operator mentions update-with, asks to update with, or wants to fix something wrong or
  missing in prior pipeline outputs.
---

# update-with

**One cross-domain revision skill.** Hosted in Product-Geist; operates on Product and Design artifacts. Whichever domain it is invoked from, it detects the earliest affected artifact across **both** chains and cascades recursively — Product artifacts, Design artifacts, then Jira/Confluence/Figma via the gated push skills — until consistency is `CLEAR`.

**Artifact paths:** `rules/tier1/12-artifact-paths.md` (Product) and `Design-Geist/rules/tier1/12-artifact-paths.md` (Design). Log to the touched domain's `sessions/*/accumulated-knowledge.md`.

**Shared:** `rules/tier1/10-session-and-gates.md`, `Design-Geist/rules/tier1/10-session-and-gates.md`, `rules/tier1/source-update-etiquette.md`, `rules/tier2/platform-profile.md`, `rules/tier2/engineering-requirements.md`, `rules/tier2/design-work-requirements.md`, `rules/tier2/jira-structure.md` (§ Quality findings → Jira timing), `Design-Geist/rules/tier2/findings-disposition-and-dependency-reopen.md` (**G9**), `../../sync/SOURCE-SYNC.md`. Figma: `Design-Geist/sync/FIGMA-SYNC.md`.

## Lifecycle boundary

| Valid | Invalid |
|-------|---------|
| Completed artifact(s) under `Product/`, `Product/features/[slug]/`, `Design/`, or `Design/flows/[slug]/` | In-progress step (use that skill's REVIEW "Revise") |
| Operator feedback on wrong/missing content | Starting a new session (use `product-feature-bind` / `design-feature-intake`) |

## Scopes

| Scope | Root(s) | Session state |
|-------|---------|---------------|
| `product` | `Product/` (incl. `sync/` knowledge base) | `sessions/product/[session]/` |
| `feature` | `Product/features/[slug]/` | parent `sessions/product/` + `feature-state.json` |
| `design-flow` | `Design/` or `Design/flows/[slug]/` | `sessions/design/[session]/` |
| `feature-linked` | `Product/features/[slug]/` + `Design/flows/[slug]/` | both |

Resolve `[flowSlug]` from `[epic-slug]` via design `pipeline-state.json` → `featureIntake` when they differ.

## Phase 1 — Resolve scope and load context

1. Resolve product/design sessions per the `10-session-and-gates.md` rules.
2. Detect scope from the target the operator names; a change may be `feature-linked` (handle Product first, then Design).
3. Read the relevant state + all **existing** artifacts in chain order. Load the platform profile and the tier2 rules above when platform/spec/roadmap scope is affected.

**Fail** if no artifacts exist — direct the operator to the appropriate pipeline step.

## Phase 2 — Capture update request

If details were given, parse target + change + source. Otherwise output and WAIT:

```
What would you like to update?
1. Scope: product / feature / design-flow / feature-linked?
2. Target: which artifact or topic? (e.g. "feature-spec.md", "platform scope", "tokens", "a component", "wireframes")
3. Feedback source: operator decision, stakeholder review, new research, heuristic/a11y finding (G9 disposition ID)?
4. Change: what specifically needs to change?
```

Map the target to the **earliest** artifact in the dependency chain that must change. When platform scope changes, cascade `sync/platform-profile.md` (add/confirm row) → `feature-spec.md` `## Platform tasks` → Jira stories.

**G9 quality-finding scope:** when feedback cites heuristic/a11y disposition rows, reopen **all** named flows/surfaces in the disposition (not a single slug). Do **not** start `product-feature-bind` solely to remediate quality findings.

## Phase 3 — Impact analysis (WAIT)

1. Identify the source artifact + its domain.
2. List all **existing** downstream artifacts to reconcile, in both domains when `feature-linked`.
3. Flag product-level changes that may affect `features/*/` — do not auto-edit; note follow-up.
4. Flag Jira/Confluence rows (via `sync-push`) and Figma cascade (container → symbol → variants → screens) when touched.
5. Estimate re-work: light (1–2) · moderate (3–5) · significant (6+ or token/platform-level).

```
━━━ Impact Analysis ━━━
Scope:           [product | feature | design-flow | feature-linked]
Source change:   [artifact]
Feedback source: [source]
Downstream to reconcile:
  - [artifact] — [reason]
Cross-source (gated):
  - Jira/Confluence — [rows/pages] via sync-push / design-sync-push
  - Figma — [pages/frames] per Design-Geist/sync/FIGMA-SYNC.md
Estimated re-work: [light | moderate | significant]
Proceed? (yes / modify scope / cancel)
```

**WAIT** for confirmation. Do not write until confirmed.

## Phase 4 — Execute cascade (recursive, cross-domain)

1. **Compact-edit** the source artifact only (no full-file rewrite for small changes).
2. Walk downstream artifacts in dependency order: aligned → no change; misaligned with a clear fix → compact-edit; misaligned trade-off → stop and resolve with the operator (geist-02).
3. **Recurse** if an edit introduces a new earliest-affected point or crosses domains. `feature-linked` runs Product chain first, then Design.
4. **Platform scope:** an added platform must first be a confirmed row in `platform-profile.md`; then cascade spec + Jira stories (`rules/tier2/platform-profile.md`).
5. **Design post scopes** (apply the matching row):

| Change type | Action |
|-------------|--------|
| **Token / color / typography** | Update `Design/design-system/tokens.md`; reconcile against the adopted Figma variables; a genuine baseline mismatch → BLOCK (geist-02) |
| **Component** | Update the entry + registry; adopted vs `productPending` per `rules/tier2/component-registry.md`; propagate to flow instances |
| **Screens / flow** | Re-open the earliest affected `stages.flows.[slug].*` step |

6. **Figma revisions:** re-classify per `Design-Geist/sync/FIGMA-SYNC.md`; cascade container → symbol → variants → screens from the earliest affected layer; G25 two-phase applies.
7. **Quality-finding reopen (G9):** critical/major heuristic or a11y findings with class `reopen-design` / `product-lock` reopen the earliest affected step(s); cascade across **every** `[flowSlug]` / surface named in disposition; clear or update `crossCutting.findingsQueue[]` statuses; for `roadmap-schedule` / `eng-verify` propose Jira Dependencies / Blocked by per `rules/tier2/jira-structure.md` (no issue spam).
8. Do not create new folders; append-only `accumulated-knowledge.md`.

## Figma review

Mandatory after any Figma MCP write, before REVIEW `approved` (G25 per `Design-Geist/rules/tier1/13-local-sketch-first.md`). Screenshot the touched frames; verify instances (not detached), token accuracy, no overlap/clipping, correct Light/Dark surfaces (`Design-Geist/rules/tier2/screen-composition.md`, `figma-component-architecture.md`). Log to `figma-links.md` + ledger.

## Artifact chain review / Consistency check

Per `rules/tier1/11-artifact-chain-and-consistency.md` (Product) and `Design-Geist/rules/tier1/11-artifact-chain-and-consistency.md` (Design). Auto-fix clear errors; BLOCK on trade-offs. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`. If `BLOCKED`, resolve and re-run from Phase 4.

## Present revision summary (before sync)

```
Scope: [scope]
Source: [Product|Design]/[path]
Summary: [what changed + what cascaded]
Artifacts updated:
  - [list]
Approve — persist + gated push to Jira/Confluence/Figma
Revise — [what to change]
```

STOP until the operator replies.

## Phase 5 — Sync (on approval only)

- **Jira/Confluence:** run `sync-push` (Product) and/or `design-sync-push` (Design) for the union of touched entities — all writes gated + convention-matching per `rules/tier1/source-update-etiquette.md`.
- **Figma:** ensure the cascade above is reconciled and recorded in the ledger.
- Keep existing `stages.*.approved` flags unchanged (except explicit quality/token reopen from Phase 4).
- Append to the touched domain's `accumulated-knowledge.md`.

## Guardrails

- Not for in-progress steps; never auto-execute (WAIT at impact analysis); compact-edit only; append-only knowledge; `feature-linked` = Product first.

## Completion report

### Next skill
- After G9 backfill: resume the **held** quality skill (`design-heuristic-review` / `design-a11y-audit` / `design-engineering-handoff`) when its `blocksForward` queue is cleared; otherwise `product-refresh-design-handoff` to close.
- Or run `sync-push` / `design-sync-push` if the operator deferred Phase 5. Reconcile drift anytime with `sync-reconcile`.

### Where you are
- Utility: update-with complete — artifacts cascaded under `[scope]` (G9 reopen when applicable).
- Docs: [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md) · [`OPERATOR-GUIDE.md`](../../OPERATOR-GUIDE.md) · [`Design-Geist/rules/tier2/findings-disposition-and-dependency-reopen.md`](../../../Design-Geist/rules/tier2/findings-disposition-and-dependency-reopen.md)

### Optional paths
- Per-feature `update-with` when a product-level change flags feature folders.
- `sync-reconcile` if a source diverged during revision.
