# Error prevention and trust — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. Applies when defining error handling, trust/compliance messaging, support flows, or any situation where things go wrong for the user.

## Mental models

- **Error taxonomy:** slips (right intention, wrong action), mistakes (wrong intention), violations (intentional rule-breaking). Each needs a different prevention strategy.
- **Prevention over correction.** Constraints, confirmations, and smart defaults beat error messages.
- **Forgiveness.** Undo, autosave, and graceful recovery reduce the cost of errors.
- **Feedback timing.** Immediate feedback prevents error cascades.
- **Root cause.** Repeated user errors usually indicate an interface fault, not a user fault.
- **Trust recovery.** After a failure, transparent communication + swift remediation rebuild trust faster than silence.

## Rules

1. Every destructive action requires confirmation with clear consequences stated.
2. Provide undo for every reversible action; autosave for every editable state.
3. Error messages explain what happened, why, and what to do next — in user vocabulary.
4. Never blame the user. "Invalid input" → "Please enter a date in MM/DD/YYYY format."
5. Crisis communication: acknowledge, explain, remediate, prevent recurrence — in that order.

## Design-Geist application

- Flow discovery + `rules/tier2/ux-screen-states.md`: inventory error, empty, permission-denied, and offline states per screen.
- Hi-fi + handoff: destructive actions require confirmation patterns; error copy in user vocabulary, consistent with the existing product's voice.
- `handoff.md`: document trust-critical flows (auth, payments, data loss) and recovery messaging owners.
