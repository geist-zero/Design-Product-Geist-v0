# Confluence map — [product-name]

> STATUS: DRAFT — awaiting operator confirmation. Produced by `adapt-recon-product`. How to produce/obey: `rules/tier2/confluence-structure.md`.

How **this** Confluence space is organized. Read before creating or updating any page.

## Space

| Field | Value |
|-------|-------|
| Base URL | `[confluenceBaseUrl]` |
| Space key | `[confluenceSpaceKey]` |
| Home page id | `[homePageId]` |

## Page tree (relevant branches)

```
[Home]
  [Product overview]
  [Specs]
    [Spec — feature A]
  [Decisions]
```

## Templates in use

- `[template name]` — `[when used]`

## Labels

- `[label]` — `[purpose]`

## Naming conventions (observed)

- Spec pages: `[pattern, e.g. "Spec — [feature]"]`
- Placement: feature specs live under `[parent page]`.

## Do / Don't

- Do: slot new pages into the existing tree; reuse templates; keep Jira remote links live.
- Don't: create a parallel hierarchy; paste specs into Jira instead of linking; overwrite newer edits without showing a diff.
