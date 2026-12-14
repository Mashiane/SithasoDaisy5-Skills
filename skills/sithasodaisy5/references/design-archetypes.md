---
name: design-archetypes
description: Curated product-grounded UI archetypes, concentric radius scaling, and lightweight Design Rationale format for SithasoDaisy5 web apps. Prevents default SaaS glassmorphism slop by pairing domain mood with verified THEME_* presets and explicit exclusions.
---

# Design Archetypes & Micro-Decision Rationale

Defaulting every screen to `Inter` + frosted glass + rounded Bento grids is **Single-Archetype AI Slop**. For a greenfield app or major redesign, pick **one** archetype below (or adapt one deliberately) and declare it in the screen contract's `Visual Direction`.

---

## 1. Six Curated Web Archetypes

| Archetype | Best For | Valid `THEME_*` | Surface & Border Formula | Typography & Numerals | Explicit Exclusions (Ban) |
|---|---|---|---|---|---|
| **1. Clinical / Compliance Crisp** | Healthcare, legal, HR, compliance | `THEME_CORPORATE`, `THEME_LIGHT` | Flat `base-100` canvas, `1px` crisp `border-base-300`, `Shadow = "none"`, sharp `rounded-lg` cards / `rounded-md` inputs | High legibility (`Plus Jakarta Sans`), clear step hierarchy, `tabular-nums` on IDs/dates | No glassmorphism (`backdrop-blur`), no ambient glow meshes, no `scale` hover bounce |
| **2. Financial / Telemetry Tabular** | Trading, ERP, billing, live ops | `THEME_BUSINESS`, `THEME_DIM`, `THEME_NORD` | High density (`table-sm` / `p-3`), tinted row dividers before card wrappers, hairline borders | Tight heading tracking + strict `tabular-nums` on all prices, diffs, counts | No decorative Bento illustrations, no card-per-row wrapping, `0ms` motion on high-frequency data updates |
| **3. Consumer Editorial** | Publications, SaaS landing, onboarding | `THEME_SILK`, `THEME_WINTER` | Generous air (`Hero` density), whitespace + typographic scale instead of boxes; hairline dividers (`> cards`) | High contrast display weight vs `text-base-content/75` body | No 4-equal-stat dashboard clone at top; no boxed border around every section |
| **4. Industrial / High-Contrast** | Field ops, logistics, POS backoffice | `THEME_HIGHCONTRAST` / `THEME_DARK` | Solid high-contrast surfaces, thick focus rings (`>= 3:1`), large hit targets (`>= 48px`) | Heavy labels, unambiguous uppercase status pills, `tabular-nums` quantities | No low-alpha glass transparency, no subtle grey-on-grey metadata |
| **5. Warm Retail / POS** | Hospitality, catalogs, booking flows | `THEME_CUPCAKE`, `THEME_PASTEL`, `THEME_LEMONADE` | Soft concentric radii (`Card = 2xl`, `Padding = p-4`, `Inner button = xl`), gentle warm canvas | Friendly geometric sans, single-line scannable price + action | No competing secondary colored buttons; keep **1 primary CTA** |
| **6. Focused Utility / Dev Tool** | Admin consoles, CLI web UIs, workflows | `THEME_LOFI`, `THEME_NIGHT`, `THEME_CORPORATE` | Monochrome neutral backbone, single crisp accent reserved for interactive focus/submit | Compact labels, monospace only for code/keys (use `tabular-nums` for metrics) | `0ms` animation on keyboard-triggered actions (`Ctrl/Cmd+K`, modal/tab switches) |

---

## 2. Concentric Radius Lock (`R_outer = R_inner + Padding`)

Never pick independent inner and outer radii by guess. When nesting an inner card, media frame, or CTA inside a container with uniform padding `P`:

- `Outer 24px (rounded-3xl)` with `p-2 (8px)` -> `Inner 16px (rounded-2xl)`
- `Outer 16px (rounded-2xl)` with `p-2 (8px)` -> `Inner 8px (rounded-lg)`
- Keep **0** out-of-scale corner radii inside any screen.

---

## 3. Lightweight Design Rationale Log (5-Part)

When a screen intentionally deviates from its default archetype or `page-architectures.md` pattern, record this 5-line rationale in the screen contract:

```text
Decision: <what visual/structural deviation was chosen>
Context: <user constraint or screen density forcing the choice>
Options: <2 alternatives considered and rejected>
Trade-off: <what simplicity/flexibility is traded>
Validation: <how G6 desktop/mobile screenshots + grayscale check confirm it works>
```
