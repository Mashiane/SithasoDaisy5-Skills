# Chart Craft, `SDUI5Card` Embedding & Anti-Slop Review

Scope: `SDUI5WebChart` inside SithasoDaisy5 web apps (`SDUI5Card`, `SDUI5Container`, `SDUI5Row`/`SDUI5Column`).
Use this guide to elevate API-correct charts into clear, accessible web visualizations and run bounded visual triage.

## 1. Review & Critique Modes

| Mode | When to use | May edit code? |
|---|---|---|
| **audit** | User asks what looks wrong or requests a review | **No** (report only) |
| **polish** | User asks to tighten or elevate an existing chart | **Yes**, strictly within scope |
| **review** | Pre-release visual gate on new charts/dashboards | **Yes**, through the fix loop |
| **distill** | Chart works but feels heavy, cluttered, or redundant | **Yes**, subtractive removal only |

Triage rules:
1. Cap findings at **at most three** material defects ranked by impact on analytical reading and responsive layout.
2. Cite observed evidence (viewport, clipped label, overflow, duplicate header, scale distortion) plus the minimal fix.
3. Audit does not rewrite; polish does not redesign chart family or data contracts.

## 2. Chart Creative Brief (Dashboards & Customer-Facing Charts)

```text
Viewer Question & Takeaway:
Visual Route (pick 1): Match host DaisyUI theme tokens (Editorial Light / Nightfall Telemetry / High-Contrast Dark).
Hero Moment: Primary chart or focal highlight answering the question in the first viewport.
Palette Roles: Primary series, comparison series, neutral grid/muted chrome, alert/target hue.
Responsive Layout Plan: Desktop grid (min-w-0) + mobile height budget, legend placement, scroll ownership.
Explicit Exclusions: Clutter omitted (3D, dense vertical grids, duplicate card/chart titles, crowded point values).
```

## 3. Modern Web Chart Craft (Beyond Bare Defaults)

Never treat a single preset theme as a blind default. Match the host DaisyUI palette or choose an explicit theme first, then override conflicting defaults (`XAxisPosition` defaults to `XAXIS_TOP`, `DrawValues` defaults to `True`, `IsDonut` defaults to `True`, `LegendEnabled` defaults to `LEGEND_SHOW`):

### Clean Trend Line / Area Craft

```b4x
chart.BeginUpdate
chart.Palette = "#0F766E,#EA580C"
chart.DrawAxisLine = False
chart.DrawXGrid = False
chart.GridColor = "#FFE2E8F0"
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.DrawValues = False
chart.LineWidth = 3
chart.LineMode = chart.MODE_HORIZONTAL_BEZIER
chart.FillGradient = True
chart.PillMarkerEnabled = True
chart.AvoidFirstLastClipping = True
chart.LegendEnabled = chart.LEGEND_HIDE
Dim ds As Int = chart.AddDataSet("Revenue", 0)
chart.SetDataSetFillVisible(ds, True)
chart.AddLabels(Array("Jan", "Feb", "Mar", "Apr", "May", "Jun"))
chart.AddValues(ds, Array(42, 49, 46, 58, 63, 74))
chart.EndUpdate
```

Use `MODE_HORIZONTAL_BEZIER` or `MODE_CUBIC_BEZIER` only when smoothing does not fabricate peaks or hide step changes; keep `MODE_LINEAR` for exact readings.

### Column Chart with Focal Highlight

```b4x
chart.BeginUpdate
chart.ApplyPastelTheme
chart.ChartType = chart.CHART_COLUMN
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.BarCornerStyle = chart.BAR_CORNER_TIP
chart.BarCornerRadius = 8
chart.FitBars = True
chart.DrawValues = False
chart.PillMarkerEnabled = True
Dim ds As Int = chart.AddDataSet("Orders", 0)
chart.AddLabels(Array("Mon", "Tue", "Wed", "Thu", "Fri", "Sat"))
chart.AddValues(ds, Array(18, 24, 21, 36, 29, 32))
chart.SetDataSetColors(ds, Array("#FFCBD5E1", "#FFCBD5E1", "#FFCBD5E1", "#FF405980", "#FFCBD5E1", "#FFCBD5E1"))
chart.EndUpdate
```

## 4. `SDUI5Card` + `SDUI5Row` / `SDUI5Column` Embedding

When hosting `SDUI5WebChart` inside `SDUI5Card` (pattern verified in `pgHome.bas`, `pgViewer.bas`, and the 12-app BANano benchmark suite):
- Always clear card placeholder defaults (`card.Content = ""`, `card.Image = ""`, `card.ImageVisible = False`, `card.TitleVisible = False`, `card.ActionsVisible = False`), and use responsive padding (`card.BodyClasses = "p-3 sm:p-5"`) so `390px` mobile charts do not lose 48px of width to DaisyUI's default `p-6`.
- Put `colChart.Classes = "min-w-0"` on grid/flex columns so `<sithaso-web-chart>` shrinks properly below desktop widths.
- **Avoid `<sithaso-web-chart>` header squeeze on mobile:** Inside `<sithaso-web-chart>`, `.b4x-badge` is styled at `20px` bold with `flex-shrink: 0` while `.b4x-title` uses `white-space: nowrap; text-overflow: ellipsis;`. Long `BadgeText` strings (e.g. `"Illustrative Sample Data"`) crush or hide `Chart.Title` at `390px`.
- Either omit `Chart.BadgeText` and render the header + `SDUI5Badge` in a 12-col host `SDUI5Row` (`colHdrTitle` `Size="12", SizeSm="8"` + `colHdrBadge` `Size="12", SizeSm="4", Classes="flex sm:justify-end items-start"`) with `Chart.ShowTitle = False` / `Chart.ShowSubtitle = False`, OR keep in-chart `Title <= 24 chars` without a wide `BadgeText`.
- On single-page chart apps without a navigation drawer, set `appnavbar.HasBurger = False` in `pgIndex.bas` and keep `UpdateTitle(...)` concise (`<= 24 chars`) so `390px` mobile headers do not overflow.
- Use `chart.ParentID = cardChart.ContentAt` and explicit CSS height (`chart.Height = "420px"`).
- When charts mount inside complex multi-column grids or full-width horizontal rankings (`CHART_BAR`), call `BANano.Window.SetTimeout(BANano.CallBack(Me, "RefreshCharts", Null), 60)` -> `chart.Refresh` if initial flex/grid widths settle after synchronous `EndUpdate`.

```b4x
colChart.Initialize(Me, "colChart", "colChart")
colChart.ParentID = rowSplit.ID
colChart.Size = "12"
colChart.SizeLg = "7"
colChart.Classes = "min-w-0"
BANano.Await(colChart.AddComponent)

cardChart.Initialize(Me, "cardChart", "cardChart")
cardChart.ParentID = colChart.ID
cardChart.Width = "full"
cardChart.Border = True
cardChart.Shadow = "sm"
cardChart.Rounded = "xl"
cardChart.TitleVisible = False
cardChart.ActionsVisible = False
cardChart.Classes = "bg-base-100 border-base-300"
BANano.Await(cardChart.AddComponent)

chartViewer.Initialize(Me, "chartViewer", "chartViewer")
chartViewer.ParentID = cardChart.ContentAt
chartViewer.Width = "100%"
chartViewer.Height = "420px"
BANano.Await(chartViewer.AddComponent)
```

## 5. Visual Quality Gate (0–4 Rubric)

- **0–1 (Fail):** Clipped titles/labels, horizontal page overflow, duplicate headers, blank/collapsed canvas, or misleading axis/baseline.
- **2 (Acceptable):** Legible data, honest scales, responsive container with zero overlap.
- **3–4 (Ship):** Clear visual hierarchy, intentional palette roles, restrained grid/chrome, crisp desktop + mobile viewports.
