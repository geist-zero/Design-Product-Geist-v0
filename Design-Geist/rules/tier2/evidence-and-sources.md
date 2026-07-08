# Evidence and sources — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. Source policy, trusted sources registry, and the accessibility evidence hierarchy. Platform-specific bars resolve from `sync/platform-profile.md` — not a fixed stack.

## Source policy

All **external claims** in design artifacts and desk research trace to this policy.

### Allowed tiers (use in this order)

| Tier | Publisher types | Examples |
|------|-----------------|----------|
| **A** | Standards bodies | W3C WCAG/WAI, W3C Design Tokens CG, ISO 9241-210 |
| **B** | Platform official | Apple HIG, Material Design 3, Android Developers, MDN/web platform, framework official docs |
| **C** | Primary methodology | Nielsen Norman Group, GV (`gv.com/sprint`) |
| **D** | Government / regulator | EU EUR-Lex accessibility acts, ADA.gov, EN 301 549 |
| **E** | Academic primary | Peer-reviewed, DOI |
| **F** | Vendor product docs | Figma Help/Developer — **tool mechanics only**, not UX methodology |

### Rejected (default)

- SEO blogs, content farms, unattributed roundups
- Wikipedia as sole source (OK to find links to Tier A–D)
- Competitor marketing as "best practice" (OK for competitor **feature inventory** only)
- Social/forum threads as evidence
- Synthetic AI personas presented as user validation

### Citation rules

1. Cite registry IDs for recurring claims; register new URLs here before citing.
2. Conflicting Tier A–D sources → `## Open conflicts` + REVIEW BLOCK; do not pick a blog to break ties.
3. Competitor behavior may cite competitor URLs labeled `Evidence: competitor product`. Pattern **recommendations** still require Tier A–C when labeled "best practice."

## Evidence tags

| Tag | When to use |
|-----|-------------|
| `Evidence: web — [URL or registry ID]` | Cited finding from a public web source |
| `Evidence: competitor` | Observed in a competitor product |
| `Evidence: user-research` | Direct finding from a recruited participant |
| `Evidence: codebase — [path]` | Behavior confirmed in the existing repo |
| `ASSUMPTION — needs validation` | Inference, synthetic persona, or unverified claim |

Triangulate high-stakes claims with 2+ independent source types. Synthetic personas / AI role-play are never user validation.

## Trusted sources registry

| ID | Tier | Title | URL | Claim supported |
|----|------|-------|-----|-----------------|
| A-WCAG22 | A | WCAG 2.2 Recommendation | https://www.w3.org/TR/WCAG22/ | Current W3C standard; conformance A/AA/AAA |
| A-WAI-TARGET | A | Understanding 2.5.8 Target Size | https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum | 24×24 CSS px minimum touch targets (AA) |
| A-WAI-DRAG | A | Understanding 2.5.7 Dragging | https://www.w3.org/WAI/WCAG22/Understanding/dragging-movements | Drag alternatives required unless essential |
| A-WAI-FOCUS | A | Understanding 2.4.11 Focus Not Obscured | https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum | Focus visible; not fully hidden by sticky UI |
| A-DTCG | A | Design Tokens Format Module | https://www.w3.org/community/design-tokens/ | Interoperable token format |
| B-APPLE-HIG | B | Apple Human Interface Guidelines | https://developer.apple.com/design/human-interface-guidelines/ | iOS/iPadOS/macOS patterns, layout, a11y baseline |
| B-M3 | B | Material Design 3 | https://m3.material.io/ | Android/Material components, motion, tokens |
| B-ANDROID-A11Y | B | Android Accessibility | https://developer.android.com/guide/topics/ui/accessibility | TalkBack, touch targets, semantics |
| B-MDN | B | MDN Web Docs | https://developer.mozilla.org/ | Web platform behavior, ARIA, responsive |
| C-NNG-10 | C | 10 Usability Heuristics | https://www.nngroup.com/articles/ten-usability-heuristics/ | Heuristic evaluation framework |
| C-NNG-USABILITY-101 | C | Usability Testing 101 | https://www.nngroup.com/articles/usability-testing-101/ | Moderated testing; five users qualitative |
| C-NNG-COGWALK | C | Cognitive Walkthrough | https://www.nngroup.com/articles/cognitive-walkthrough/ | Expert task walkthrough without users |
| C-GV-SPRINT | C | The Design Sprint — GV | https://www.gv.com/sprint/ | understand→sketch→decide→prototype→test |
| D-EAA | D | European Accessibility Act | https://eur-lex.europa.eu/eli/reg/2019/882/oj | EU digital accessibility requirements |
| D-ADA | D | ADA.gov | https://www.ada.gov/ | US accessibility law context |
| F-FIGMA-HELP | F | Figma Help Center | https://help.figma.com/ | Variables, components, publishing (tooling) |

Register additional platform sources (e.g. `B-REACT`, `B-FLUTTER`, `B-SWIFTUI`, `B-COMPOSE`) as needed for the platforms actually present in `platform-profile.md`.

## WCAG 2.2 quick reference

Four principles: Perceivable, Operable, Understandable, Robust (POUR).

### Enforceable AA checks (core flows)

| SC | Requirement | Apply when |
|----|-------------|------------|
| 2.5.8 | Target min 24×24 CSS px or spacing | Interactive targets |
| 2.4.11 | Focus not fully obscured | Keyboard/focus nav |
| 2.5.7 | Drag alternatives unless essential | Drag-only interactions |
| 1.4.3 | Contrast 4.5:1 normal text | Text UI |
| 1.4.11 | Contrast 3:1 non-text UI | Icons, controls |

### Touch target bars (resolve from the profile)

| Bar | Size | Applies to a platform row when its convention is… |
|-----|------|---------------------------------------------------|
| WCAG 2.5.8 AA | 24×24 CSS px | web / any UI (legal AA floor) |
| WCAG 2.5.5 AAA | 44×44 CSS px | enhanced target policy |
| Apple HIG | 44×44 pt | an Apple-platform row (iOS/iPadOS) |
| Material / Android | 48×48 dp | an Android row |

Meet the **strictest applicable** bar for each in-scope platform row in `platform-profile.md`; record the resolved bar in the a11y audit. Platforms recommending larger than the WCAG floor is not a contradiction.

### Audit tooling

Manual: keyboard nav, screen-reader spot check, contrast checker. Automated: Lighthouse/axe or platform equivalents — supplement, not replace, manual task tests.
