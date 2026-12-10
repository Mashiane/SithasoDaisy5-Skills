---
name: ux-review
description: Evidence-based visual and UX review of SithasoDaisy5 screens. Stage 9 of the orchestrator workflow: inspect rendered captures through four critique lenses, score five quality dimensions, and revise material defects.
---

# SithasoDaisy5 - UX Review & Design Critic (v2)

Stage 9 is not a rubber stamp - it is the **critic** in the generation loop:

```text
GENERATE  ->  CRITIQUE  ->  REVISE  ->  CRITIQUE  ->  APPROVE
 (4-8)       (this file)   (edit)     (this file)   (verdict)
```

Run after Stage 8 (capture). For each screen, review desktop and phone PNGs plus BUILD-WATCH evidence.
Run the **2-second test**, the **four critique lenses**, the applicable state/accessibility checks, and the
five-dimension design quality score ([design-quality-playbook.md](../../sithasodaisy5/references/design-quality-playbook.md)).
Use [design-craft-guide.md](../../sithasodaisy5/references/design-craft-guide.md) as an optional source-backed technique menu, not a separate scorecard or mandatory style checklist. Every critique pass is logged; remediation (cap 3) re-runs it.
A missing viewport, unread screenshot, or unavailable browser evidence is `NOT RUN`, never `PASS`.

When reviewing multiple screens or a whole app, also arrange same-viewport captures as a contact sheet
and inspect the routes together for shared-system consistency, repeated shells, and missing visual
hierarchy. Use the original full-size captures for fine detail; a contact sheet is a cross-screen check,
not a substitute for individual screen review. Fix shared token or component issues across routes before
polishing isolated screens.

---

## 0. Review mode and finding budget

Triage rules live in [anti-slop.md](../../sithasodaisy5/references/anti-slop.md). Load it for `audit` and `polish` requests; this file is the scored `review` gate that G6 runs.

- **Cap at three material findings per pass**, ordered by user impact. Everything else goes to a short "noted, not blocking" list.
- **Audit does not edit.** A read-only review changes nothing unless the user also asked for fixes.
- **Polish does not redesign.** Preserve the product's visual language, content, behavior, and scope.
- Each finding names what is visible in the capture and the smallest concrete correction.

---

## 1. The 2-Second Test (design-intelligence.md DI-11)

Answer from the rendered screenshot, not the code:

1. **Primary task** - what is this screen for? (one sentence)
2. **Hierarchy** - which single element dominates?
3. **Next action** - what is the obvious thing to do?
4. **Recognition** - what must the user recognize rather than recall?

**2+ failures -> automatic revision loop**, regardless of severity table below.

---

## 2. Four Critique Lenses

### Lens A - UX (DI-1..DI-5)
- Is the primary user task visually dominant?
- Can the user understand the screen in 2-3 seconds?
- Is the next action obvious? Are secondary actions competing with it?
- Progressive disclosure: is anything visible that belongs behind collapse/drawer/detail?
- Cognitive load: > 5 simultaneous choices? > 7 controls per form group?
- Same semantic -> same component -> same position (Jakob)?

### Lens B - Visual & Surface Craft (DI-2, DI-6, DI-7 & design-craft-guide.md)
- Hierarchy expressed via size/weight/color/space - or is everything emphasized?
- Does density, composition, typography, imagery, and surface treatment follow the approved route and the job of this screen?
- Is the route recognizable in the rendered choices, including its declared signature detail or hero moment?
- Does the composition avoid repeated generic modules and equal emphasis where the content has different importance?
- Are borders, cards, open space, radius, and elevation used intentionally? Do not require glass, hairlines, Bento grids, or a particular font.
- Does the primary action lead the hierarchy? Reusing the primary semantic color for related actions or selected states is not a defect by itself.
- Is the selected typeface actually available and readable? A system font is valid; a Google Font is neither required nor a quality score.
- Zero placeholder pollution: are default strings (`"Card Title"`, `"Card Content"`, `"Lorem Ipsum"`) completely absent?

### Lens C - Interaction & Micro-Polish (DI-8, DI-9, DI-10)
- Are frequent touch actions comfortably reachable and large enough for the context? Use 44px as the project recommendation; assess applicable WCAG target-size requirements separately.
- Do controls provide feedback appropriate to their action and input method?
- Are hover, active, focus, and selected states clear without relying on one prescribed animation or elevation effect?
- Is motion purposeful, restrained, and available in a reduced-motion form?
- Motion cost: does every transition animate only `transform`/`opacity`? Any `transition-all` (SLOP-001) is a defect.
- Motion access: is every movement gated behind `motion-safe:` (SLOP-002)?
- Destructive actions separated + confirmed (`app.ShowSwalConfirm`)?
- Does the page survive browser back + refresh?

### Lens D - Accessibility & Contrast (WCAG 2.2 AA)
- Contrast: resolve the actual foreground against the effective background (inherited color, opacity, translucent overlay, gradient, image). Do not infer a ratio from token names or assume white. If the effective background cannot be established, record the uncertainty instead of inventing a number.
- Text contrast >= 4.5:1 on cards; >= 3:1 on qualifying large text and UI controls.
- Keyboard reachability (2.1.1), focus visible (2.4.7).
- Visibility: DOM presence is not visibility or reachability. Check rendered bounds, clipping, overlap, stacking, and whether a control can be reached by the intended scroll or keyboard path. Hidden content that still sits in the focus order is a defect.
- No raw emojis used for critical UI status - use crisp vector icons or semantic badges.
- Target size: 44px is the project touch recommendation. WCAG 2.2 target-size criteria are separate requirements with their own scope and exceptions; name the criterion being assessed instead of treating the project recommendation as the WCAG threshold.
- Text scaling at 200% zoom.
- Motion from interaction (2.3.3): is movement suppressed under `prefers-reduced-motion`? Collapse spatial motion to a cross-fade; do not force every animation to near-zero duration, which can remove state feedback.
- Hover fidelity: interactive affordances must not exist only on hover, since touch has none. Never gate required information or a required action behind `hover:`.

---

## 3. Severity Scale

| Severity | Meaning | Action |
|---|---|---|
| 0 | Trivial / informational | Note only |
| 1 | Cosmetic (spacing, color) | Fix if cheap |
| 2 | UX friction (suboptimal pattern) | Fix in next iteration |
| 3 | Notable issue (wrong component, missing state) | Fix before release |
| 4 | Ship blocker (Fitts fail, no error state, a11y violation) | Must fix this run |
| 5 | Critical (app unusable) | Stop, escalate |

**Ship gate**: any finding >= 4 fails the release bundle. 2-second-test failure counts as severity 4.

---

## 3a. Design Quality Score (required)

Score every contracted screen separately at desktop and phone widths using the five 0-4 dimensions in the
[Design Quality Playbook](../../sithasodaisy5/references/design-quality-playbook.md): task clarity and hierarchy;
system coherence; product fit and distinction; layout and responsive craft; interaction and finish.
Cite visible screenshot evidence for any score below 4.

**Ship gate:** every dimension >= 3, average >= 3.5, and no severity-4/5 finding.
Also fail on any broken/missing asset, clipping, unexpected horizontal scroll, or unresolved critical console/resource error.
New product screens should target >= 4 for product fit and distinction.
Record `NOT RUN` when evidence is unavailable. Any failed gate triggers revision and a fresh capture within the three-pass limit.

**Coverage rule:** a dimension you could not inspect is `NOT ASSESSED`, never 0 and never 4.
Do not compute an average when any required dimension lacks coverage, and do not report a clean result for a scope you did not exercise.
State what was inspected and what was not.

---

## 4. Review Template (per screen)

```text
Screen: <page module>
Desktop capture: <path or NOT RUN>
Phone capture: <path or NOT RUN>
Build-Watch: <path or NOT RUN>
Coverage: <screens, states, viewports, and interactions inspected> | not inspected: <list>
Method: <capture/browser/viewport or source-only>
Critique pass #: <1 | 2 | 3>
Date: <date>

=== 2-Second Test ===
Primary task: <what the screen is for>
Dominant hierarchy: <element or UNCLEAR>
Next action: <obvious action or UNCLEAR>
Recognition over recall: <what the user must recognize>
Verdict: PASS (0-1 concern) / FAIL (2+ concerns)

=== Review Evidence ===
UX: <task clarity, information priority, choices, disclosure>
Visual craft: <approved route, product fit, composition, coherence>
Interaction: <feedback, focus, navigation, reachable controls, motion>
Accessibility: <contrast pairs, keyboard path, focus, names/roles, text scaling>
States: <contracted loading/populated/empty/error and applicable extended states>
Runtime: <console/resource issues or NONE; mark unobserved items NOT RUN>

=== Material Findings (max 3) ===
| Sev | Rule / DI | Visible evidence and user impact | Smallest correction |
|---|---|---|---|
| <0-5> | <rule> | <capture region and impact> | <specific fix> |

=== Design Quality Score (0-4; cite visible evidence) ===
| Dimension | Desktop | Phone | Evidence / fix when below 4 |
|---|---:|---:|---|
| Task clarity and hierarchy | <0-4> | <0-4> | <region and observation> |
| System coherence | <0-4> | <0-4> | <region and observation> |
| Product fit and distinction | <0-4> | <0-4> | <region and observation> |
| Layout and responsive craft | <0-4> | <0-4> | <region and observation> |
| Interaction and finish | <0-4> | <0-4> | <region and observation> |
Desktop average: <n>/4 | Phone average: <n>/4 | Gate: PASS / FAIL / NOT RUN
Broken asset / clipping / unexpected page overflow: NONE / <finding>

=== Verdict ===
REVISE / READY WITH FIXES / APPROVED / NOT RUN
Critique passes used: <n> / 3
```
## 5. Common Findings (Fix Ticket format)

### Severity 4 - Ship Blocker

| Symptom | Rule | Fix |
|---|---|---|
| Touch target < 48px | `RULE-INTERACT-001` / `NEG-012` | Add `.Classes = "min-h-12 min-w-12"` or wrap icon in sized button |
| No Empty state | `RULE-INTERACT-003` / `NEG-010` | Mount `SDUI5Empty` or dashed card with icon + CTA; set `.Visible = True` on zero-data branch |
| No Error state | `RULE-INTERACT-003` / `NEG-010` | Mount `SDUI5Alert(.Color="error")`; surface fetch exception |
| No Loading skeleton | `RULE-INTERACT-003` / `NEG-024` | Mount `SDUI5Skeleton` during fetch |
| Tab order broken | `RULE-XLATE-002` / `NEG-015` | Replace `<div onclick>` with `SDUI5Button` |
| Contrast fail on text | WCAG 1.4.3 / `NEG-027` | Switch to `*-content` pair; verify ratio >= 4.5:1 |
| Page renders blank | `RULE-LAYOUT-001` / `NEG-009` | Add the missing hierarchy level |
| Documented-only component without approval | `RULE-MOUNT-003` | Ask user, document approval, or pick alternative |
| Missing ModuleN= | `RULE-SETUP-003` / `NEG-029` | Add `ModuleN=pgXxx` + bump count |
| 2-second test fails (2+ items) | DI-11 | Revise per Lens A/B findings, re-capture |

### Severity 3 - Notable

| Symptom | Rule | Fix |
|---|---|---|
| Two primary CTAs | `NEG-013` | Demote one to `secondary`/`neutral`/`ghost` per Accent Rarity |
| Destructive without confirm | `RULE-INTERACT-004` / `NEG-014` | `app.ShowSwalConfirm(...)` async |
| No retry on error state | `NEG-035` | `SDUI5Button` re-invoking the load sub |
| Multiple jarring Loading states | `NEG-024` | One skeleton, hide other data |
| Hex on themed component breaks switching | `NEG-025` | Move brand color to theme CSS vars |
| Extended state undeclared but relevant | `RULE-INTERACT-003` | Declare in contract or implement |

### Severity 2 - UX Friction

| Symptom | Fix |
|---|---|
| Primary CTA below the fold / out of thumb zone | Reposition to scan-end |
| Form submit not last field | Reorder (RULE-INTERACT-005) |
| Tab order mismatches visual order | Fix component mount order |
| Loading flash on cached data | Skeleton min display time |

### Severity 1 - Cosmetic

| Symptom | Fix |
|---|---|
| Inconsistent spacing between similar elements | Same `gap-N` step |
| Color slightly off-theme | Re-check token assignment |
| Icon size inconsistent | One `Size` value across app |

---

## 6b. Optional Performance Gate (Lighthouse / Core Web Vitals)

If browser tooling is available, run a Lighthouse audit and record:
- LCP <= 2.5s, INP <= 200ms, CLS <= 0.1
- Performance score >= 90, Accessibility >= 100 (automated), Best Practices >= 95, SEO >= 95

These are advisory unless the contract declares performance requirements.

## 6. The Revision Loop

```text
CRITIQUE pass N
  |-- 2-second FAIL, design score gate FAIL, or severity >= 4 -> REVISE
  |     -> apply client-side fixes (re-edit pg*.bas; never lib .bas)
  |     -> re-run gates 5-8 -> RE-CAPTURE -> CRITIQUE pass N+1
  |-- severity 3 only -> READY WITH FIXES (tickets opened)
  \-- severity <= 2    -> APPROVED
After 3 failed passes -> human escalation, do not ship.
```

Each pass writes `UX-REVIEW-<date>.md` with pass number; the verdict block records passes used.

---

## References

- `design-intelligence.md` - DI-* decision doctrine + 2-second test
- `design-craft-guide.md` - optional visual craft techniques and framework-safe examples
- `chapters/` - Canonical scenario blueprints (ch01 to ch06)
- `ux-master-doctrine.md` - quantitative laws + state coverage + DoD
- `rules-enforcer.md` - every rule with severity rationale
- `negative-knowledge.md` - anti-pattern catalog (NEG-*)
- `page-architectures.md` - what "right" looks like per screen type
- `daisyui-compatibility.md` - semantic selection + web -> SDUI5 translation
- `screen-contract.template.md` - the contract this review audits against
- `../../../sd5-web-verify/references/visual-evidence.md` - optional machine-checkable receipt for captures, hashes, and blocked checks
