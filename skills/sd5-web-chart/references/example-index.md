# BANano Demo Example Index (133 Examples)

Working B4J/BANano reference implementation:
`C:\b4a\workspace\B4XChartKick\demo\banano\SithasoDaisy5WebCharts.b4j`

| Module | Contents |
|---|---|
| `pgIndex.bas` | App shell, `App.UsesWebCharts`, hash router (`#/`, `#/examples`, `#/1`..`#/133`), PNG download trigger |
| `pgHome.bas` | Landing view with B4J/BANano starter snippet and live chart (`688 x 420`) |
| `pgExamples.bas` | Searchable 133-card gallery (`All`, `Examples (127)`, `Challenges (6)`) |
| `pgViewer.bas` | Code + live chart split, `ResetProperties` + `ClearData`, realtime timer (`#54`), theme cycle (`#129`), type picker (`#130`) |
| `modExamples1.bas` | `Build001`–`Build035` |
| `modExamples2.bas` | `Build036`–`Build070` |
| `modExamples3.bas` | `Build071`–`Build105` |
| `modExamples4.bas` | `Build106`–`Build133` + `Build130ForType` |

## Core Chart Types (`001`–`014`)
001 Line · 002 Area · 003 Column · 004 Bar · 005 Pie · 006 Donut · 007 Scatter · 008 Bubble · 009 Radar · 010 Candlestick · 011 Combo · 012 Nightingale rose · 013 Polar area · 014 Half donut gauge

## Series and Data (`015`–`025`)
015 Grouped columns · 016 Stacked columns · 017 Stacked bars · 018 Value alignment · 019 Pill stacked columns · 020 Pill stacked bars · 021 Pill columns · 022 Multiple series · 023 Scatter coordinates · 024 Series colors · 025 Data values

## Axes and Formatting (`026`–`045`)
026 Currency prefix · 027 Axis limits · 028 Limit lines · 029 Straight line · 030 Dashed lines · 031 No grid · 032 Pan and zoom off · 033 Custom palette · 034 Legend hidden · 035 Legend at bottom · 036 Legend at top · 037 Dual Y-axis · 038 Positive/negative column · 039 Negative horizontal bar · 040 Stepped line · 041 Sine wave bars · 042 Scatter shapes · 043 High density line · 044 24-hour timeline · 045 Rotated labels

## Advanced and Animation (`046`–`054`)
046 Title and subtitle · 047 Single series colors · 048 Multi-line straight · 049 Multi-series area · 050 Multi-series gradient · 051 Empty state · 052 Animate X and Y · 053 Animate XY columns · 054 Realtime streaming

## Theme Galleries (`055`–`108`)
Each gallery covers Revenue (line), Orders (column), Budget (bar), Sessions (pie), Spend (stacked), ACME Corp (candlestick), Team profile (radar), Growth (combo), Deal size (bubble):

- Nightfall: `055`–`063`
- Cyberpunk: `064`–`072`
- Material: `073`–`081`
- Pastel: `082`–`090`
- Liberty: `091`–`099`
- Nightfall Dark: `100`–`108`

## Radial and Specialized (`109`–`127`)
109 Radial single · 110 Radial center image (`"./assets/clock.png"`) · 111 Radial bar labels · 112 Radial gauge label · 113 Radial single dashed · 114 Radial dashed gauge · 115 Radial · 116 Radial semi · 117 Radial dashed · 118 Radial gradient · 119 Radial gauge · 120 Easing bounce · 121 Percent donut · 122 Slice leaders · 123 Bar borders · 124 Combo layers · 125 Axis chrome · 126 Candle style · 127 Radar web

## Challenges (`128`–`133` in `modExamples4.bas`)
- `Build128`: Hello Chart (basic column/line starter)
- `Build129`: Theme Swap (paired with `btnCycleTheme` in `pgViewer.bas`)
- `Build130` / `Build130ForType`: Chart Type Picker (paired with `selChartType` in `pgViewer.bas`, demonstrates `ResetProperties` + `ClearData`)
- `Build131`: Anatomy Labeler (title, subtitle, badge, axis titles, `Chr(8594)`)
- `Build132`: Dual Axis Chart (`ShowRightAxis = True`, `SetDataSetAxis("left" / "right")`, `Chr(176)`)
- `Build133`: Radial Gauge Anatomy (`CHART_RADIAL`, `RingGradient`, `RingEndLabels`, `MaxAngle = 270`, `RotationAngle = 315`)

## Usage Note
Inspect the exact `BuildNNN` subroutine before citing a pattern. Do not reconstruct B4J code from an example title alone, and note that interactive controls (`#54`, `#122`, `#129`, `#130`) wire host page logic in `pgViewer.bas`.
