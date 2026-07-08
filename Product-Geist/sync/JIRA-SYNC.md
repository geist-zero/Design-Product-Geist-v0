# Jira sync — Product-Geist (Geist-v0)

Single reference for Jira synchronization: local ↔ Jira field mapping, dynamic schema discovery, multi-system proof links, and conflict resolution. Cross-source ledger: [`../../sync/SOURCE-SYNC.md`](../../sync/SOURCE-SYNC.md). Docs backend: [`CONFLUENCE-SYNC.md`](CONFLUENCE-SYNC.md).

Used by `adapt-connect-sources`, `product-feature-bind`, `product-feature-sync-jira`, `product-refresh-design-handoff`, `sync-reconcile`, and (Design) `design-refresh-tasks` / `design-flow-handoff`.

**Jira is the source of truth for planning and status** (epics, stories, tasks, workflow state). Docs live in Confluence; design lives in Figma. Never store rich specs inside Jira issue descriptions — link to the Confluence page instead.

## Product resolution

1. Resolve `productPath` per `rules/tier1/10-session-and-gates.md`.
2. Read `Product/00-PRODUCT-BIND.md` → `jiraBaseUrl`, `jiraProjectKey`, `confluenceSpaceKey`.
3. Read `sync/jira-map.md` for the discovered schema (issue types, statuses, field IDs, conventions).

---

# Part 0 — Dynamic schema discovery (mandatory, run once at ADAPT)

Jira instances differ: **Epic Link is a custom field whose ID varies per instance**, statuses/transitions are project-configured, and issue-type hierarchy depends on the project scheme. Never hard-code `customfield_*`.

`adapt-connect-sources` discovers and records the schema into `sync/jira-map.md`:

| Discover | MCP tool (names vary by server) | Recorded in `jira-map.md` |
|----------|--------------------------------|---------------------------|
| Projects + keys | `getVisibleProjects` / search | `jiraProjectKey` |
| Issue types + hierarchy | `getCreateIssueMeta` / `get_create_metadata` | Epic / Story / Task / Sub-task levels |
| Fields (system + custom) | `getFields` / `get-fields` | field name → ID table |
| Epic Link / parent field | `diagnose-fields` for the Story type | `epicLinkFieldId` (or native `parent`) |
| Story points field | `getFields` filter | `storyPointsFieldId` |
| Workflow statuses + transitions | `getTransitions` on a sample issue | status list + allowed transitions |
| Labels / components | project config | naming conventions |
| Boards / sprints | agile board query | active board id, sprint field |

**Rule:** if a required field cannot be resolved (e.g. no Epic Link and no native parent), **BLOCK** and ask the operator — do not guess an ID.

Required OAuth scopes: `read:jira-work`, `write:jira-work` (classic scopes; bulk endpoints need them).

---

# Part 1 — Field mapping (local ↔ Jira)

## Epics

| Local file | Field | Jira |
|------------|-------|------|
| `features/[slug]/feature-brief.md` | Feature name | Epic **Summary** |
| `features/[slug]/feature-brief.md` | One-line goal | Epic Summary suffix / short description |
| `features/[slug]/feature-spec.md` | Spec (full) | **Confluence page** — linked from Epic via remote link (not pasted into description) |
| `features/[slug]/feature-state.json` | `links.jiraEpic` | Epic issue **key** (e.g. `PROJ-123`) |
| `features/[parent]/[child]/feature-brief.md` | Sub-feature name | child Epic or Story under parent (per discovered hierarchy) |

## Stories / tasks (from `feature-spec.md` → `## Platform tasks`)

| Local | Field | Jira |
|-------|-------|------|
| Platform task name | Summary | Story/Task Summary |
| Platform (a row in `sync/platform-profile.md`) | Label or component | per `jira-map.md` convention |
| Parent epic | Epic Link | `epicLinkFieldId` (or native `parent`) |
| Estimate | Story points | `storyPointsFieldId` (if present) |
| Status | Status | via `transition-issue`, never direct field write |
| Blocked by | Issue link (`is blocked by`) | `link-issues` with discovered link type |
| Design proof / Figma | remote link | Figma-for-Jira design link on the Story |

**Naming:** match the project's observed convention from `jira-map.md` (e.g. `Design — [slug]`, `[Area] [slug]`). Do not invent a new scheme — mirror what exists.

## Sync scopes (partial update)

| Scope | Jira updated |
|-------|--------------|
| `epic` | Epic row only |
| `stories` | Stories/tasks under one Epic |
| `status` | Transitions only (no field rewrites) |
| `all` | Epic + all in-scope stories |

---

# Part 2 — Multi-system proof links (Jira ↔ local ↔ Figma ↔ Confluence ↔ code)

Emit **`MULTI-SYSTEM SYNC: CLEAR | BLOCKED`** at loop REVIEW approval. The ledger [`../../sync/SOURCE-SYNC.md`](../../sync/SOURCE-SYNC.md) records every cross-reference.

| Entity | Local | Jira | Confluence | Figma |
|--------|-------|------|------------|-------|
| Feature epic | `features/[slug]/` | Epic key | spec page | flow pages |
| Design task | `flows/[slug]/handoff.md` | `Design — [slug]` Story Done | — | Hi-Fi frames (design-link) |
| Eng task | impl spec / PR | `[platform-key] — [slug]` Story (per `platform-profile.md`) | — | — |

## Rules

1. A Design Story is **Done** only when its Figma design-link resolves (Figma-for-Jira) or a local path is in the ledger.
2. Status changes go through `transition-issue` using transitions discovered in `jira-map.md` — never assume a status name.
3. Epic is **Done** only when all in-scope child stories are Done.
4. Rich content lives in Confluence; Jira holds the link. No pasted specs in descriptions.
5. Never modify Jira issues outside the current epic's scope (`rules/tier1/source-update-etiquette.md`).

---

# Part 3 — Conflict resolution order

When local and Jira diverge on the same entity.

| Data type | Source of truth | On conflict |
|-----------|-----------------|-------------|
| Planning / status (epics, stories, transitions) | **Jira** | `sync-reconcile` presents diff; Jira wins for status unless operator overrides at REVIEW |
| Spec content | **Confluence** (authored from local `feature-spec.md`) | local wins on push after REVIEW; Confluence wins on merge |
| Design status + Figma links | **Design pipeline proof** | Design marks its own Stories Done with proof |
| Local `feature-spec.md` | Product owns | Read-only to Design |

**Rule:** `sync-reconcile` never auto-writes. It reports drift; write-back happens only through `product-feature-sync-jira`, `product-refresh-design-handoff`, `sync-push`, or a Design handoff/push skill after REVIEW. Any two-valid-option conflict **BLOCKS** per geist-02.

## Split of authority

| Data type | Home | Jira holds |
|-----------|------|-----------|
| Epics, stories, tasks, status | **Jira** | the plan of record + workflow state |
| Rich specs, problem docs, decisions | **Confluence** (see `CONFLUENCE-SYNC.md`) | a remote link to the page |
| Design frames + design-link | **Figma** | the Figma-for-Jira design link on the Design Story |
| Cross-source references | **ledger** (`../../sync/SOURCE-SYNC.md`) + `sync/knowledge-map.md` | issue links + Epic Link |

Never store rich spec content inside a Jira issue description — link to the Confluence page instead.
