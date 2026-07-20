# UX method foundations — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. UX research and design methods for working a flow on an existing product: user-centered design, ideation, evaluation, and handoff. Technology-agnostic — platform specifics come from `sync/platform-profile.md`.

## User-centered design loop

Understand → Specify → Design → Evaluate, iterated. Design decisions trace to user needs and evidence, not aesthetics or stakeholder preference alone.

- Every flow starts from the Product feature spec (problem, scope, `## Design scope`) — design does not re-run product discovery; flow discovery synthesizes the **UI layer** only.
- Evaluate at every fidelity: sketch critique → wireframe walkthrough → hi-fi heuristic/a11y spot → optional usability test.

## Research methods (flow-scoped)

| Method | Use for | Caution |
|--------|---------|---------|
| Desk / web research | Patterns, platform conventions, competitor flows | Tier policy in `rules/tier2/evidence-and-sources.md` |
| Competitor inventory | Feature/flow benchmark | Inventory only — not "best practice" evidence |
| Stakeholder input | Constraints, domain knowledge | Synthesize with conflicts flagged, never silently resolved |
| User interviews / tests | Validation when the spec flags need | ~5 per homogeneous group finds most qualitative issues (C-NNG-USABILITY-101) |

## Ideation and sketching

Explore many directions cheaply before committing fidelity. Axes expose trade-offs; critique before convergence.

- **≥3 variants** before synthesis.
- REVIEW BLOCK on trade-offs — the operator selects variant IDs (geist-02).
- AI-assisted sketches are inputs — human divergence required; note AI origin.
- Local sketches precede any Figma MCP (G25 — `rules/tier1/13-local-sketch-first.md`).

## Fidelity ladder

| Level | Purpose | Skill |
|-------|---------|-------|
| Sketches (local md) | Alignment contract for Figma (G25) | `design-flow-sketches` |
| Wireframes | Structure, flow, labels — skeletal | `design-flow-wireframes` |
| Mockups | Visual exploration (optional) | `design-flow-mockups` |
| Hi-fi | Production-ready spec | `design-flow-hifi-spec` |
| Prototype | Interactive validation / link | `design-prototype-link` |

Rules:

1. Wireframe inventory lists screens + state variants (default, loading, error, empty, disabled) per `rules/tier2/ux-screen-states.md`; annotate gestures when a touch platform is in the profile.
2. Layout hierarchy must read without final visual design; hi-fi polish in the Wireframes band is a composition-check violation.
3. Motion belongs in the hi-fi `interaction-spec` (`design-flow-hifi-spec`); Figma prototype links are the default tool.
4. Reuse the adopted design system before inventing one-off styles; new components go through the registry as `productPending` (`rules/tier2/component-registry.md`).

## Evaluation

### Guiding principles (heuristic review)

| Principle | Check question |
|-----------|----------------|
| Clarity | Can a first-time user predict the next step? |
| Consistency | Same action, same control, same place |
| Feedback | Every action has a visible system response |
| Efficiency | Minimum steps for the core task |
| Forgiveness | Undo, confirm destructive actions |
| Accessibility | Usable without a single sense or modality |

When principles conflict, document the trade-off at REVIEW — do not silently pick.

### Nielsen's 10 heuristics (C-NNG-10)

1. Visibility of system status · 2. Match system–real world · 3. User control & freedom · 4. Consistency & standards · 5. Error prevention · 6. Recognition over recall · 7. Flexibility & efficiency · 8. Aesthetic & minimalist · 9. Recognize/recover from errors · 10. Help & documentation.

Severity: critical / major / minor / cosmetic. Critical/major findings require a **Findings disposition** (class, Surface, blocksForward) per `rules/tier2/findings-disposition-and-dependency-reopen.md` (**G9**) and reopen the earliest affected flow step via `update-with` when class is `reopen-design` / `product-lock`.

### Usability testing

- Test tasks, not users; 3–5 core tasks per session, in user vocabulary.
- Environment matches the in-scope platform (device class, network if relevant).
- Blocker findings block handoff approval.

## Collaboration and handoff

- Document critique tensions with a decision log; never design-by-committee without a decision.
- Handoff quality determines whether engineering can implement without oral transfer — screen inventory, states, edge cases, open questions per `design-flow-handoff`.
- Synthetic or internal-only outputs are labeled `ASSUMPTION — needs validation`.
