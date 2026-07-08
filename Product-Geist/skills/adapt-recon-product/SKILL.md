---
name: adapt-recon-product
description: >-
  Journey ADAPT step A2. Reconstruct product knowledge from the existing Jira
  project, Confluence space, and code repo. Drafts existing-features, product-context,
  code-structure, jira-map, confluence-map + an assumptions ledger, then STOPS for operator confirmation.
---

# adapt-recon-product

**ADAPT step A2.** The reconnaissance heart of the variant. Shared: `rules/tier1/11-artifact-chain-and-consistency.md`, `rules/tier2/jira-structure.md`, `rules/tier2/confluence-structure.md`, `rules/tier2/code-recon.md`, `rules/tier2/platform-profile.md`, `rules/tier2/knowledge-base.md`.

**Gate:** `stages.adapt.connectSources.approved == true`.

**Principle:** brownfield extraction is a **starter baseline, not authority** (geist-01/geist-02). Everything drafted here is an *assumption* until the operator confirms it at REVIEW. Never write to any external source in this skill.

## Steps

1. **Read Jira** (JQL, read-only): all epics (done + in-flight + backlog), a representative sample of stories/tasks per epic, statuses, labels/components, boards/sprints. Summarize hierarchy and conventions.
2. **Read Confluence** (read-only): walk the space page tree; identify spec/decision templates, labels, and where feature docs live.
3. **Investigate the code repo**: map top-level structure, tech stack, module/package boundaries, where features live, and established naming/patterns. Use read tools per `rules/tier2/code-recon.md`. Where the repo contradicts Jira/Confluence, note it as an assumption to confirm — do not silently pick one.
4. **Draft the knowledge docs** (all clearly marked `STATUS: DRAFT — awaiting operator confirmation`):
   - `Product/existing-features.md` — shipped feature inventory (Jira done epics + code + Confluence), each with status, owning modules, and Jira/Confluence/Figma refs; sorted by area.
   - `Product/product-context.md` — overview, goals, domain glossary, personas/segments.
   - `Product/code-structure.md` — repo map, stack, module boundaries, patterns.
   - `sync/platform-profile.md` — one row per delivery platform found in the repo (mobile/web/hybrid/native/backend/etc.), its stack, role, Jira label, and per-platform delivery conventions. **No fixed enum, no default stack** (per `rules/tier2/platform-profile.md`). This is what makes the variant technology-agnostic.
   - `sync/jira-map.md` — complete the schema draft from A1 with hierarchy, statuses+transitions, fields, labels/components, boards, and naming conventions.
   - `sync/confluence-map.md` — space/page tree, templates, labels, naming.
5. **Write `Product/assumptions.md`** — a numbered list of every inference the operator must confirm or correct (e.g. "Assumed epics labelled `feat-*` are user-facing features", "Assumed `theme/` holds design tokens", "Assumed the shippable platforms are `ios` + `web` with the stacks in `platform-profile.md`"). This is the alignment surface.
6. Populate ledger `entities[]` with discovered epics/specs/modules (`driftStatus: new`, refs filled). Do not set source-of-truth conflicts — record and flag.

---

## Artifact chain review

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Confirm the five drafts + `assumptions.md` are internally consistent (feature inventory ↔ jira-map ↔ code-structure). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

Cross-check: does every "shipped feature" trace to a Jira epic AND a code module? Contradictions between sources → list in `assumptions.md` as a **BLOCK item** (geist-02), never auto-resolved.

---

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply. **This is the primary operator-alignment gate.**

### What to review
- [ ] `Product/existing-features.md` — is the shipped feature inventory accurate?
- [ ] `Product/product-context.md` — goals, glossary, personas correct?
- [ ] `Product/code-structure.md` — repo map + module boundaries correct?
- [ ] `sync/platform-profile.md` — are the discovered platforms, stacks, and per-platform conventions correct? (drives all platform-specific behavior)
- [ ] `sync/jira-map.md` + `sync/confluence-map.md` — do the maps match reality?
- [ ] `Product/assumptions.md` — **confirm or correct each numbered assumption**
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (read-only recon)

### How to respond
- `approved` — all assumptions confirmed; continue (auto-runs `adapt-recon-design`)
- `revised: [corrections]` — apply operator corrections to the drafts + assumptions, re-present REVIEW
- `blocked: [reason]` — halt (e.g. source access incomplete)

### After approval
- Mark each doc `STATUS: CONFIRMED`; `stages.adapt.reconProduct = { done: true, approved: true }`
- **Next skill:** `adapt-recon-design` (Design-Geist) — extract the existing Figma + code design system
- **Docs:** [`sync/JIRA-SYNC.md`](../../sync/JIRA-SYNC.md) · [`sync/CONFLUENCE-SYNC.md`](../../sync/CONFLUENCE-SYNC.md)

### Where you are
- Journey: ADAPT
- Step: A2 · Product: `[product-slug]`

### Optional paths
- `decompose: [area] — [reason]` — when one product area is too large to recon in one pass, scope an inner recon per `rules/tier1/15-workflow-navigation.md`.
