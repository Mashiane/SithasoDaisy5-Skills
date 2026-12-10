---
name: sd5-web-chart
description: Build, style, audit, and troubleshoot interactive web charts in B4J/BANano with SithasoDaisy5 SDUI5WebChart (SithasoWebCharts 2.0 / Chart.js 4.6.3). Use for line, area, column, bar, pie/donut, scatter, bubble, radar, combo, candlestick, polar-area, and radial gauge charts.
metadata:
  category: visualization
  triggers: SDUI5WebChart, sithasowebcharts, web chart, chartkick, banano chart, chartjs, line chart, column chart, bar chart, pie chart, donut chart, radial gauge, candlestick chart, combo chart, radar chart
---

# SDUI5WebChart Coding Skill

Use this skill whenever a task creates, styles, updates, reviews, or troubleshoots a chart with `SDUI5WebChart` in SithasoDaisy5 (B4J/BANano).

## Companion Skills

- **`sithasodaisy5`** — provides `SDUI5App`, `SDUI5Card`, `SDUI5Row`/`SDUI5Column`, theme tokens, and the [SDUI5WebChart component reference](../sithasodaisy5/components/SDUI5WebChart.md).
- **`sd5-web-verify`** — runs static conformance checks, B4JBuilder compilation, and browser runtime verification.
- **`b4x`** (`Jerryk133/b4x-skill`) — provides foundational B4X language syntax and scoping rules.

## Core Lifecycle Contract (Mandatory)

1. Load the bundled chart library once in `pgIndex.Initialize`:
   `BANano.Await(App.UsesWebCharts)` (without it, `SDUI5WebChart.Initialize` throws `Uses Error`).
2. Initialize, configure container sizing, and mount via `AddComponent`:
   never call `DesignerCreateView` from app code.
3. Configure chart properties and populate series inside `BeginUpdate` / `EndUpdate`.
4. Assign single-argument setters with `=` (`chart.Title = "..."`, `chart.DrawValues = False`),
   never `.setTitle(...)` or `.SetTitle(...)`. Reserve parentheses for actions and multi-arg methods.

```b4x
' 1. In pgIndex.Initialize (once per app):
BANano.Await(App.UsesWebCharts)

' 2. Mount SDUI5WebChart inside a host container (e.g. card.ContentAt):
Dim chart As SDUI5WebChart
chart.Initialize(Me, "chart", "chart")
chart.ParentID = card.ContentAt
chart.Width = "100%"
chart.Height = "400px"
BANano.Await(chart.AddComponent)

' 3. Configure and populate via DataSet API:
chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.FitBars = True
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.DrawValues = False
chart.Title = "Monthly Visitors"
chart.ShowTitle = True
chart.XTitle = "Month"
chart.YTitle = "Visitors"
chart.AxisMinimum = 0
Dim ds As Int = chart.AddDataSet("Visitors", 0)
chart.AddLabels(Array("Jan", "Feb", "Mar", "Apr", "May", "Jun"))
chart.AddValues(ds, Array(12, 19, 15, 28, 24, 35))
chart.EndUpdate
```

## Data API — DataSet API Exclusively

All chart series and data points use the DataSet API (`AddDataSet`, `AddLabels`, `AddValues`, and typed entry methods):

- `AddDataSet(Name, Color)` returns `DataSetIndex` (`0` picks the next palette color; CSS hex `"#FF..."` or ARGB int sets explicit color).
- `AddLabels(Labels)` / `AddLabel(Label)` supply category labels.
- `AddValues(DataSetIndex, Values)` supplies numeric values.
- Typed entries: `AddDataSetEntry` (scatter X, Y), `AddDataSetBubble` (X, Y, Size),
  `AddDataSetCandle` (High, Low, Open, Close), `AddDataSetStack` (stack segments), `AddMapEntries` (map X -> Y).
- Combo layers: `AddBarDataSet`, `AddLineDataSet`, `AddScatterDataSet`, `AddCandleDataSet`, `AddBubbleDataSet`.
- Realtime: `AddRealtimeValue(Value, SeriesIndex, MaxVisiblePoints)`, `AddRealtimeEntry(X, Y, SeriesIndex, MaxVisiblePoints)`.

See [DataSet API Cookbook](references/dataset-api-cookbook.md).

## Reusing a Chart Instance — `ResetProperties` First

One `SDUI5WebChart` instance can render multiple chart types or configurations:

1. `chart.ResetProperties` (restores defaults, resets `ChartType`, clears data/labels/limit lines/custom legend while keeping the mounted DOM element).
2. `chart.ClearData` if needed when only clearing series/labels before repopulating, or `chart.ClearValues` for a data-only refresh of the same chart.
3. `chart.BeginUpdate` -> set `ChartType` and properties -> add datasets -> `chart.EndUpdate`.

## B4J / BANano Rules (Mandatory Before Code)

- Suffix component/app globals with `'ignore` (`Private app As SDUI5App 'ignore`).
- Call `BANano.Await(app.ClearPageView)` before building a page and clean up active `app.SetInterval` timers on page exit.
- Wrap charts inside `SDUI5Column` with `Classes = "min-w-0"` so Chart.js canvas resizing works inside flex/grid layouts.
- Save `.bas` files UTF-8 without BOM and keep string literals ASCII (use `Chr(8594)`, `Chr(176)` for symbols).
- Never invent raw Chart.js calls or B4A-only APIs (`LoadBitmap`, `#AdditionalJar`, `dip`, `Sub Globals`).

See [B4J/BANano Module Structure](references/banano-module-structure.md).

## Guided Workflow & Operating Modes

For substantial chart or dashboard tasks, follow the 6 stages in [Chart Construction Methodology](references/chart-construction-methodology.md):

1. Environment & `UsesWebCharts` setup
2. Requirements & analytical rules
3. Chart design & responsive layout architecture
4. B4J/BANano implementation architecture
5. `SDUI5WebChart` API & syntax verification
6. Build, browser render, console, and visual quality review

Operating modes in `references/modes/`:

- [Chart Architect](references/modes/chart-architect.md) — analytical intake, chart family choice, layout spec.
- [B4J Web Chart Developer](references/modes/b4j-web-chart-developer.md) — first-principles B4J/BANano implementation.
- [Chart Auditor](references/modes/chart-auditor.md) — API conformance, data/analytical integrity, UX, lifecycle audit.

## Reference Library (Load On Demand)

- [Web API Catalog](references/web-api-catalog.md) and full [SDUI5WebChart Component Doc](../sithasodaisy5/components/SDUI5WebChart.md)
- [Verified API Patterns](references/verified-api-patterns.md)
- [Chart Selection](references/chart-selection.md)
- [Axes, Labels & Formatting](references/axes-and-formatting.md)
- [Radial, Polar, Pie & Radar](references/radial-and-gauges.md)
- [Themes & Visual Systems](references/themes.md)
- [Interactions, Gestures & Animation](references/interactions.md)
- [Chart Craft & Anti-Slop Review](references/chart-craft-and-anti-slop.md)
- [Professional Chart Review](references/professional-chart-review.md)
- [Production Workflows](references/production-workflows.md)
- [Troubleshooting](references/troubleshooting.md)
- [133 BANano Demo Examples Index](references/example-index.md)

## Source of Truth (Authority Order)

1. Framework source: `C:\b4j\workspace\0SithasoDaisy5\SDUI5WebChart.bas`, `Files\SithasoWebCharts.min.js` (`SithasoWebCharts 2.0 / Chart.js 4.6.3`), and `SDUI5App.bas` (`UsesWebCharts`).
2. Working BANano demo: `C:\b4a\workspace\B4XChartKick\demo\banano\` (`SithasoDaisy5WebCharts.b4j`, `pgIndex.bas`, `pgViewer.bas`, `modExamples1.bas`–`modExamples4.bas`).
3. Component reference: [SDUI5WebChart.md](../sithasodaisy5/components/SDUI5WebChart.md).
4. Curated guides in `references/`.
