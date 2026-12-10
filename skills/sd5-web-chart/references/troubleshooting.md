# Troubleshooting Checklist (`SDUI5WebChart`)

1. **`Uses Error: 'BANano.Await(app.UsesWebCharts)' should be added`:**
   Call `BANano.Await(App.UsesWebCharts)` in `pgIndex.Initialize` before any `SDUI5WebChart.Initialize`.
2. **Chart stays blank / methods are ignored (`mElement = Null`):**
   Ensure `chart.ParentID` points to an already-mounted container and `BANano.Await(chart.AddComponent)` completed before `chart.BeginUpdate` and `AddDataSet`.
3. **Compile or runtime error calling `chart.setTitle(...)` / `chart.SetTitle(...)`:**
   Assign single-argument setters with `=` (`chart.Title = "..."`), never method syntax.
4. **`DisableScroll = True` fails or does nothing:**
   `DisableScroll` and `EnableScroll` are parameterless methods; invoke `chart.DisableScroll` / `chart.EnableScroll`.
5. **X-axis labels appear at the top instead of the bottom:**
   `XAxisPosition` defaults to `"top"` (`XAXIS_TOP`). Set `chart.XAxisPosition = chart.XAXIS_BOTTOM` explicitly.
6. **Crowded numbers appear on every bar/point:**
   `DrawValues` defaults to `True`. Set `chart.DrawValues = False`, or rotate/shrink with `ValueAngle` and `ValueFontSize`.
7. **Pie chart renders with a donut hole:**
   `IsDonut` defaults to `True` (`HoleRadius = 50`). Set `chart.IsDonut = False` (or `chart.DrawHoleEnabled = False`) for a solid pie.
8. **Chart overflows card or causes horizontal page scroll in `SDUI5Row` / `SDUI5Column`:**
   Add `colChart.Classes = "min-w-0"`, keep `chart.Width = "100%"`, set explicit `chart.Height` (e.g. `"400px"`), and set `body` to `w-full` (`RemoveClass("h-screen").RemoveClass("w-screen").AddClass("w-full")`) so vertical scrollbars avoid `100vw` desktop overflow. Use `card.BodyClasses = "p-3 sm:p-5 gap-0"`.
9. **Previous theme, limit lines, or chart type leaks after switching charts:**
   Call `chart.ResetProperties` (and `chart.ClearData` if needed) before `chart.BeginUpdate`. `ClearValues` only clears data; `ClearData` keeps visual styling.
10. **Theme overrides custom `Palette`, `LegendEnabled`, or `AllowZoom`:**
    Apply `chart.Theme = ...` / `chart.Apply*Theme` first, then apply overrides afterward (`THEME_NIGHTFALL` and `THEME_NIGHTFALL_DARK` disable zoom/drag and hide the legend).
11. **`RingCenterImage` shows nothing or logs 404:**
    In B4J/BANano, set `chart.RingCenterImage = "./assets/clock.png"` (or `chart.SetCenterImage("./assets/clock.png", 64)`) with the image in `Files/`, NOT `LoadBitmap(...)`.
12. **Scatter or bubble chart renders only one point or wrong order:**
    Add entries in ascending X order via `AddDataSetEntry(ds, x, y)` / `AddDataSetBubble(ds, x, y, size)`.
13. **Candlestick values look wrong:**
    Preserve exact parameter order: `AddDataSetCandle(ds, high, low, open, close)`.
14. **Data labels collide with `ValueAngle` vs `XLabelAngle`:**
    `XLabelAngle` rotates category axis ticks; `ValueAngle` rotates point/bar data labels.
15. **Limit-line label overlaps the last bar/point label:**
    Set `chart.LimitLinePosition = chart.LIMIT_LINE_POS_LEFT_TOP` or call `AddLimitLinePosition` with `LIMIT_LINE_POS_LEFT_*`.
16. **Duplicate title rows on card and chart:**
    Use either `SDUI5Card.Title` (`Chart.ShowTitle = False`) or `Chart.ShowTitle = True` (`card.TitleVisible = False`), never both.
17. **Realtime timer keeps firing after leaving the page:**
    Store `ActiveTimerId = app.SetInterval(...)` and call `BANano.Window.RunMethod("clearInterval", Array(ActiveTimerId))` in `Cleanup` at the top of `Show` and page transitions.
18. **`GetBitmap` / `ExportToPng` / `SaveToDownloads` confusion vs B4A:**
    On web, `GetBitmap`, `ExportToPng`, and `ToDataURL` return a `data:image/...` `String`, and `SaveToDownloads` triggers a browser file download.
19. **Double-checking dual-axis scales:**
    Verify `ShowRightAxis = True` and `SetDataSetAxis(ds, "left" / "right")`; avoid dual axes when two aligned single-scale charts prevent false visual correlation. Also note `AxisPrefix`/`AxisSuffix` apply to both axes in `CHART_COMBO`, so encode separate units cleanly in `AddBarDataSet` / `AddLineDataSet` legend names and subtitles rather than setting one axis's unit suffix globally.
20. **Verify library version at runtime:**
    Log `chart.GetVersion` (returns `"SithasoWebCharts 2.0 / Chart.js 4.6.3"`).
21. **Literal `"Card Content"` or broken `./assets/mashy.jpg` on host `SDUI5Card`:**
    `SDUI5Card` defaults `Content = "Card Content"` and `Image = "./assets/mashy.jpg"`. Explicitly set `card.Content = ""`, `card.Image = ""`, `card.ImageVisible = False` on chart wrapper cards.
22. **Chart `Title` truncated to `"H..."` or vanished on `390px` mobile next to `BadgeText`:**
    `.b4x-badge` is `20px` bold with `flex-shrink: 0`. Move chart title/subtitle/badge out to a responsive `SDUI5Row` (`colHdrTitle` `Size="12", SizeSm="8"` + `colHdrBadge` `Size="12", SizeSm="4"`) above the chart (`Chart.ShowTitle = False`, `ShowSubtitle = False`, `BadgeText = ""`). Do NOT put `flex flex-wrap` directly on `SDUI5Row` (which emits `grid grid-cols-12`) without wrapping children in `SDUI5Column`.
23. **Radar (`CHART_RADAR`) outer ring renders `120` despite `AxisMaximum = 100`:**
    With `ForceLabels = False` (default), `SithasoWebCharts` pushes an extra tick step past `AxisMaximum`. Set `chart.ForceLabels = True` alongside `AxisMinimum = 0`, `AxisMaximum = 100`, `LabelCount = 6`.
24. **Initial desktop `<canvas>` looks horizontally stretched/blurry inside CSS grids before resize:**
    `<sithaso-web-chart>` has no `ResizeObserver`. If `EndUpdate` runs before the parent DaisyUI grid/card settles width, schedule a 60ms post-mount `BANano.Window.SetTimeout(BANano.CallBack(Me, "OnPostRender", Null), 60)` calling `chart.Refresh`.
25. **Horizontal `CHART_BAR` (`Ranking`) cuts top/bottom bars (#1 / #N) in half, plots #1 at bottom, or clips labels:**
    Set `chart.FitBars = True` (`False` injects `offset: false` and slices edge bars on `CHART_BAR`/`CHART_COLUMN`). Reverse-feed entries (or `InvertedY = True`), set `AxisMaximum` + offsets, and use `SetAxisLabelSize(8)` on `< 640px`.
26. **`SDUI5Stat` compile error `Unknown member: width`:**
    `SDUI5Stat` does not implement `.Width`; use `stat.Classes = "w-full"` instead.
27. **Realtime chart (`AddRealtimeEntry` / sliding window) coerces string `HH:MM:SS` labels or grows unbounded:**
    Manage bounded `mLabels`/`mValues` `List`s capped at `MAX_POINTS` (`RemoveAt(0)`) and apply them inside `BeginUpdate` -> `ClearData` -> `AddDataSet` -> `AddLabels` -> `AddValues` -> `EndUpdate` with `Animate = False`.
28. **`WebCharts not fully loaded...` or `beginUpdate is not a function` at runtime despite `App.UsesWebCharts`:**
    Verify `scripts/SithasoWebCharts.min.js` exists in the published app output; if missing, add `./assets/SithasoWebCharts.min.js_FL` to `SithasoDaisy5.dependsOn` and rebuild `SithasoDaisy5.b4xlib`.
