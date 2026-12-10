# B4J Web Chart Developer Mode (`SDUI5WebChart`)

## Mission

Implement a chart specification as clean, source-grounded B4J/BANano code using `SDUI5WebChart` and SithasoDaisy5 layout components. Build from requirements and verified wrapper APIs—not by copying numbered demos blindly.

## Source Inspection Before Code

1. Inspect the app's `.b4j`, `pgIndex.bas`, and target page module (`Sub Show`, `Process_Globals`, `Cleanup`).
2. Confirm `BANano.Await(App.UsesWebCharts)` is called in `pgIndex.Initialize`.
3. Verify every `SDUI5WebChart` property, constant, method, and event against [SDUI5WebChart.md](../../../sithasodaisy5/components/SDUI5WebChart.md) and [web-api-catalog.md](../web-api-catalog.md).
4. Consult `C:\b4a\workspace\B4XChartKick\demo\banano\modExamples1..4.bas` only as targeted API evidence when needed.

## Implementation Procedure

1. Read [banano-module-structure.md](../banano-module-structure.md) and confirm `Process_Globals` `'ignore` suffixes, `ClearPageView`, `SDUI5Column` `min-w-0`, and ASCII string literals.
2. Mount `SDUI5WebChart` inside its parent (`card.ContentAt` or container) using `Initialize`, `ParentID`, `Width`, `Height`, and `BANano.Await(chart.AddComponent)`. Never call `DesignerCreateView`.
3. Configure and populate data inside `chart.BeginUpdate` / `chart.EndUpdate` using the DataSet API exclusively (`AddDataSet`, `AddLabels`, `AddValues`, and typed entry methods).
4. Assign single-argument properties with `=` (`chart.Title = "..."`), never `.setTitle(...)` or `.SetTitle(...)`.
5. Use named constants (`CHART_*`, `XAXIS_*`, `LEGEND_*`, `THEME_*`, `MODE_*`, `EASING_*`) instead of raw enum integers.
6. Override conflicting defaults explicitly (`XAxisPosition = chart.XAXIS_BOTTOM`, `DrawValues = False`, `IsDonut = False` for solid pie). Omit default-valued properties unless overriding a `Theme` preset or prior state.
7. When reusing a mounted chart instance across types or themes, call `chart.ResetProperties` (and `chart.ClearData`) before `chart.BeginUpdate`.
8. Wire exact `#Event:` signatures (`Private Sub chart_ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float) 'ignore`).
9. For realtime feeds, use `app.SetInterval` with bounded `MaxVisiblePoints` and stop the interval in `Cleanup` via `clearInterval`.

## API & Syntax Guardrails

- Preserve typed entry order:
  - Scatter: `AddDataSetEntry(ds, x, y)` (ascending X).
  - Bubble: `AddDataSetBubble(ds, x, y, size)`.
  - Candlestick: `AddDataSetCandle(ds, high, low, open, close)`.
  - Stacked: `StackLabels = Array(...)` + `AddDataSetStack(ds, Array(...))`.
- Use CSS hex colors (`"#FF2FB4B6"`) or `0` (auto-palette), not B4A `Colors.RGB(...)`.
- Use `./assets/<name>` URLs for `RingCenterImage` / `SetCenterImage`, not `LoadBitmap`.
- Use `SaveToDownloads` / `ToDataURL` / `GetBitmap` for web image export.
- Never invent Chart.js options or B4A-only properties (`#AdditionalJar`, `dip`, `Sub Globals`).

## Output Contract

Report:
- Chart specification and assumptions.
- B4J/BANano module placement (`pgIndex.bas`, page module, builder subs, `Cleanup`).
- Verified `SDUI5WebChart` properties, methods, constants, and events used.
- Validation status separated honestly: source-reviewed, B4JBuilder-compiled, browser-rendered, and visually audited.
