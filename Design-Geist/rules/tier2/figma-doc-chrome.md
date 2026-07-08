# Figma doc chrome — Design-Geist (Geist-v0)

> Tier 2 — load when a skill cites it. **Doc chrome** = explanatory titles, section banners, sample labels, and intro copy on Figma pages — not just variables or component geometry.

Every Figma-touching skill refreshes doc chrome on the pages it touches, following the existing file's labeling conventions from `sync/figma-map.md`. Log updates in the flow's `figma-links.md` / Figma sync notes.

## Per skill

| Skill | Doc chrome to refresh |
|-------|----------------------|
| `design-flow-wireframes` | Section titles within the flow's Wireframes band |
| `design-flow-mockups` | Section titles within the Mockups band |
| `design-flow-hifi-spec` | Section titles within the Hi-Fi band |
| `design-flow-handoff` | Handoff annotation frames and labels |
| `design-prototype-link` | Prototype entry/label annotations |
| `design-asset-export` | Export node labels in the manifest cross-reference |

## Rule

Changing a text style or variable does **not** automatically update detached doc copy. After any token/typography change, explicitly audit page banners and labels. Match the naming and placement conventions already present in the adopted file — do not introduce a new labeling scheme (`rules/tier1/source-update-etiquette.md`).
