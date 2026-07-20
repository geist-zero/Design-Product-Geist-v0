# Jira structure — discovery + obey

> Tier 2 — cited by `adapt-connect-sources`, `adapt-recon-product`, `product-feature-bind`, `product-feature-sync-jira`. Companion: `sync/JIRA-SYNC.md`, `sync/jira-map.md`.

## Discover (read-only, at ADAPT)

1. Resolve the project and issue-type hierarchy (`getCreateIssueMeta`).
2. List all fields; resolve the **Epic Link** (or native `parent`) and **story points** field IDs via `diagnose-fields` / `getFields`. Record IDs in `jira-map.md` and the ledger — never hard-code `customfield_*`.
3. Sample transitions (`getTransitions`) to learn the workflow; record status names + allowed transitions.
4. Capture labels/components, boards, and the observed naming conventions.

## Obey (during Feature Epic writes)

- Create issues with the discovered types and required fields (`getCreateIssueMeta` tells you what is required).
- Change status only via discovered transitions — never write the status field directly.
- Link stories to the epic via the discovered Epic Link/parent.
- Use `link-issues` with a discovered link type for "blocked by".
- Keep spec text in Confluence; put a remote link on the issue.
- Never touch issues outside the current epic's scope.

## Quality findings → Jira timing (G9)

When optional quality skills (`design-heuristic-review`, `design-a11y-audit`) produce disposition rows with class `roadmap-schedule` or `eng-verify` (see `Design-Geist/rules/tier2/findings-disposition-and-dependency-reopen.md`):

1. Prefer **linking** existing eng Stories under the epic — use a discovered link type for **Blocked by** / Dependencies (`link-issues`). Do **not** create a new issue per finding.
2. Put finding IDs + Surfaces in the Story description/Summary only when needed for traceability; the quality md under `Design/flows/[flowSlug]/quality/` remains the disposition SSOT.
3. `counsel-legal` rows may keep eng Stories blocked until counsel clears — do not weaken Design disclaimer surfaces to clear the finding.
4. Never hard-code `customfield_*`; never spam a board column for Phase-C-style quality rows.

## BLOCK conditions (geist-02)

- Required field (Epic Link/parent) unresolved → BLOCK.
- Ambiguous status mapping → BLOCK.
- A naming/structure choice with two valid options → BLOCK, ask the operator.
