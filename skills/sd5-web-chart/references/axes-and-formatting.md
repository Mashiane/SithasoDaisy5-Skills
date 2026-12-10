# Axes, Labels, and Formatting (`SDUI5WebChart`)

Covers cartesian axes, number formatting, grid chrome, limit lines/areas, and dual Y-axis behavior in `SDUI5WebChart`.

## Axis Model

Cartesian charts (`CHART_LINE`, `CHART_COLUMN`, `CHART_BAR`, `CHART_COMBO`, `CHART_CANDLE`, `CHART_SCATTER`, `CHART_BUBBLE`) expose:

- an X axis (category or numeric),
- a left Y axis,
- an optional secondary right Y axis (`ShowRightAxis = True`).

Position constants:

| Group | Constants |
|---|---|
| X axis position | `XAXIS_BOTTOM`, `XAXIS_TOP`, `XAXIS_BOTH_SIDED`, `XAXIS_TOP_INSIDE`, `XAXIS_BOTTOM_INSIDE` |
| Y label position | `YLABEL_OUTSIDE`, `YLABEL_INSIDE` |
| Y title position | `YTITLE_TOP`, `YTITLE_LEFT`, `YTITLE_RIGHT` |
| Limit line label position | `LIMIT_LINE_POS_LEFT_TOP`, `LIMIT_LINE_POS_LEFT_BOTTOM`, `LIMIT_LINE_POS_RIGHT_TOP`, `LIMIT_LINE_POS_RIGHT_BOTTOM` |
| Value alignment | `VALUE_ALIGN_LEFT`, `VALUE_ALIGN_CENTER`, `VALUE_ALIGN_RIGHT` |

## Core Axis Properties

| Property | Type | Notes |
|---|---|---|
| `XTitle`, `YTitle` | String | Axis captions and units |
| `XTitleColor`, `YTitleColor` | String/Color | Caption color (`""` or `0` keeps theme) |
| `XTitleSize`, `YTitleSize` | Int | Defaults `11` |
| `YTitlePosition` | String/Int | `YTITLE_TOP`, `YTITLE_LEFT` (default), `YTITLE_RIGHT` |
| `XAxisPosition` | String/Int | Defaults to `XAXIS_TOP` (`"top"`); set `XAXIS_BOTTOM` for standard bottom X labels |
| `ShowRightAxis` | Boolean | Enable secondary right Y axis |
| `YLabelPosition` | Int | `YLABEL_OUTSIDE` / `YLABEL_INSIDE` |
| `YLabelAngle` | Float | Y-axis label rotation in degrees |
| `AxisMinimum`, `AxisMaximum` | Float | Explicit bounds; sentinels `-999999` / `999999` mean auto |
| `AxisGranularity`, `GranularityEnabled` | Float / Boolean | Minimum tick step |
| `LabelCount` | Int | Target tick count (default `6`) |
| `AxisMinLabels`, `AxisMaxLabels` | Int | Automatic axis label count bounds |
| `ForceLabels`, `AvoidFirstLastClipping` | Boolean | Exact tick count / clip protection |
| `XLabelAngle` | Float | Category label rotation angle |
| `InvertedY` | Boolean | Invert Y axis direction |
| `FitBars` | Boolean | Half-bar category padding (`offset: true`); mandatory `True` for `CHART_BAR` and ungrouped `CHART_COLUMN` so edge bars (#1 / #N) are not sliced in half |
| `SpaceTop`, `SpaceBottom`, `SpaceMin`, `SpaceMax` | Float | Headroom and axis extrema padding |
| `Decimals`, `ThousandSeparator` | Int / Boolean | `-1` auto decimals; thousand grouping |
| `AxisPrefix`, `AxisSuffix` | String | Currency/unit prefix or suffix (e.g. `"$"`, `"%"`) |

## Value Labels vs Axis Labels

- `DrawValues` (default `True`) draws numbers on points, bars, or slices. Set `DrawValues = False` when points are dense.
- `ValueAngle` rotates data value labels; `XLabelAngle` rotates category axis tick labels.
- `ValueFontSize` (default `7`), `ValueTextColor`, `ValueAlign` (`VALUE_ALIGN_*`).

## Grid, Chrome, and Offsets

| Property / Method | Use |
|---|---|
| `DrawGrid`, `DrawXGrid`, `DrawYGrid` | Toggle grid lines (all default `True`) |
| `DrawDashedGrid`, `GridDashLength`, `GridDashSpace` | Dashed grid lines |
| `GridColor`, `GridLineWidth` | Grid stroke color and width |
| `DrawAxisLine`, `AxisLineColor`, `AxisLineWidth` | Axis spine styling |
| `DrawAxisValues` | Show/hide axis tick labels |
| `DrawZeroLine`, `ZeroLineColor`, `ZeroLineWidth` | Zero baseline styling |
| `DrawBorders`, `BorderColor`, `BorderWidth` | Plot border |
| `DrawGridBackground`, `GridBackgroundColor` | Plot area background |
| `SetExtraOffsets(LeftPx, TopPx, RightPx, BottomPx)` | Adjust plot padding around chrome |

## Limit Lines and Limit Areas

```b4x
chart.BeginUpdate
chart.LimitLinePosition = chart.LIMIT_LINE_POS_LEFT_TOP
chart.AddLimitLine("Target", 25, "#FF2E7D32", 2, False)
chart.AddLimitLinePosition("Warning", 15, "#FFFF9800", 1.5, True, chart.LIMIT_LINE_POS_RIGHT_BOTTOM)
chart.AddLimitArea(10, 20, "rgba(47, 180, 182, 0.12)")
chart.DrawLimitLinesBehindData = True
chart.EndUpdate
```

Use `RemoveLimitLine(Label)`, `ClearLimitLines`, and `ClearLimitAreas` to update thresholds without resetting the whole chart.

## Currency Formatting Recipe (`026`)

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.Decimals = 1
chart.ThousandSeparator = True
chart.AxisPrefix = "$ "
chart.AxisSuffix = "k"
chart.LabelCount = 5
Dim ds As Int = chart.AddDataSet("Revenue", 0)
chart.AddLabels(Array("Q1", "Q2", "Q3", "Q4"))
chart.AddValues(ds, Array(1200.5, 950.0, 1400.0, 1100.0))
chart.EndUpdate
```
