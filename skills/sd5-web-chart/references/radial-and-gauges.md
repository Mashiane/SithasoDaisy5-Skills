# Radial, Polar, Pie/Donut, and Radar Charts (`SDUI5WebChart`)

Covers circular chart families in `SDUI5WebChart` and the web differences for `RingCenterImage` / `SetCenterImage`.

## Circular Chart Families

| `ChartType` | Behavior | Data contract |
|---|---|---|
| `CHART_RADIAL` | Concentric progress rings | One `0`–`100` value per series; each `AddDataSet` adds one ring |
| `CHART_POLAR_AREA` | Nightingale rose / polar sectors | One value per category; equal sector angles, radius scaled by value |
| `CHART_PIE` | Pie, donut, or half-donut | One value per category (`IsDonut` defaults `True`) |
| `CHART_RADAR` | Multivariate web | One value per dimension; one dataset per series |

## Radial Gauges (`CHART_RADIAL`)

| Property | Default | Meaning |
|---|---|---|
| `RingWidth` | 16 | Ring stroke width (px) |
| `RingGap` | 8 | Spacing between rings (px) |
| `RadialDashed` | False | Dashed ring arcs |
| `RingDashLength`, `RingDashSpace` | 4 / 4 | Dash pattern lengths |
| `RingGradient` | False | Gradient tint along each ring arc |
| `RingLineCap` | `RING_CAP_ROUND` | `RING_CAP_BUTT` or `RING_CAP_ROUND` |
| `RingEndLabels` | False | Series name and value labels at ring start |
| `RingCenterImage` / `RingCenterImageSize` | `""` / 64 | **URL string** (for example `"./assets/clock.png"`), NOT a B4A Bitmap |
| `CenterText`, `CenterSubtext`, `CenterOffsetY` | `""` / `""` / `0` | Center headline, secondary label, vertical offset |
| `MaxAngle`, `RotationAngle` | `360` / `270` | Sweep (`180` half dial, `270` 3/4 gauge) and start angle |

### Single Ring, Multi-Ring, and Semi/270 Gauge

```b4x
' 270-degree gauge with gradient & end labels (Build133):
chart.BeginUpdate
chart.ChartType = chart.CHART_RADIAL
chart.DrawValues = False
chart.RingGradient = True
chart.RingEndLabels = True
chart.MaxAngle = 270
chart.RotationAngle = 315
chart.ValueFontSize = 16
chart.ValueTextColor = "#FF20E647"
chart.CenterText = "CPU"
chart.CenterSubtext = "78%"
chart.CenterOffsetY = -8
Dim ds0 As Int = chart.AddDataSet("CPU", 0)
chart.AddLabels(Array("CPU Usage"))
chart.AddValues(ds0, Array(78))
chart.EndUpdate
```

### Center Image on Web (`Build110`)

In B4J/BANano, pass an asset URL string (`"./assets/clock.png"` placed in `Files/`) rather than `LoadBitmap`:

```b4x
chart.RingCenterImage = "./assets/clock.png"
' Or via method form:
chart.SetCenterImage("./assets/clock.png", 64)
```

## Pie, Donut, and Half-Donut (`CHART_PIE`)

`IsDonut` defaults to `True` (`HoleRadius = 50`). Set `chart.IsDonut = False` (or `chart.DrawHoleEnabled = False`) for a solid pie, or `chart.MaxAngle = 180` and `chart.RotationAngle = 180` for a half-donut gauge. When using `CenterText`/`CenterSubtext` with formatted currency totals on `390px` mobile viewports, raise `HoleRadius` to `68`–`72` and keep `ValueFontSize` around `10` so center labels do not collide with the inner slice edge.

Key properties: `HoleRadius`, `HoleColor`, `SliceSpace`, `SliceCornerRadius`, `PadAngle`, `SliceGradient`, `DrawEntryLabels`, `EntryLabelColor`, `UsePercentValues` (or `SetShowPercentages`), `DrawRoundedSlices`, `RoundedSlicesReversed`, `SelectionShift`, `ValueLineColor`, `ValueLinePart1Length`, `ValueLinePart2Length`, `XValuePosition`, `YValuePosition`.

## Polar Area & Radar (`CHART_POLAR_AREA`, `CHART_RADAR`)

- Polar / Nightingale: `CHART_POLAR_AREA` with `DrawEntryLabels`, `DrawWebEnabled`, `WebColor`, `WebLineWidth`.
- Radar: `CHART_RADAR` with `DrawWebEnabled`, `WebColor`, `WebColorInner`, `WebLineWidth`, `WebLineWidthInner`, `WebAlpha`, `SkipWebLineCount`, `AxisMinimum`, `AxisMaximum`, `RadarCornerRadius`. When bounding Radar to an exact `0`–`100` scale, set `ForceLabels = True` alongside `AxisMinimum = 0`, `AxisMaximum = 100`, `LabelCount = 6`; otherwise the nice-tick generator appends an extra `120` ring. Keep spoke labels concise (`<= 12` chars) on narrow mobile viewports (`390px`) so outer vertex labels never clip horizontally.
