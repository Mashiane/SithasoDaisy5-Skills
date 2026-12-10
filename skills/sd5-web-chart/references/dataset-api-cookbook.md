# DataSet API Cookbook (`SDUI5WebChart`)

`SDUI5WebChart` manages all series and points through the **DataSet API**:
`AddDataSet`, `AddLabels`, `AddValues`, and the typed entry methods.
Every signature below is verified against `SDUI5WebChart.bas`.

## Golden Rules

1. Create each series with `AddDataSet` (or a combo variant) and keep its returned `DataSetIndex`.
2. Add category labels with `AddLabels` / `AddLabel` / `AddLabelsMV`.
3. Populate points with `AddValues` or the typed entry methods.
4. Wrap configuration and population inside `chart.BeginUpdate` / `chart.EndUpdate`.
5. Pass `0` as `Color` to consume the next palette color, or pass a CSS hex string (`"#FF2FB4B6"`) or ARGB int (`0xFF2FB4B6`).
6. Keep label order and value order identical.
7. Use named `CHART_*` / `LEGEND_*` / `XAXIS_*` constants instead of raw integers.
8. Call `chart.ResetProperties` before reusing a chart instance for a different chart type or configuration.
   Use `ClearValues` for a data-only refresh, and `ClearData` to remove labels/series while keeping visual settings.
9. `AddLabels` and `AddValues` append; clear existing data before replacing a chart.

## Method Reference

| Method | Exact B4J Signature | Returns |
|---|---|---|
| `AddDataSet` | `(Name As String, Color As Object)` | `Int` DataSetIndex |
| `AddLabels` | `(Labels As List)` | — |
| `AddLabel` | `(Label As String)` | — |
| `AddLabelsMV` | `(Labels As String)` | — |
| `AddValues` | `(DataSetIndex As Int, Values As List)` | — |
| `AddDataSetStack` | `(DataSetIndex As Int, StackValues As List)` | — |
| `AddDataSetEntry` | `(DataSetIndex As Int, X As Object, Y As Double)` | — |
| `AddDataSetBubble` | `(DataSetIndex As Int, X As Object, Y As Double, Size As Double)` | — |
| `AddDataSetCandle` | `(DataSetIndex As Int, High As Double, Low As Double, Open As Double, Close As Double)` | — |
| `AddMapEntries` | `(DataSetIndex As Int, Entries As Map)` | — |
| `AddBarDataSet` | `(Name As String, Color As Object)` | `Int` DataSetIndex |
| `AddLineDataSet` | `(Name As String, Color As Object)` | `Int` DataSetIndex |
| `AddScatterDataSet` | `(Name As String, Color As Object)` | `Int` DataSetIndex |
| `AddCandleDataSet` | `(Name As String, Color As Object)` | `Int` DataSetIndex |
| `AddBubbleDataSet` | `(Name As String, Color As Object)` | `Int` DataSetIndex |
| `AddEntry` | `(X As Object, Y As Double, SeriesIndex As Int)` | — |
| `AddRealtimeEntry` | `(X As Object, Y As Double, SeriesIndex As Int, MaxVisiblePoints As Int)` | — |
| `AddRealtimeValue` | `(Value As Double, SeriesIndex As Int, MaxVisiblePoints As Int)` | — |
| `UpdateEntry` | `(DataSetIndex As Int, EntryIndex As Int, X As Object, Y As Double)` | — |
| `SetDataSetType` | `(DataSetIndex As Int, SeriesType As Object)` | — |
| `GetDataSetType` | `(DataSetIndex As Int)` | `String` |
| `SetDataSetName` | `(DataSetIndex As Int, Name As String)` | — |
| `SetDataSetVisible` | `(DataSetIndex As Int, Visible As Boolean)` | — |
| `GetDataSetVisible` | `(DataSetIndex As Int)` | `Boolean` |
| `ToggleDataSetVisible` | `(DataSetIndex As Int)` | — |
| `SetDataSetColor` | `(DataSetIndex As Int, Color As Object)` | — |
| `SetDataSetColors` | `(DataSetIndex As Int, Colors As List)` | — |
| `SetDataSetAxis` / `SetDataSetYAxis` | `(DataSetIndex As Int, Axis As String)` | — |
| `GetDataSetYAxis` | `(DataSetIndex As Int)` | `String` |
| `SetDataSetShape` | `(DataSetIndex As Int, Shape As Object)` | — |
| `SetDataSetMarkerShape` | `(DataSetIndex As Int, Shape As Object)` | — |
| `SetDataSetMarkerFilled` | `(DataSetIndex As Int, Filled As Boolean)` | — |
| `SetDataSetLineWidth` | `(DataSetIndex As Int, Width As Double)` | — |
| `SetDataSetPointRadius` | `(DataSetIndex As Int, Radius As Double)` | — |
| `SetDataSetShowPoints` | `(DataSetIndex As Int, Show As Boolean)` | — |
| `SetDataSetShowValues` | `(DataSetIndex As Int, Show As Boolean)` | — |
| `SetDataSetValueLabelColor` | `(DataSetIndex As Int, Color As Object)` | — |
| `SetDataSetValueLabelSize` | `(DataSetIndex As Int, Size As Double)` | — |
| `SetDataSetFillVisible` | `(DataSetIndex As Int, Visible As Boolean)` | — |
| `SetDataSetFillColor` | `(DataSetIndex As Int, Color As Object)` | — |
| `SetDataSetFillAlpha` | `(DataSetIndex As Int, Alpha As Int)` | — |
| `SetDataSetFillGradient` | `(DataSetIndex As Int, Gradient As Boolean)` | — |
| `SetDataSetFillBaseline` | `(DataSetIndex As Int, Baseline As Object)` | — |
| `SetDataSetLineMode` | `(DataSetIndex As Int, Mode As Object)` | — |
| `SetDataSetCubicIntensity` | `(DataSetIndex As Int, Intensity As Double)` | — |
| `SetDataSetLineStyle` | `(DataSetIndex As Int, Style As String)` | — |
| `SetDataSetDashPattern` | `(DataSetIndex As Int, DashLength As Double, GapLength As Double)` | — |
| `SetDataSetDashed` | `(DataSetIndex As Int, Dashed As Boolean)` | — |
| `SetDataSetHighlightEnabled` | `(DataSetIndex As Int, Enabled As Boolean)` | — |
| `SetDataSetHighlightColor` | `(DataSetIndex As Int, Color As Object)` | — |
| `SetDataSetCandleColors` | `(DataSetIndex As Int, IncreasingColor As Object, DecreasingColor As Object)` | — |
| `SetEntryColor` | `(DataSetIndex As Int, EntryIndex As Int, Color As Object)` | — |
| `ResetProperties` / `ResetToDefaults` | `()` | — |
| `ClearValues` / `ClearData` / `Refresh` | `()` | — |
| `BeginUpdate` / `EndUpdate` | `()` | — |
| `GetSeriesCount` / `GetDataSetCount` | `()` | `Int` |
| `GetLabels` | `()` | `List` |
| `GetSeriesData` | `(DataSetIndex As Int)` | `List` |
| `GetSeriesName` / `GetDataSetName` | `(DataSetIndex As Int)` | `String` |
| `GetEntryCount` | `(DataSetIndex As Int)` | `Int` |
| `GetEntry` | `(DataSetIndex As Int, EntryIndex As Int)` | `Object` |
| `RemoveSeries` / `RemoveDataSet` | `(DataSetIndex As Int)` | — |
| `RemoveEntry` | `(DataSetIndex As Int, EntryIndex As Int)` | — |

`SetDataSetAxis` / `SetDataSetYAxis` accept `"left"` or `"right"`. `SetDataSetLineStyle` accepts `"SOLID"`, `"DASHED"`, or `"DOTTED"`.

## Data Shape by Chart Type

| Chart type | Value shape | Method |
|---|---|---|
| Line, column, horizontal bar, radar | Number per category | `AddValues` |
| Radial | `0`–`100` number, one ring per series | `AddValues` |
| Stacked column / bar | List of stack segments per category | `AddDataSetStack` |
| Scatter | `x, y` | `AddDataSetEntry` |
| Bubble | `x, y, size` | `AddDataSetBubble` |
| Candlestick | `high, low, open, close` | `AddDataSetCandle` |
| Combo | Number per layer | `AddValues` after `AddBarDataSet` / `AddLineDataSet` / etc. |
| Realtime | One sample per tick | `AddRealtimeValue` / `AddRealtimeEntry` |

## Recipes (Verified B4J/BANano)

### 1. Line or Area

```b4x
chart.BeginUpdate
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.DrawValues = False
chart.Title = "Monthly Revenue"
chart.ShowTitle = True
chart.XTitle = "Month"
chart.YTitle = "Revenue ($)"
chart.LegendEnabled = chart.LEGEND_AUTO
Dim ds As Int = chart.AddDataSet("Revenue", 0)
chart.AddLabels(Array("Jan", "Feb", "Mar", "Apr", "May", "Jun"))
chart.AddValues(ds, Array(12, 19, 15, 28, 24, 35))
chart.EndUpdate
```

Set `chart.DrawFilledEnabled = True` and optionally `chart.FillColor` / `chart.FillAlpha` for an area chart.

### 2. Column or Horizontal Bar

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN   ' or chart.CHART_BAR for horizontal
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.FitBars = True
Dim ds As Int = chart.AddDataSet("Share", 0)
chart.AddLabels(Array("Desktop", "Mobile", "Tablet", "Other"))
chart.AddValues(ds, Array(42, 31, 18, 9))
chart.EndUpdate
```

### 3. Multiple / Grouped Series

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.XAxisPosition = chart.XAXIS_BOTTOM
Dim actual As Int = chart.AddDataSet("Actual", "#FFE65100")
chart.AddValues(actual, Array(120, 95, 140, 110))
Dim budget As Int = chart.AddDataSet("Budget", "#FF1E88E5")
chart.AddValues(budget, Array(130, 100, 130, 120))
chart.AddLabels(Array("Q1", "Q2", "Q3", "Q4"))
chart.EndUpdate
```

### 4. Stacked Column or Bar

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.Stacked = True
chart.StackLabels = Array("Product", "Services")
Dim ds As Int = chart.AddDataSet("North", 0)
chart.AddDataSetStack(ds, Array(10, 6))
chart.AddDataSetStack(ds, Array(12, 8))
chart.AddDataSetStack(ds, Array(14, 7))
chart.AddDataSetStack(ds, Array(16, 10))
chart.AddLabels(Array("Q1", "Q2", "Q3", "Q4"))
chart.EndUpdate
```

### 5. Pie or Donut

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_PIE
chart.CenterText = "Total"
Dim ds As Int = chart.AddDataSet("Browser Share", 0)
chart.AddLabels(Array("Chrome", "Safari", "Firefox", "Other"))
chart.AddValues(ds, Array(52, 24, 14, 10))
chart.EndUpdate
```

### 6. Polar Area / Nightingale Rose

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_POLAR_AREA
Dim ds As Int = chart.AddDataSet("Sectors", 0)
chart.AddLabels(Array("North", "East", "South", "West"))
chart.AddValues(ds, Array(40, 65, 30, 50))
chart.EndUpdate
```

### 7. Radial Gauge

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_RADIAL
chart.CenterText = "72%"
chart.CenterSubtext = "Target progress"
chart.LegendEnabled = chart.LEGEND_HIDE
Dim ds As Int = chart.AddDataSet("Progress", 0)
chart.AddLabels(Array("Progress"))
chart.AddValues(ds, Array(72))
chart.EndUpdate
```

### 8. Scatter, Bubble, Candlestick, and Combo

```b4x
' Scatter (ascending X):
Dim dsS As Int = chart.AddDataSet("Cities", 0)
chart.AddDataSetEntry(dsS, 2, 18)
chart.AddDataSetEntry(dsS, 3, 25)
chart.AddDataSetEntry(dsS, 5, 22)

' Bubble (X, Y, Size):
Dim dsB As Int = chart.AddDataSet("Campaigns", 0)
chart.AddDataSetBubble(dsB, 1, 3, 8)
chart.AddDataSetBubble(dsB, 2, 5, 14)

' Candlestick (High, Low, Open, Close — preserve exact order):
Dim dsC As Int = chart.AddDataSet("ACME", 0)
chart.AddDataSetCandle(dsC, 112.5, 101.2, 103.0, 109.8)
chart.AddDataSetCandle(dsC, 115.0, 106.4, 109.8, 107.1)

' Combo:
chart.ChartType = chart.CHART_COMBO
Dim bars As Int = chart.AddBarDataSet("Revenue", 0)
chart.AddValues(bars, Array(12, 18, 14, 25, 29))
Dim trend As Int = chart.AddLineDataSet("Trend", 0)
chart.AddValues(trend, Array(10, 13, 17, 19, 24))
chart.AddLabels(Array("Jan", "Feb", "Mar", "Apr", "May"))
```
