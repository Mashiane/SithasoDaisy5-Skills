---
name: sd5-web-chart
description: Build, style, audit, and troubleshoot source-backed interactive charts with SDUI5WebChart in B4J/BANano.
metadata:
  category: visualization
  triggers: SDUI5WebChart, sithasowebcharts, web chart, chartkick, banano chart, Chart.js
---

# SDUI5WebChart

Use this skill for chart creation, updates, visual design, API verification, and troubleshooting with `SDUI5WebChart`.

## Mandatory Lifecycle

1. Load the chart bundle once in `pgIndex.Initialize`:
   `BANano.Await(app.UsesWebCharts)`.
2. Initialize the chart, assign `ParentID`, chart container size, and mount properties before `BANano.Await(chart.AddComponent)`.
3. Configure and populate series through `BeginUpdate`, `EndUpdate`, `AddDataSet`, `AddLabels`, and `AddValues`.
4. Never call `DesignerCreateView` or raw Chart.js setup from app code.
5. Assign single-argument properties with `=`.

```b4x
Dim chart As SDUI5WebChart 'ignore
chart.Initialize(Me, "chart", "chart")
chart.ParentID = card.ContentAt
chart.Width = "100%"
chart.Height = "400px"
BANano.Await(chart.AddComponent)

chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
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

## Data API

- Use `AddDataSet`, `AddLabels`, `AddValues`, and typed entry methods for series data.
- Use `ClearData`, `ClearValues`, or `ResetProperties` for the appropriate refresh scope.
- Use `AddRealtimeValue` or `AddRealtimeEntry` only for realtime/update flows.
- Verify chart constants and method signatures against `SDUI5WebChart.md` and framework source.

## Layout and Runtime

- Mount charts inside a host container or column with a known responsive size.
- Set `Width = "100%"` and a documented height; do not place chart-only width in `.Classes`.
- Load `UsesWebCharts` before component initialization.
- Verify console, canvas presence, resize behavior, labels, axis ranges, empty/loading states, and touch interaction in a browser.

## References

- [SDUI5WebChart component API](../sithasodaisy5/components/SDUI5WebChart.md)
- [Chart selection](references/chart-selection.md)
- [Axes and formatting](references/axes-and-formatting.md)
- [Dataset API cookbook](references/dataset-api-cookbook.md)
- [Troubleshooting](references/troubleshooting.md)
