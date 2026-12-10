# Chart Auditor Mode (`SDUI5WebChart`)

## Mission

Audit a `SDUI5WebChart` implementation for API conformance, data/analytical integrity, responsive web UX, and BANano lifecycle safety. Pair with [chart-craft-and-anti-slop.md](../chart-craft-and-anti-slop.md) for bounded visual triage (`audit` / `polish` / `review` / `distill`, max 3 material findings).

## Audit Sequence

### 1. Environment & Asset Setup
- Confirm `BANano.Await(App.UsesWebCharts)` runs before any `SDUI5WebChart.Initialize`.
- Confirm parent `AddComponent` is awaited before `chart.AddComponent`, and `DesignerCreateView` is never called from app code.
- Confirm any `RingCenterImage` asset exists in `Files/` and uses `./assets/<name>`.

### 2. Wrapper API Conformance
- Verify every constant, property, method, and event against `SDUI5WebChart.bas` / [SDUI5WebChart.md](../../../sithasodaisy5/components/SDUI5WebChart.md).
- Flag `.set*` / `.Set*` calls on single-argument properties (must use `=`), or `=` assignment on parameterless methods (`DisableScroll`, `EnableScroll`).
- Flag B4A-only leakage (`Colors.RGB`, `LoadBitmap`, `dip`, `#AdditionalJar`, `Sub Globals`, `Activity.AddView`).
- Enforce DataSet API exclusivity (`AddDataSet`, `AddLabels`, `AddValues`, typed entry methods) and argument order (`AddDataSetCandle(ds, high, low, open, close)`).
- Flag unexplained magic integers where `CHART_*` / `XAXIS_*` / `LEGEND_*` / `THEME_*` constants exist.

### 3. Data & Analytical Integrity
- Verify label/value alignment, series indices, ascending scatter/bubble X order, and preserved negative values.
- Check bar/column baselines (`AxisMinimum = 0`), justified dual-axis units (`ShowRightAxis = True`), gauge denominators (`0`–`100`), and shared normalization across comparable panels.

### 4. Responsive Web & Mobile UX
- Check `SDUI5Column` has `Classes = "min-w-0"` and `chart.Width = "100%"` with explicit `Height` so desktop (`1440x900`) and mobile (`390x844`) have zero horizontal overflow.
- Check for duplicate `SDUI5Card.Title` + `Chart.Title` headers, clipped axis/value labels, or unreadable legend crowding.
- Check color contrast and non-color encoding (labels, units, tooltips/events).

### 5. Lifecycle & Performance
- Confirm `BeginUpdate` / `EndUpdate` wrap configuration and population.
- When reusing a mounted chart across types or themes, confirm `ResetProperties` runs first.
- For realtime charts, confirm bounded `MaxVisiblePoints`, sensible `app.SetInterval` cadence, and `clearInterval` cleanup on page switch.

## Severity & Finding Format

Severities: **Critical** (runtime crash, missing `UsesWebCharts`, corrupted data/scale), **High** (broken chart/series, lifecycle leak, B4A API error), **Medium** (layout overflow, readability/contrast defect), **Low** (style/naming cleanup), **Info** (unverified runtime gap).

For each finding report: Severity, file/sub/line, verified source evidence, failure impact, and minimal fix. Never claim compile or browser validation unless actually executed.
