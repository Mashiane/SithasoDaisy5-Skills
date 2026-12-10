# Verified API Patterns (`SDUI5WebChart`)

Patterns below are verified against `SDUI5WebChart.bas`, `SithasoWebCharts.min.js`, and the 133 working modules in `C:\b4a\workspace\B4XChartKick\demo\banano`.

## 1. Load Asset, Initialize, and Mount (`AddComponent`)

```b4x
' In pgIndex.Initialize:
BANano.Await(App.UsesWebCharts)

' In a page Show sub (after parent AddComponent):
Dim chart As SDUI5WebChart
chart.Initialize(Me, "chart", "chart")
chart.ParentID = cardChart.ContentAt
chart.Width = "100%"
chart.Height = "420px"
BANano.Await(chart.AddComponent)
```

- `SDUI5WebChart.Initialize` calls `BANano.DependsOnAsset("SithasoWebCharts.min.js")` and throws if `App.UsesWebCharts` was not awaited first.
- Never call `DesignerCreateView` directly from app code; `AddComponent` resolves `#ParentID` and mounts `<sithaso-web-chart>`.

## 2. Property Assignment vs Method Syntax

In `0SithasoDaisy5Skills`, single-argument `set<Prop>` accessors are B4J property setters:

```b4x
' Correct: property assignment for single-argument setters
chart.Title = "Monthly Visitors"
chart.AllowZoom = False
chart.DrawValues = False

' Correct: method calls for parameterless actions and multi-arg methods
chart.BeginUpdate
chart.DisableScroll
chart.EnableScroll
chart.SetDataSetAxis(ds1, "right")
chart.SetExtraOffsets(8, 8, 16, 8)
chart.EndUpdate
```

Never write `chart.setTitle("...")` or `chart.SetTitle("...")`, and never write `chart.DisableScroll = True`.

## 3. Flexible `ChartType`, `Theme`, `Palette`, and `StackLabels`

- `ChartType` resolves either a `CHART_*` constant (`0`–`10`) or a string (`"line"`, `"column"`, `"bar"`, `"pie"`, `"donut"`, `"scatter"`, `"bubble"`, `"radar"`, `"combo"`, `"candle"`, `"polar-area"`, `"radial"`).
- `Theme` resolves either a `THEME_*` constant (`0`–`6`) or a string (`"default"`, `"nightfall"`, `"nightfall-dark"`, `"material"`, `"pastel"`, `"cyberpunk"`, `"liberty"`).
- `StackLabels` accepts `Array("Product", "Services")`, a `List`, or a comma-separated string.
- `Palette` accepts a comma/pipe-separated string (`"#0F766E,#EA580C"`) or `Array(...)` / `List`.

## 4. Combo Layers & `DrawOrder`

Example `011` and `124` use `CHART_COMBO` with `AddBarDataSet`, `AddLineDataSet`, `AddScatterDataSet`, and `DrawOrder = "BAR,SCATTER,LINE"` (comma-separated subset of `BAR`, `BUBBLE`, `LINE`, `SCATTER`, `CANDLE`).

## 5. Dual Y-Axis (`Build132` & `Build037`)

```b4x
chart.BeginUpdate
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.DrawValues = False
chart.ShowRightAxis = True
chart.YTitle = "Temperature (" & Chr(176) & "C)"
Dim ds0 As Int = chart.AddDataSet("Temperature " & Chr(176) & "C", "#FFE65100")
chart.SetDataSetAxis(ds0, "left")
chart.AddValues(ds0, Array(21, 23, 27, 26, 22))
Dim ds1 As Int = chart.AddDataSet("Pressure hPa", "#FF1E88E5")
chart.SetDataSetAxis(ds1, "right")
chart.AddValues(ds1, Array(1012, 1015, 1008, 1010, 1014))
chart.AddLabels(Array("Mon", "Tue", "Wed", "Thu", "Fri"))
chart.EndUpdate
```

## 6. Chart Reuse (`pgViewer.bas` + `Build130ForType`)

When changing chart type or theme on an existing mounted `SDUI5WebChart`, call `ResetProperties` (and `ClearData` if repopulating) before `BeginUpdate`:

```b4x
chart.ResetProperties
chart.ClearData
chart.BeginUpdate
chart.ChartType = chart.CHART_BAR
chart.FitBars = True
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.DrawValues = False
Dim ds As Int = chart.AddDataSet("Revenue", 0)
chart.AddLabels(Array("Q1", "Q2", "Q3", "Q4"))
chart.AddValues(ds, Array(120, 180, 150, 220))
chart.EndUpdate
```

## 7. Web Export & Batch Props

- `chart.SaveToDownloads("report.png")` / `SaveToDownloadsEx("report.jpg", "jpeg", 90)` triggers a browser file download of the rendered composite chart image (including header/title/badge/legend).
- `chart.ToDataURL("image/png", 1)` / `chart.GetBitmap` / `chart.ExportToPng` return a data URL `String` (not an Android `Bitmap`).
- `chart.ViewImage("")` opens the exported data URL in a new browser tab.
- `chart.ApplyProps(PropsMap)` merges a map of chart properties in one call; `chart.GetVersion` returns `"SithasoWebCharts 2.0 / Chart.js 4.6.3"`.
- `chart.GetNativeChart` returns the underlying Chart.js instance as `BANanoObject` (for inspection only; keep app data/config in the `SDUI5WebChart` API).
