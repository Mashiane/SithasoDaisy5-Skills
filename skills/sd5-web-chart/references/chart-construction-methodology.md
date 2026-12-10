# Independent Chart Construction Methodology (`SDUI5WebChart`)

Use this six-stage workflow whenever building a new `SDUI5WebChart` view or dashboard from requirements—even when no numbered demo matches.

## Stage 1 — Environment and `UsesWebCharts` Setup

Inspect before writing code:
- B4J project file (`.b4j`), `pgIndex.bas`, and `SithasoDaisy5` library version (`SDUI5WebChart.GetVersion` returns `"SithasoWebCharts 2.0 / Chart.js 4.6.3"`).
- Verify `BANano.Await(App.UsesWebCharts)` is awaited in `pgIndex.Initialize` before any `SDUI5WebChart.Initialize`.
- Inspect target page module, parent host (`SDUI5Card`, `SDUI5Container`, `SDUI5Row`/`SDUI5Column`), and any active timers.
- Confirm any custom assets (`RingCenterImage` icons, favicons) exist in `Files/` and are referenced as `./assets/<name>`.

## Stage 2 — Requirements and Analytical Rules

Capture the implementation brief:
- Viewer question and primary decision (trend, comparison, part-to-whole, distribution, relationship, progress, OHLC).
- Data grain, X semantics (category, ordered time, or numeric coordinate), measures, units, precision, and sign conventions.
- Missing/null/zero semantics, ordering, cardinality, and expected update model (static, refreshable, or streaming).
- Responsive layout targets (desktop `1440x900`, tablet `768x1024`, mobile `390x844`) and empty/loading/error states.
- Non-negotiables: DataSet API exclusively, single-arg setters via `=`, named constants, explicit override of conflicting defaults (`XAxisPosition`, `DrawValues`, `IsDonut`), and ASCII string literals.

## Stage 3 — Chart Design and Responsive Architecture

Consult [chart-selection.md](chart-selection.md) and define:
1. Chart family and why it beats alternatives.
2. X-axis type, ordering, and label strategy.
3. Y-axis measure, units, baseline (`AxisMinimum`), formatting (`AxisPrefix`/`AxisSuffix`, `Decimals`, `ThousandSeparator`).
4. Dataset plan: names, series colors/palette roles, axis assignment (`"left"` / `"right"`), stack semantics.
5. Header/legend strategy: built-in `Title`/`Subtitle`/`BadgeText` vs host `SDUI5Card` header (never duplicate both).
6. Empty (`NoDataText`), loading (`Loading` / `LoadingText`), and error states.
7. Interaction model (`AllowZoom`, `DragEnabled`, `ValueSelected`, `DisableScroll`).

## Stage 4 — B4J/BANano Implementation Architecture

Plan code placement before editing:
- `pgIndex.bas`: `BANano.Await(App.UsesWebCharts)`.
- Page module `Process_Globals`: `'ignore` suffixed globals (`chartMain`, `cardChart`, `ActiveTimerId`).
- Page `Show`: `BANano.Await(app.ClearPageView)` -> mount `SDUI5Container`/`SDUI5Row`/`SDUI5Column` (`min-w-0`) -> mount `SDUI5Card` -> mount `SDUI5WebChart` (`Width = "100%"`, `Height = "420px"`, `BANano.Await(chart.AddComponent)`).
- Data builder helper (`BuildChart` / `RefreshChart`): keep data normalization separate from view creation; wrap configuration in `BeginUpdate` / `EndUpdate`; call `ResetProperties` before reusing the same chart for another type or theme.
- Timer `Cleanup`: clear `ActiveTimerId` via `BANano.Window.RunMethod("clearInterval", Array(ActiveTimerId))` on page switch.

## Stage 5 — `SDUI5WebChart` API Verification

Verify every member against [SDUI5WebChart.md](../../sithasodaisy5/components/SDUI5WebChart.md) and [web-api-catalog.md](web-api-catalog.md):
- Exact spelling, parameter types, and argument order:
  - Scatter: `AddDataSetEntry(ds, x, y)` (ascending X).
  - Bubble: `AddDataSetBubble(ds, x, y, size)`.
  - Candlestick: `AddDataSetCandle(ds, high, low, open, close)`.
  - Stacked: `StackLabels = Array(...)` + `AddDataSetStack(ds, Array(...))`.
- Use `=` for property setters (`chart.Title = "..."`), never `.setTitle(...)`.
- Confirm DaisyUI/web differences: CSS hex colors (`"#FF..."`), `./assets/...` URL for `RingCenterImage`, `SaveToDownloads` for browser export.

## Stage 6 — Compile, Runtime, and Visual Validation

Never claim "tested" from source inspection alone. Report each check separately:
1. Static check: `sd5-web-verify` pre-scan / conformance.
2. Compile check: B4JBuilder + BANano transpilation (`conversion finished!`).
3. Browser runtime check: 0 JS console errors, 0 failed network assets, `<sithaso-web-chart>` and `<canvas>` mounted with non-zero box.
4. Visual quality review: desktop and mobile viewports checked against [chart-craft-and-anti-slop.md](chart-craft-and-anti-slop.md) and [professional-chart-review.md](professional-chart-review.md).
