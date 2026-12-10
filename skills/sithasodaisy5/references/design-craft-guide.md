---
name: design-craft-guide
description: Optional visual craft techniques for translating a product-specific SithasoDaisy5 design route into source-backed B4J styling and composition.
---

# Design Craft Guide

This is a menu of techniques, not a house style or a promise of award-winning results. Start with the product-specific route and brief in [creative-director.md](creative-director.md) and [design-quality-playbook.md](design-quality-playbook.md). Choose only techniques that serve the screen's task, content, audience, and active host theme.

## Use the SithasoDaisy5 styling contract

Use a component's designer properties for dimensions, spacing, position, elevation, and radius whenever that component exposes the matching property. Use the exact values listed in its component reference. Keep `.Classes` for typography, color, borders, responsive variants, grid/flex composition, interaction states, and utilities that have no matching designer property.

Custom CSS is a supported part of the styling toolkit. Use it when the brief needs reusable design tokens, selectors, pseudo-states, media queries, keyframes, or material treatments that utilities and component properties do not express cleanly. Do not force a distinctive visual direction into a theme-only or utility-only implementation.

```b4j
' SDUI5Card exposes these properties; confirm the API on other component types.
card.PaddingAXYTBLR = "a=6"
card.Rounded = "2xl"
card.Shadow = "sm"
card.Classes = "bg-base-100 border border-base-200 text-base-content"

' A responsive grid can be expressed with classes. Container padding uses the DSL.
container.Classes = "max-w-7xl mx-auto"
container.PaddingAXYTBLR = "x=4"
row.Classes = "grid grid-cols-1 md:grid-cols-2 gap-4"
```

Do not copy a styling example unless the target component supports every property in it. See [base-properties-dsl.md](base-properties-dsl.md), [rules-enforcer.md](rules-enforcer.md#rule-prop-001), and the component reference. The static token check in `pre-scan.ps1` treats a prohibited `.Classes` token as a failure.

## Make the visual route visible

Translate the approved visual thesis into a few coordinated decisions:

- **Composition:** choose an editorial column, working canvas, queue, timeline, map, focused form, dashboard, or another structure that reflects the primary task. Bento grids and split heroes are options, not defaults.
- **Hierarchy:** distinguish the page identity, most important content, next action, and supporting information. Keep one visually dominant action where the task has one; related repeated actions and selected states may share a semantic color.
- **Type:** define page title, section heading, body, label, and metadata roles. A system font is a valid choice. Load a local or remote font only when it supports the route; treat remote fonts as an external dependency and verify availability.
- **Color:** inherit the host's active daisyUI theme. Use semantic tokens for theme-adaptive roles. Brand accents may use the documented `.Classes`, `.Styles`, or component color channel; do not call `app.SetTheme` or write `data-theme` from app code.
- **Surfaces:** use open space, dividers, borders, or cards according to the information grouping. Glass, gradients, shadows, and strong radii are optional materials, not a quality checklist.
- **Images and icons:** give each asset a product-related purpose, use verified local paths, and preserve source/license details. Do not add stock imagery to fill space.

## Tune density to the job

Density is a screen-level decision. Use spacing properties and responsive behavior rather than forcing a numeric density dial or a fixed layout recipe.

| Screen need | Starting point | Check in the rendered view |
|---|---|---|
| Focused input or reading | Comfortable spacing, clear labels, a bounded reading width when useful | Labels, instructions, and errors stay connected to controls |
| Repeated data or operations | Compact rows and deliberate grouping | Important values remain scannable; controls do not crowd touch use |
| First-use or presentation moment | More room for the product's primary value | The main task and next action remain clear at phone width |

These are starting points, not component quotas. Adapt for real content length, localization, zoom, and the user's frequency of use.

## Use motion to explain interaction

- Motion may clarify a state change or acknowledge an occasional action. Frequently repeated navigation and data work should stay quiet.
- Prefer `transform` and `opacity`; avoid `transition-all`.
- Respect `prefers-reduced-motion` with a meaningful reduced alternative. Use `motion-safe:` for optional movement.
- Do not hide information or required actions behind hover, and do not animate data merely for decoration.
- Verify interaction and reduced-motion behavior in the browser; a still image cannot establish either.

## Review examples without copying their style

Scenario chapters and page architectures are functional references. They can help with state handling, navigation, or familiar task flows, but do not transfer a visual treatment to an unrelated product by default. For a new product, compare the screens together after capture and look for accidental reuse of the same shell, card rhythm, and hierarchy.

For the rendered quality bar, use [design-quality-playbook.md](design-quality-playbook.md). “Award-winning” is an aspiration; approve the work using visible evidence, task fit, responsive behavior, accessibility, and the project's agreed quality gate.
