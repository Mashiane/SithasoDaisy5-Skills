# Themes, Palettes, and Colors (`SDUI5WebChart`)

Scope: `SDUI5WebChart` (`SithasoWebCharts 2.0 / Chart.js 4.6.3`). Covers built-in themes, palette configuration, CSS/ARGB color normalization, and theme reuse.

## Built-In Themes

`Chart.Theme` accepts either a `THEME_*` integer constant or a case-insensitive string name (`ResolveTheme` in `SDUI5WebChart.bas`):

| Constant | Int | Designer / String | Character |
|---|---:|---|---|
| `THEME_DEFAULT` | 0 | `"default"` | Baseline palette, transparent card |
| `THEME_NIGHTFALL` | 1 | `"nightfall"` | Teal, coral, amber, violet, green on light card |
| `THEME_NIGHTFALL_DARK` | 2 | `"nightfall-dark"` | Nightfall accents on deep slate surface |
| `THEME_MATERIAL` | 3 | `"material"` | Material green, blue, yellow, red, purple |
| `THEME_PASTEL` | 4 | `"pastel"` | Soft blue, sage, peach, rose, berry |
| `THEME_CYBERPUNK` | 5 | `"cyberpunk"` | Neon cyan, magenta, yellow on dark surface |
| `THEME_LIBERTY` | 6 | `"liberty"` | Oceanic teal and mint tones |

Convenience methods: `ApplyNightfallTheme`, `ApplyNightfallDarkTheme`, `ApplyMaterialTheme`, `ApplyPastelTheme`, `ApplyCyberpunkTheme`, `ApplyLibertyTheme`.

### Side Effects of Applying a Theme

Setting `Theme` or calling `Apply*Theme` writes multiple properties at once:
`Palette`, `BackgroundColor`, `DrawAxisLine`, `DrawXGrid`, `DrawYGrid`, `GridColor`, `BarShadowColor`, `AllowZoom`, `DragEnabled`, `LegendEnabled`, title/subtitle/axis-title/legend text colors, and the four `Extra*Offset` properties.

`THEME_NIGHTFALL` and `THEME_NIGHTFALL_DARK` disable zoom/drag (`AllowZoom = False`, `DragEnabled = False`) and set `LegendEnabled = LEGEND_HIDE`.

**Rule: set the theme first, then apply explicit overrides inside `BeginUpdate` / `EndUpdate`.**

```b4x
chart.BeginUpdate
chart.ApplyNightfallTheme
chart.AllowZoom = True
chart.DragEnabled = True
chart.LegendEnabled = chart.LEGEND_AUTO
chart.Title = "Monthly Revenue"
chart.ShowTitle = True
Dim ds As Int = chart.AddDataSet("Revenue", 0)
chart.AddLabels(Array("Jan", "Feb", "Mar", "Apr"))
chart.AddValues(ds, Array(12, 19, 15, 28))
chart.EndUpdate
```

## Colors and `NormalizeChartColor`

Unlike B4A (`Colors.RGB` / `0xAARRGGBB` ints only), `SDUI5WebChart` normalizes colors through `NormalizeChartColor`:

- **Auto palette:** pass `0` (e.g. `chart.AddDataSet("Revenue", 0)`).
- **CSS hex / ARGB hex strings (preferred in B4J/BANano):** `"#FF2FB4B6"`, `"#2FB4B6"`, `"#5094A3B8"`.
- **CSS `rgba(...)` / `"0xAARRGGBB"`:** `"rgba(47, 180, 182, 0.8)"` or `"0xFF2FB4B6"` (converted to `"#FF2FB4B6"`).
- **ARGB integers:** `0xFF2FB4B6` or `NIGHTFALL_*` constants (`NIGHTFALL_ACCENT`, `NIGHTFALL_CORAL`, `NIGHTFALL_AMBER`, `NIGHTFALL_VIOLET`, `NIGHTFALL_GREEN`, `NIGHTFALL_CARD`, `NIGHTFALL_TEXT`, `NIGHTFALL_MUTED`, `NIGHTFALL_GRID`, `NIGHTFALL_TRACK`).
- **Transparent / clear:** `0`, `""`, `"none"`, `"transparent"`, `"#00000000"`.

## `Palette` and Per-Series / Per-Point Colors

- `Palette` accepts a comma- or pipe-separated string (`"#0F766E,#EA580C,#64748B"` or `"#0F766E|#EA580C"`) or a `List` / `Array(...)`.
- `SetDataSetColor(DataSetIndex, Color)` overrides one series color.
- `SetDataSetColors(DataSetIndex, Colors)` overrides individual bar/slice/point colors in a series:

```b4x
chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.XAxisPosition = chart.XAXIS_BOTTOM
Dim ds As Int = chart.AddDataSet("Variance", 0)
chart.AddLabels(Array("Q1", "Q2", "Q3", "Q4"))
chart.AddValues(ds, Array(42, -15, 48, 66))
chart.SetDataSetColors(ds, Array("#FF0F766E", "#FFDC2626", "#FF0F766E", "#FF0F766E"))
chart.EndUpdate
```

## Reusing a Chart with a Different Theme

Call `chart.ResetProperties` before applying a new theme on a reused chart instance (see `pgViewer.bas` Challenge #129):

```b4x
chart.ResetProperties
chart.BeginUpdate
chart.Theme = chart.THEME_CYBERPUNK
chart.Title = "Orders"
chart.ShowTitle = True
Dim ds As Int = chart.AddDataSet("Orders", 0)
chart.AddLabels(Array("Q1", "Q2", "Q3", "Q4"))
chart.AddValues(ds, Array(38, 52, 46, 70))
chart.EndUpdate
```

## Theme Gallery in `demo/banano/`

| Gallery | Examples | Module(s) |
|---|---|---|
| Nightfall (`055`–`063`) | Line, column, bar, pie, stacked, candle, radar, combo, bubble | `modExamples2.bas` |
| Cyberpunk (`064`–`072`) | Same 9 scenarios | `modExamples2.bas`, `modExamples3.bas` |
| Material (`073`–`081`) | Same 9 scenarios | `modExamples3.bas` |
| Pastel (`082`–`090`) | Same 9 scenarios | `modExamples3.bas` |
| Liberty (`091`–`099`) | Same 9 scenarios | `modExamples3.bas` |
| Nightfall Dark (`100`–`108`) | Same 9 scenarios | `modExamples3.bas`, `modExamples4.bas` |
