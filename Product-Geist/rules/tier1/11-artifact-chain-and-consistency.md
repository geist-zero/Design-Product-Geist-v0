# Artifact chain and consistency (Geist-v0 — Product)

> Tier 1 — always on. The review procedure every gated skill runs before its REVIEW BLOCK.

## Phase 0 — artifact chain review

Read the artifact chain top → bottom for the current scope:

- ADAPT: `00-PRODUCT-BIND.md` → recon docs → `assumptions.md` → maps → ledger.
- Feature: `feature-brief.md` → `discovery.md` → `problem-definition.md` → `solution-options.md` → `feature-spec.md` → Jira/Confluence → design flow → handoff.

Auto-fix only clear errors (typos, stale references to resolved content). **BLOCK on trade-offs and contradictions** (geist-02). Emit `ARTIFACT CHAIN REVIEW: CLEAR | BLOCKED`.

## Consistency check

- Does the artifact trace to confirmed knowledge (`existing-features.md`, `product-context.md`, maps)?
- Does every external entity have a ledger row? Any duplicate of an entity in `knowledge-map.md`?
- Do Jira/Confluence writes follow `source-conventions.md`?
- Any Figma-vs-code token mismatch outstanding?
- **G9 quality lens** (when quality disposition exists): open critical `blocksForward` Design/Product locks block Product close / eng unblock; schedule/eng-verify rows propose Jira Dependencies / Blocked by per `rules/tier2/jira-structure.md` § Quality findings → Jira timing (`Design-Geist/rules/tier2/findings-disposition-and-dependency-reopen.md`).

BLOCKED → resolve with the operator before REVIEW BLOCK.

## Multi-system proof

When Jira / Confluence / Figma were touched, emit **`MULTI-SYSTEM SYNC: CLEAR | BLOCKED`** and confirm the ledger records the write.
