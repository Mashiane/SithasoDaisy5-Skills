---
name: creative-director
description: Pre-build design reasoning for SithasoDaisy5 web apps. Product-specific visual routes, density, semantic theme roles, 4-state coverage, and Definition-of-Design-Done. Cite the chosen route, density, and primary action in your reasoning trace.
---

# SithasoDaisy5 Creative Director

The **Stage 3** of the agentic workflow. Before you write any component, establish the product's visual route, then answer the decisions below. Cite the chosen route and its visible consequences in the reasoning trace so the orchestrator can audit.

For a new screen or visual redesign, also complete the [Design Quality Playbook](design-quality-playbook.md) Creative Brief in the screen contract. The five decisions below do not replace the visual thesis, product-specific signature, typography, surface, image, and responsive decisions in that brief.

---

## 1. Choose a visual route before choosing components

For a new app or a requested visual redesign, sketch three distinct routes grounded in its product, audience, and primary task. Vary at least three meaningful levers across the routes: composition, information rhythm, surface/material, imagery, typographic voice, or interaction. Palette changes alone do not count.
Routes can be editorial, utilitarian, immersive, quiet, playful, technical, or another fit; do not default every product to Bento grids, split heroes, glass panels, gradients, or a dashboard shell.

Choose and recommend the route that best serves the task and product character. Record the other routes briefly, the reason for the choice, and a **hero moment**: one memorable first-view element or interaction that communicates product value or makes the primary task satisfying.
Do not stop to ask the user to pick a style when the request and product context are enough to make a sound recommendation. Carry forward a supplied brand or reference faithfully.

For an existing app or a bounded screen change, inherit the approved visual system by default. Keep its typography, palette roles, shape, and signature details coherent, while composing the screen around its own job. Only replace that system when a redesign is requested or approved.

Use `page-architectures.md` to identify a functional page structure after choosing a route. An architecture describes regions and task flow; it is not an art direction. Select or adapt the structure that fits. Never force a particular named architecture to make screens appear modern.

## 2. The 7 Design Decisions

Every screen needs an answer to each of these before generating code:

1. **What is the user trying to do here?** (one sentence)
2. **What is the density?** (Comfortable / High / Hero)
3. **Which theme roles support the hierarchy?** Name the action and supporting roles. Keep one clear primary action for the task, but related repeated actions and selected states may share the semantic primary color.
4. **What typography supports the product voice and signature move?** Name the type roles and chosen font or system stack; only rely on fonts the app can actually load. Tight tracking is optional and should suit the typeface.
5. **What surface & elevation strategy serves this route?** Choose a restrained or expressive treatment that fits the product and content. Borders, cards, open space, glass, and shadows are options, not defaults; a supported component's default treatment is fine when it fits.
6. **What's the 4-state story?** (Loading shimmer skeleton / Populated / Empty with action / Error with retry)
7. **What page structure supports the task?** (Use or adapt a suitable model from `page-architectures.md`; this is structure, not visual style.)

Skip any and the orchestrator flags it. Consult [design-craft-guide.md](design-craft-guide.md) for execution.

---

## 3. User Intent → Density

Match density to the task, not to aesthetics:

| User intent | Density | Why |
|---|---|---|
| **Form input** (login, settings, checkout, data entry) | **Comfortable** | Generous spacing reduces input errors |
| **Dashboard / data browsing** (analytics, KPI grid, lists) | **High** | More rows visible = more insight per scroll |
| **Landing / marketing** (hero, features, pricing) | **Hero** | Big visuals, big CTAs, big whitespace |
| **Documentation / help** | **Comfortable** | Reading flow benefits from whitespace |
| **Chat / messaging** | **High** | Thread density = context density |

### Density token mapping

**Comfortable**:
- Base padding: `PaddingAXYTBLR = "a=6"` or `"a=8"`; use `gap-6` only where the parent layout supports it
- Component size: `md` (default), `lg` for primary CTAs
- Type scale: `text-base` body, `text-xl`/`text-2xl` headings
- Vertical rhythm: section breaks via `SDUI5Divider` with `py-8`

**High**:
- Base padding: `PaddingAXYTBLR = "a=3"` or `"a=4"`; use `gap-2` or `gap-3` where the parent layout supports it
- Component size: `sm` for rows, `md` for CTAs
- Type scale: `text-sm` body, `text-lg`/`text-xl` headings
- Row height: ~32-40px (daisyUI `table` / `list` defaults)

**Hero**:
- Base padding: `PaddingAXYTBLR = "a=12"` or `"y=12"`; use `gap-12` where the parent layout supports it
- Component size: `xl` for primary CTA, `lg` for secondary
- Type scale: `text-2xl`+ body, `text-5xl`+ hero title
- Generous whitespace, single primary focus per viewport

---

## 4. Theme Roles and Accent Selection

The page or host owns the active daisyUI theme (`html data-theme=`). Do not choose a theme for a new app, default to light, or call `app.SetTheme` unless the project contract explicitly gives the app theme ownership (RULE-THEME-001).

Define the visual route with semantic roles that work under the active theme: page canvas, raised surface, primary text, muted text, primary action, and success/warning/error. Use the active theme's `primary` role when it fits.
For an established brand, use only the documented component color channel or `.Classes`/`.Styles` for the specific accent; do not simulate a theme by assigning colors to every component. Verify the rendered app under the host theme.

---

## 5. The 4-State Story (Mandatory for Data-Driven Screens)

Every screen that fetches, computes, or waits for data **MUST** implement all four states explicitly:

| State | Component pattern | Example trigger |
|---|---|---|
| **Loading** | `SDUI5Loading` (spinner) or `SDUI5Skeleton` (shimmer) | Initial page load, fetch in progress |
| **Populated** | Real content | Data arrived, non-empty |
| **Empty** | `SDUI5Text` empty-state message with an optional `SDUI5Button` action | Data arrived, zero rows |
| **Error** | `SDUI5Alert` (Color="error") with retry button OR `app.ShowSwalError(...)` | Fetch failed, exception caught |

State machine in code:

```b4j
Sub Show
    app = pgIndex.App
    BANano.Await(app.ClearPageView)
    ' ...mount container + rows + columns...
    
    loading1.Visible = True
    table1.Visible = False
    alert1.Visible = False
    empty1.Visible = False
    
    pgIndex.UpdateTitle("...")
    LoadData
End Sub

Sub LoadData
    Try
        Dim data As List = app.PBCollection("products").GetList()
        If data.Size = 0 Then
            loading1.Visible = False
            empty1.Visible = True
            Return
        End If
        loading1.Visible = False
        table1.Visible = True
        table1.SetItems(data)
    Catch
        loading1.Visible = False
        alert1.Visible = True
        alert1.Text = LastException.Message
    End Try
End Sub
```

**L4 hard gate**: any data-driven view missing the Empty or Error state fails `verify-conformance.ps1`.

---

## 6. Page Structure Selection

Use `page-architectures.md` as a menu of functional starting points, then adapt the regions to the chosen route and screen task. Example task mapping:

```
Is the screen primarily data display (tables, lists, KPIs)?
  → ARCH-03 Dashboard / ARCH-05 List-Detail
Does the screen have form fields?
  → ARCH-04 Form (or ARCH-02 Auth if it's login/signup)
Is the screen a marketing landing?
  → ARCH-01 Landing
Is the screen multi-step input?
  → ARCH-07 Wizard
Is the screen real-time / chat?
  → ARCH-08 Chat
Is the screen settings / preferences?
  → ARCH-09 Settings
```

Do not add a region or reuse an architecture only to satisfy a recipe. If the best structure does not fit an existing model, describe the hierarchy directly; a new named architecture is not required.

---

## 7. Component Selection Cheat

For common UI patterns:

| Need | Use | Avoid |
|---|---|---|
| Single primary action | `SDUI5Button` with `.Color = "primary"`, `.Size = "lg"` | Multiple primary CTAs on one screen |
| Secondary action | `SDUI5Button` with `.Color = "neutral"` or `"ghost"` | Yet another primary |
| Text input | `SDUI5TextBox` (single line) or `SDUI5TextArea` (multi-line) | Custom-styled raw inputs |
| Choice between options | `SDUI5Radio` group or `SDUI5Select` (≥ 5 options) or `SDUI5Toggle` (boolean) | Multiple `SDUI5CheckBox` where one answer is required |
| Confirmation dialog | `app.ShowSwalConfirm(message)` async | Custom modal for one yes/no |
| Toast feedback | `app.ShowSwalSuccess(...)` etc. | `SDUI5Alert` for transient feedback (use it for in-page persistent alerts) |
| Long content list | `SDUI5List` (virtualized) | Unbounded `SDUI5Card` stacking |
| Data table | `SDUI5Table` (≤ 25 visible rows, with pagination) | Custom grid layout |

---

## 8. Layout Direction (LTR / RTL)

daisyUI supports RTL. If your app needs RTL:

```b4j
SDUI5Container1.Classes = "mx-auto"  ' LTR auto-center
SDUI5Container1.MarginAXYTBLR = "r=auto"  ' RTL right-align
```

Or set `<html dir="rtl">` to flip everything. The framework respects it.

---

## 8. Accessibility Decisions (Web-Specific)

- Every interactive element needs keyboard nav (use `<button>` / `<input>` not `<div onclick>` — SDUI5 emits these).
- Focus rings: leave daisyUI's `:focus-visible` ring on; don't override it.
- Icons paired with text: still need `aria-label` for screen readers.
- Color contrast: semantic token pairings are AA-compliant by default. Custom overrides need verification (use a contrast checker).

---

## 9. Anti-Patterns (Creative Director Red Flags)

| Thought | Reality |
|---|---|
| "This app needs a custom color: `#FF6B35`" | Hex colors are supported inputs, including `.Color`; choose semantic tokens for theme-adaptive roles and named daisyUI variants. Check the component setter to confirm where `.Color` applies the value, and use `.Styles`/custom CSS when needed. |
| "I'll use the same color (`primary`) for success and info" | Pick `success` for confirmed, `info` for informational — different semantics. |
| "Buttons should all be the same size for consistency" | No. Primary CTA = `lg`. Secondary = `md`. Tertiary = `sm`. Size communicates priority. |
| "I'll add a header with the company logo, then another with section title, then a sub-header..." | One navbar, one page title (in `pgIndex.UpdateTitle`), no more. |
| "Let me add a card with a card inside a card inside a card" | One level of nesting visible to the user. Group internally with `<fieldset>` (`SDUI5FieldSet`). |
| "This screen needs all 35 themes available as a dropdown" | No. Pick one theme for the app. Show the theme picker in settings at most. |

---

## 10. Reasoning Trace Template (paste into your thinking)

```
Intent: <one-sentence user goal>
Density: Comfortable | High | Hero
Theme: app.THEME_<X>
Primary CTA color: "primary" | custom
Semantic roles:
  primary = <reason>
  error = <reason>
  ... etc
Page model: ARCH-<N> from page-architectures.md
4-state plan: Loading=<comp>, Populated=<comp>, Empty=<comp>, Error=<comp>
Components used: <list with status: Demonstrated | Documented-only>
DaisyUI/Tailwind classes: <list>
Use copyable, verified excerpts and source links in the relevant component skills as code evidence; do not cite placeholder page names or line numbers.
```
