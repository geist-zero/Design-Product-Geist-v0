# Code structure — [product-name]

> STATUS: DRAFT — awaiting operator confirmation. Produced by `adapt-recon-product` per `rules/tier2/code-recon.md`. Read-only baseline (shipped truth).

## Repo

| Field | Value |
|-------|-------|
| Path | `[codeRepoPath]` |
| Remote | `[vcsRemote]` |
| Commit at recon | `[commit]` |

## Tech stack

- `[languages, frameworks, build tools]`

## Platforms (feeds `sync/platform-profile.md`)

One row per shippable delivery platform found in the repo — mobile / web / hybrid / native / backend / CLI / service / etc. No fixed list; record what actually exists.

| Platform key | Stack / target | Where in repo | Role |
|--------------|----------------|---------------|------|
| `[e.g. web]` | `[e.g. React]` | `[path]` | engineering |
| `[e.g. backend]` | `[e.g. Python]` | `[path]` | engineering |

## Module / package boundaries

```
[repo]/
  [module-a]/   # [responsibility]
  [module-b]/   # [responsibility]
```

## Where features live

| Feature area | Path |
|--------------|------|
| `[area]` | `[path]` |

## Design tokens source

- `[path to theme/CSS/tokens]` → feeds `Design/design-system/tokens.md`

## Established patterns / conventions

- `[naming, state mgmt, styling approach]`

## Assumptions to confirm

- Listed in `Product/assumptions.md`.
