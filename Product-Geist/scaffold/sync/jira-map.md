# Jira map — [product-name]

> STATUS: DRAFT — awaiting operator confirmation. Produced by `adapt-connect-sources` (schema) + `adapt-recon-product` (structure). How to produce/obey: `rules/tier2/jira-structure.md`.

Authoritative record of how **this** Jira project is organized. Read before any Jira write.

## Project

| Field | Value |
|-------|-------|
| Base URL | `[jiraBaseUrl]` |
| Project key | `[jiraProjectKey]` |
| Board(s) | `[board id / name]` |

## Schema (discovered — never hard-coded)

| Concept | Field ID / value |
|---------|------------------|
| Epic Link (or native parent) | `[epicLinkFieldId]` |
| Story points | `[storyPointsFieldId]` |
| Sprint field | `[sprintFieldId]` |

## Issue-type hierarchy

- `[Epic]` → `[Story / Task]` → `[Sub-task]`  (fill from `getCreateIssueMeta`)

## Workflow statuses + transitions

| Status | Reachable via transition | From |
|--------|--------------------------|------|
| `[To Do]` | — | initial |
| `[In Progress]` | `[transition name]` | `[To Do]` |
| `[Done]` | `[transition name]` | `[In Progress]` |

## Labels / components

- `[label/component]` — `[what it signals]`

## Naming conventions (observed)

- Epics: `[pattern]`
- Stories/tasks: `[pattern, e.g. "Design — [slug]"]`

## Do / Don't

- Do: transition via discovered transition names; link to Confluence for spec text.
- Don't: hard-code field IDs; invent a new naming scheme; edit issues outside the current epic.
