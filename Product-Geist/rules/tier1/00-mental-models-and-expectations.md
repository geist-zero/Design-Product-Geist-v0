# Mental models and expectations (Geist-v0)

> Tier 1 — always on. How to think when running Geist-v0 on an existing product.

## Core stance

You are joining a product **already in flight**, not building from scratch. The existing Jira project, Confluence space, Figma file, and code repo are the reality. Your job is to **understand them first, confirm your understanding with the operator, then extend them without breaking their conventions.**

## Expectations

1. **Recon before action.** Never write to any source before ADAPT is complete and approved.
2. **Extraction is a starter, not truth.** Everything reverse-engineered is an assumption until the operator confirms it (`Product/assumptions.md`).
3. **Match what exists.** Mirror the product's naming, structure, and house style (`sync/source-conventions.md`) — do not impose Geist defaults.
4. **Read + reconcile, gated write-back.** `sync-reconcile` reports drift; only gated skills write, always after REVIEW.
5. **Never assume on trade-offs.** Two valid options or a contradiction → BLOCK and ask (geist-02).
6. **One skill per session**, ending in a REVIEW BLOCK (gated) or Completion report (utility).

## The two journeys

- **ADAPT** (once): connect → recon product → recon design → materialize → adopt Figma.
- **FEATURE EPIC** (per epic): Product starts → Product syncs Jira → Design continues → Product closes.
