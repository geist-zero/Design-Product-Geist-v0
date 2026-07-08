# Confluence structure — discovery + obey

> Tier 2 — cited by `adapt-recon-product`, `product-feature-write-spec`, `product-feature-sync-jira`. Companion: `sync/CONFLUENCE-SYNC.md`, `sync/confluence-map.md`.

## Discover (read-only, at ADAPT)

1. Resolve the space key + home page id.
2. Walk the page tree; identify where product/feature docs live.
3. Record templates in use (spec, decision record) and label conventions.
4. Capture page-title naming patterns.

## Obey (during Feature Epic writes)

- Author the spec page from the approved local `feature-spec.md`.
- Slot the page into the **existing** tree under the discovered parent; reuse the discovered template + labels.
- Add a Jira remote link to the Epic; record the page id in the ledger.
- Never create a parallel hierarchy or duplicate an existing page — update or add a child.

## BLOCK conditions

- Confluence page newer than ledger `lastReconciled` on push → show diff, BLOCK on real conflict.
- No obvious parent/template and two valid placements → BLOCK, ask the operator.
