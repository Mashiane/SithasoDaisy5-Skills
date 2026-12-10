# SDUI5WebChart

## Framework Source

`C:\b4j\workspace\0SithasoDaisy5\SDUI5WebChart.bas`

## Core Idea

SithasoWebCharts wrapper for line, column, bar, pie/donut, scatter, bubble, radar, combo, candlestick, polar, and radial charts.

## Lifecycle

Load `BANano.Await(app.UsesWebCharts)` before initialization. Mount the chart with `AddComponent`, then configure data inside `BeginUpdate` / `EndUpdate`.

```b4x
BANano.Await(app.UsesWebCharts)
Dim chart As SDUI5WebChart 'ignore
chart.Initialize(Me, "chart", "chart")
chart.ParentID = hostId
chart.Width = "100%"
chart.Height = "400px"
BANano.Await(chart.AddComponent)

chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.Title = "Visitors"
chart.ShowTitle = True
Dim ds As Int = chart.AddDataSet("Visitors", 0)
chart.AddLabels(Array("Jan", "Feb", "Mar"))
chart.AddValues(ds, Array(12, 19, 15))
chart.EndUpdate
```

## Key Designer Properties

`ChartType`, `Theme`, `Title`, `ShowTitle`, `Subtitle`, `LegendEnabled`, `LegendPosition`, `AxisMinimum`, `AxisMaximum`, `XAxisPosition`, `DrawGrid`, `DrawValues`, `LineWidth`, `LineMode`, `Stacked`, `IsDonut`, `HoleRadius`, `ScatterShape`, `NormalizeBubbleSize`, `TouchEnabled`, `AllowZoom`, `PinchZoom`, `Animate`, `Width`, `Height`, `Rounded`, and `Shadow`.

## Data API

- `AddDataSet`, `AddLabels`, `AddLabel`, `AddValues`
- `AddDataSetEntry`, `AddDataSetBubble`, `AddDataSetCandle`, `AddDataSetStack`
- `AddBarDataSet`, `AddLineDataSet`, `AddScatterDataSet`, `AddCandleDataSet`, `AddBubbleDataSet`
- `ClearData`, `ClearValues`, `ResetProperties`
- `AddRealtimeValue`, `AddRealtimeEntry`

Use only constants and methods present in the framework source. Verify chart-specific data methods and event signatures before emitting app code.
