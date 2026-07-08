# Confluence sync — Product-Geist (Geist-v0)

Reference for Confluence synchronization: local ↔ Confluence page mapping, placement conventions, and conflict resolution. Planning backend: [`JIRA-SYNC.md`](JIRA-SYNC.md). Cross-source ledger: [`../../sync/SOURCE-SYNC.md`](../../sync/SOURCE-SYNC.md).

Used by `adapt-recon-product`, `product-feature-write-spec`, `product-feature-sync-jira`, `sync-reconcile`.

**Confluence is the source of truth for rich docs** (specs, problem definitions, product context, decisions). Jira issues **link** to these pages — they never contain the full text.

## Resolution

1. Resolve `productPath`; read `Product/00-PRODUCT-BIND.md` → `confluenceSpaceKey`.
2. Read `sync/confluence-map.md` for the discovered space structure, page tree, templates, and naming conventions.

---

# Part 0 — Space discovery (at ADAPT)

`adapt-recon-product` reads the existing space and records into `sync/confluence-map.md`:

| Discover | Recorded |
|----------|----------|
| Space key + home page | `confluenceSpaceKey`, root page id |
| Page tree | parent/child hierarchy, where feature docs live |
| Templates in use | e.g. "Product spec", "Decision record" macros |
| Labels | label conventions for discoverability |
| Naming | page title conventions (e.g. `[PROJ] Spec — [feature]`) |

New pages must slot into the **existing** tree and naming — never create a parallel hierarchy.

---

# Part 1 — Local ↔ Confluence page mapping

| Local file | Confluence page | Placement |
|------------|-----------------|-----------|
| `Product/product-context.md` | Product context / overview page | under space home (reuse existing if present) |
| `Product/existing-features.md` | Feature inventory page | under context |
| `Product/features/[slug]/feature-spec.md` | `Spec — [feature]` page | under the product's spec parent per `confluence-map.md` |
| `Product/features/[slug]/problem-definition.md` | section within the spec page (or child) | — |
| `Product/features/[slug]/discovery.md` | Research notes (child page or expand macro) | — |

**Link back:** every spec page carries a Jira remote link to its Epic; every Epic carries a remote link to its spec page (bi-directional reference recorded in the ledger).

---

# Part 2 — Conflict resolution

| Operation | Authority | When |
|-----------|-----------|------|
| Push (`product-feature-sync-jira`) | **Local wins** → create/update Confluence page from approved `feature-spec.md` | after REVIEW |
| Merge (`sync-reconcile`) | **Confluence wins** → report drift into REVIEW; operator chooses | drift recovery |

**Rules:**

1. Never overwrite a Confluence page that has edits newer than the ledger's `lastReconciled` without showing the diff at REVIEW (BLOCK on conflict, geist-02).
2. Match the space's existing templates and labels (`confluence-map.md`).
3. Do not create duplicate pages — update the existing page or add a child; record the page id in the ledger.
4. Keep Jira ↔ Confluence remote links live; a broken link is a drift item for `sync-reconcile`.
