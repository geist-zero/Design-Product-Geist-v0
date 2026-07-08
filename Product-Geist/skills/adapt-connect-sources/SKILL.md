---
name: adapt-connect-sources
description: >-
  Journey ADAPT step A1. Verify Jira + Confluence + Figma MCP connections,
  register the code repo path, discover the Jira schema dynamically (field IDs,
  statuses, hierarchy), and seed sync/source-sync-ledger.json. Gate: MCP servers reachable.
---

# adapt-connect-sources

**ADAPT step A1.** First skill of Geist-v0 on an existing product. Shared: `rules/tier1/10-session-and-gates.md`, `rules/tier2/jira-structure.md`, `sync/JIRA-SYNC.md` § Part 0.

**Gate:** Jira, Confluence, and Figma MCP servers connected (check MCP file system). If any is missing, **BLOCK** and ask the operator to connect it — do not proceed with partial sources unless the operator explicitly scopes it.

## Bootstrap

Ask:
- [ ] Product name → `[product-slug]`
- [ ] Jira base URL + project key
- [ ] Confluence base URL + space key
- [ ] Figma file URL (the existing product design file)
- [ ] Local path to the product **code repo** (pasted by the operator)

---

## Steps

1. Create `Product/` and `sessions/product/[date]-[slug]/`; initialize `pipeline-state.json` from `scaffold/sessions/product/pipeline-state.json`.
2. Write `Product/00-PRODUCT-BIND.md` (product name, `jiraBaseUrl`, `jiraProjectKey`, `confluenceSpaceKey`, `figmaUrl`, `codeRepoPath`).
3. **Handshake each source** (read-only):
   - Jira: confirm project key resolves; run schema discovery per `sync/JIRA-SYNC.md` § Part 0 (`getFields`/`get-fields`, `getCreateIssueMeta`, `diagnose-fields` for Epic Link, `getTransitions` on a sample issue).
   - Confluence: confirm the space key resolves; read the home page id.
   - Figma: confirm the file opens (`get_metadata` on the file root only — no writes).
   - Code repo: confirm the path exists and is a repo; record the current commit.
4. Seed `sync/source-sync-ledger.json` from `scaffold/sync/source-sync-ledger.json`: fill `sources.*` (including discovered `epicLinkFieldId`, `storyPointsFieldId`, `statuses`, `issueTypeHierarchy`), set `connected: true` per reachable source. Leave `entities: []` (recon fills them).
5. Write the discovered Jira schema into a first draft of `sync/jira-map.md` § Schema (field table, statuses, transitions, hierarchy). Full map is completed at `adapt-recon-product`.

**No writes to any external source in this skill** — discovery is read-only.

---

## Artifact chain review

Per `rules/tier1/11-artifact-chain-and-consistency.md`. Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`. BLOCK if any required Jira field (Epic Link / parent) is unresolved.

## Consistency check

Confirm `00-PRODUCT-BIND.md`, ledger `sources.*`, and `jira-map.md` schema agree. BLOCKED → resolve with operator before REVIEW.

---

## REVIEW BLOCK

STOP. Present the review package below; wait for user reply.

### What to review
- [ ] `Product/00-PRODUCT-BIND.md` with all four source coordinates
- [ ] MCP handshake results: Jira / Confluence / Figma / code repo — reachable?
- [ ] Discovered Jira schema (Epic Link field id, statuses, transitions, hierarchy) in `sync/jira-map.md`
- [ ] `sync/source-sync-ledger.json` seeded (`sources.*`, `connected` flags)
- [ ] Gates / consistency: CLEAR | BLOCKED
- [ ] MULTI-SYSTEM SYNC: CLEAR | BLOCKED (read-only handshake)

### How to respond
- `approved` — continue (auto-runs `adapt-recon-product`)
- `revised: [feedback]` — re-run discovery and re-present
- `blocked: [reason]` — halt (e.g. missing MCP connection)

### After approval
- `stages.adapt.connectSources = { done: true, approved: true }` in `pipeline-state.json`
- **Next skill:** `adapt-recon-product` — reconstruct product knowledge from the connected sources
- **Docs:** [`OPERATOR-GUIDE.md`](../../OPERATOR-GUIDE.md) · [`GEIST-WORKFLOW.md`](../../../GEIST-WORKFLOW.md)

### Where you are
- Journey: ADAPT
- Step: A1 · Product: `[product-slug]`

### Optional paths
- Operator may scope out a source (e.g. no Confluence) — record the exclusion in the ledger and skip its recon.
