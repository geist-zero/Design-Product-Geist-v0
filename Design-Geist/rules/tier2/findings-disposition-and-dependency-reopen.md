# Findings disposition & dependency reopen (G9)

> Tier 2 — load from optional cross-cutting quality skills (`design-heuristic-review`, `design-a11y-audit`), `update-with` when quality findings reopen Design/Product, and any skill whose REVIEW surfaces **prior unfinished work** that **downstream work depends on**.

Companion gate: `rules/tier1/10-session-and-gates.md` § Gates **G9**.  
Product timing companion: `Product-Geist/rules/tier2/jira-structure.md` § Quality findings → Jira timing.  
Sync: `Product-Geist/sync/JIRA-SYNC.md`. Surfaces: `sync/platform-profile.md` + `Product/00-PRODUCT-BIND.md`.

## Purpose

When evaluation finds gaps in **already approved** Product or Design artifacts, the pipeline must:

1. **Classify** each critical/major finding (not only list it).
2. **Suggest** concrete artifact updates (`update-with`, Product locks, Jira Dependencies / Blocked by).
3. **Go back** and finish prerequisite work when a later skill or eng task **depends** on that fix — do not silently continue past the dependency.

G9 is the reopen cascade for Design flow steps. This rule adds the **disposition + forward-block** contract so optional quality skills and eng sequencing stay honest — across **every in-scope platform surface**, not a single frontend.

Quality skills in this variant are **operator-invoked** (never auto-chained). G9 still applies whenever they run.

## Surface coverage (mandatory)

Quality skills MUST:

1. Load in-scope surfaces from `sync/platform-profile.md` (In scope = yes) and `Product/00-PRODUCT-BIND.md` / feature spec platform scope (placeholders only in framework docs).
2. Walk **every** MVP flow with `handoff.approved` for those surfaces (or the active `[flowSlug]` when invoked per-flow — still tag Surface and do not ignore other in-scope UI platforms without an N/A note).
3. Emit a **Surface coverage** checklist in the quality artifact (surface × flows reviewed, or `N/A — no UI this epic` with reason).
4. Tag every finding and disposition row with **`Surface`**: use platform-profile `key` values (e.g. `ios`, `android`, `web`) or `shared` / `backend-contract` when appropriate.

**Anti-pattern:** Reviewing only one platform while other profile rows are in scope.

**Consistency:** `BLOCKED` if any in-scope UI surface has zero findings rows and no explicit N/A note.

## Severity → action floor

| Severity | Floor |
|----------|--------|
| **critical** (blocker) | Must dispose before a dependent quality skill, eng handoff, or Product close; Design reopen or Product/counsel hard gate as applicable |
| **major** | Must dispose (reopen, product-lock, Jira schedule, counsel, or explicit residual accept) |
| **minor / cosmetic** | May schedule or defer; must not invent Design reopen |

## Disposition classes

Every critical/major finding gets exactly one class:

| Class | When | Default next action |
|-------|------|---------------------|
| `reopen-design` | Fix requires changing approved Design artifacts / Figma (earliest flow step) | `update-with` → reopen earliest `stages.flows.[slug].*`; re-earn gates; then resume quality or Product close |
| `product-lock` | Fix requires Product decision or copy/spec change (not Design-only) | `update-with` on Product chain; then Design only if invalidated |
| `roadmap-schedule` | Fix is eng/ops timing — Design/Product truth already clear | Propose Jira Dependencies / Blocked by on eng Stories (see jira-structure); no Design reopen |
| `counsel-legal` | Fix needs external legal/counsel before ship claims | Gate eng publish / marketing; do not weaken disclaimer surfaces |
| `eng-verify` | Design/Product OK; implementation must prove behavior | Track in eng checklist / Jira Dependencies **by surface** |
| `defer-residual` | Operator accepts residual risk for this release | Record ID + reason in quality artifact + `accumulated-knowledge.md`; never for critical without explicit accept |

## Required artifact section

Quality skills write `## Findings disposition` in `Design/flows/[flowSlug]/quality/[heuristic-review|a11y-audit].md`:

| ID | Severity | Class | Surface | Earliest artifact / step | Blocks forward? | Suggested action | Status |
|----|----------|-------|---------|--------------------------|-----------------|------------------|--------|
| … | critical/major/… | `reopen-design` \| … | profile key / `shared` / … | e.g. `flows/[slug].hifi` or Jira Story key | yes → skill or eng milestone | `update-with` scope / Jira link | open \| done \| accepted-residual |

Also write `## Surface coverage` listing each in-scope UI surface and flows reviewed.

**Blocks forward?** = `yes` when a later pipeline skill or in-scope eng milestone **depends** on resolving the finding (e.g. eng handoff assumes correct IA; publish assumes legal copy).

## Pre-eng backfill gate

Before `design-engineering-handoff` REVIEW may `approved`:

| Class | Required state |
|-------|----------------|
| `reopen-design` / `product-lock` (critical or major) | `done` or `accepted-residual` (majors only) |
| `eng-verify` / `roadmap-schedule` | Listed in eng handoff **Quality findings — by surface** |
| `counsel-legal` | May remain `open`; must appear as **publish blockers** in eng handoff |

Open `product-lock` / `reopen-design` → eng handoff consistency **BLOCKED** until `update-with` clears them.

Product close (`product-refresh-design-handoff`) must not mark Design Done / unblock eng while open critical `blocksForward` Design/Product locks remain.

## Dependency reopen procedure

1. **Identify earliest affected artifact** in the Product or Design dependency chain (`rules/tier1/10-session-and-gates.md`).
2. **If Design:** run `update-with` with G9 reopen — set earliest affected `stages.flows.[slug].*.approved = false` (and local sketch approvals when fidelity band); cascade downstream **across every `[flowSlug]` / surface named in disposition**; re-run skills until gates re-earned.
3. **If Product:** cascade Product artifacts via `update-with` for all named feature folders.
4. **If schedule-only:** apply Jira timing per `Product-Geist/rules/tier2/jira-structure.md` § Quality findings → Jira timing (Blocked by / Dependencies). Do not create spam issues for every finding — quality md + state + targeted links are enough.
5. **Hold forward progress** while any finding with `Blocks forward? = yes` and `Status = open` remains — see Navigation.

## Navigation (hold vs continue)

| Situation | Primary next after quality REVIEW `approved` |
|-----------|-----------------------------------------------|
| No open `blocksForward` findings | Another optional quality skill, or `product-refresh-design-handoff` to close |
| Open `reopen-design` with blocksForward | **`update-with`** (backfill) — do **not** continue to eng handoff / Product close until queue is `done` or operator replies `approved — accept residual: [ids]` for majors only |
| Open `product-lock` / `counsel-legal` with blocksForward | **`update-with`** or counsel halt — **`design-engineering-handoff`** and Product close BLOCK while publish/eng-critical locks remain open |
| Open `roadmap-schedule` / `eng-verify` only | Quality / close may continue; disposition must still propose Jira timing in the REVIEW package |

Operator replies that clear backfill without Design reopen:

- `approved — schedule only` — allowed when disposition has **no** open `reopen-design` / hard `counsel-legal` blocks; agent proposes Jira Dependencies then continues.
- `approved — accept residual: [ids]` — majors only; log accept; clear those rows' blocksForward for navigation.
- `approved — backfill first` — force `update-with` even if schedule-only items exist.

Bare `approved` on a quality skill is **invalid** (treat as BLOCKED consistency) when any critical finding has `Status = open` and `Blocks forward? = yes`.

## State (optional queue)

Skills may mirror open blockers under design `pipeline-state.json`:

```json
"crossCutting": {
  "findingsQueue": [
    {
      "id": "H01",
      "source": "heuristic",
      "class": "reopen-design",
      "surface": "[platform-key]",
      "earliestStep": "flows.[slug].hifi",
      "blocksForward": ["design-a11y-audit", "design-engineering-handoff", "product-refresh-design-handoff"],
      "status": "open"
    }
  ]
}
```

When present, artifact chain review for a skill listed in `blocksForward` must fail CLEAR until those items are `done` or `accepted-residual`.

## Consistency lens checklist

- [ ] Surface coverage checklist present for every in-scope UI surface
- [ ] Critical/major findings each have a disposition class **and** Surface
- [ ] `reopen-design` items name earliest step and invoke `update-with` before dependent skills
- [ ] Product/counsel locks that block eng handoff are not marked cleared by Design-only edits
- [ ] Jira timing proposed when class is `roadmap-schedule` or `eng-verify` (group by surface when useful)
- [ ] Residual accepts logged; no silent drop of critical blockers
- [ ] Pre-eng backfill gate satisfied before eng handoff `approved`
- [ ] G-Nav still holds: after `design-flow-handoff`, Design does not start a new flow to "sneak" backfill — use `update-with` / re-earn within the affected flow, then return to optional quality or Product close

## Anti-patterns

- Listing findings with no disposition / no suggested artifact path
- Reviewing only one platform while other profile rows are in scope
- Continuing to eng handoff / Product close while Design reopen blockers remain open
- Approving eng handoff with open `product-lock` / `reopen-design`
- Creating Jira issue spam for every quality finding (use disposition + targeted Blocked by links)
- Weakening legal/disclaimer surfaces to clear a finding
- Running `product-feature-bind` solely to remediate quality findings (use `update-with`)
