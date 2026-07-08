# UX screen states — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. The single source for per-screen state coverage. Applies to `design-flow-wireframes`, `design-flow-hifi-spec`, `design-flow-handoff`, `design-a11y-audit`, `design-heuristic-review`.

State coverage is a **consistency-check requirement** (`rules/tier1/11-artifact-chain-and-consistency.md`): a flow handoff is not approved until every data-bearing screen has its required states.

## §A — First-run & entry decision

When a flow includes first-use, account/permission setup, or cold-start routing, document a first-run strategy in the flow brief.

| Strategy | When to use | Design artifact |
|----------|-------------|-----------------|
| `fullOnboardingFlow` | Account, profile, permissions, or multi-step value unlock | Dedicated onboarding sub-flow |
| `minimalGate` | Single permission or one required field before the core loop | One screen in the nearest flow |
| `firstRun.skipped` | Instant value / no account (document rationale) | Note what replaces onboarding (empty-state coaching, docs link) |

Rules: one concept per onboarding step; pick one primary welcome pattern; coach marks optional and flagged when complexity warrants.

## §B — Mandatory screen states (per data-bearing screen)

| State | Required when | Principle |
|-------|---------------|-----------|
| **Empty** | Lists, search, library, first visit, no data yet | Recognition over recall |
| **Loading** | Async fetch, parse, save, transition | Visibility of system status |
| **Error + retry** | Network/validation/parse fail | Error recovery |
| **Success / confirmation** | Irreversible or high-stakes actions | Feedback |
| **Permission denied** | Feature needs an OS/user permission | User control |
| **Offline / degraded** | Spec or engineering requires offline behavior | Visibility + recovery |

**Default set for data screens:** empty, loading, error, success (mark `n/a` with rationale for static frames).

Inventory template per screen:

```markdown
| Screen | Empty | Loading | Error | Success | Permission | Offline | First-run? | Notes |
|--------|-------|---------|-------|---------|------------|---------|------------|-------|
| Library | yes | yes | yes | n/a | n/a | if spec | | |
```

## §C — Cross-platform state parity

When more than one UI platform row (from `platform-profile.md`) is in scope for the same flow:

| Check | Rule |
|-------|------|
| Critical states | empty, loading, error+retry present on **each** in-scope platform |
| Copy | Same voice patterns from the product's content conventions; layout may differ |
| Gaps | Document in `handoff.md` if a platform defers a state |

## §D — Upstream recovery check (at hi-fi REVIEW)

1. Error states show **what happened + what to do next**.
2. Retry affordance visible where recoverable.
3. Loading states visible — no blank screen during async work.
4. Empty states offer a **primary action** (not a dead end).

Log `Upstream recovery check: pass | fail` in the hi-fi REVIEW.

## §E — State inventory gate

Every screen in the flow inventory has its required states represented in: wireframes inventory, hi-fi specs + Figma frames (or documented `n/a`), and the `handoff.md` state table. No `handoff.approved` if the inventory is incomplete or onboarding/state assumptions remain untagged.

## First-success traceability

The feature spec names the **first success moment** (activation). `design-flow-handoff` references it in `handoff.md`.
