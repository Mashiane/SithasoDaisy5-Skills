---
name: SDUI5WebChart
description: SithasoDaisy5 SDUI5WebChart component reference — designer properties, events, ALL methods (public/private), setters, getters, emitted daisyUI classes, and usage pattern.
---

# SDUI5WebChart

<!-- GENERATED_SOURCE_REFERENCES_START -->
## Source References

- **Framework Source** *(read-only reference; do not add this `.bas` file to an app that uses the SithasoDaisy5 `.b4xlib`)*: [`SDUI5WebChart.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5/SDUI5WebChart.bas)
- **Demo References**: No direct `As`/`New` type reference was detected in the audited `pg*.bas` demo snapshot.
<!-- GENERATED_SOURCE_REFERENCES_END -->

## Core Idea
SDUI5WebChart wraps the `<sithaso-web-chart>` custom element (`SithasoWebCharts.min.js`) for Chart.js + SithasoMPACharts B4A-parity charting (line, column, bar, pie/donut, scatter, bubble, radar, combo, candle, polar-area, radial). Load `BANano.Await(app.UsesWebCharts)` before initializing. Never call `DesignerCreateView` directly; call `BANano.Await(chart.AddComponent)`.

For curated recipes, chart selection rules, and the 133 working `B4XChartKick` BANano demo patterns (`pgIndex.bas`, `pgHome.bas`, `pgViewer.bas`, `modExamples1..4.bas`), load companion skill [`sd5-web-chart`](../../sd5-web-chart/SKILL.md) (`references/example-index.md`, `references/verified-api-patterns.md`, `references/dataset-api-cookbook.md`).

## Skeleton Contract
1. `Initialize(Callback, Name, EventName)` — depends on `SithasoWebCharts.min.js` (`app.UsesWebCharts`), sets defaults.
2. `ParentID` — target DOM parent ID (`chart.ParentID = host.ID`).
3. `AddComponent` / `DesignerCreateView` — appends `<sithaso-web-chart>` and flushes props.
4. Assign all single-argument chart properties using `=` (`chart.Title = "..."`, `chart.DrawValues = False`, `chart.XTitle = "..."`, `chart.YTitle = "..."`, `chart.ChartType = chart.CHART_COLUMN`, etc.) inside `BeginUpdate`/`EndUpdate` — matching `SithasoMPACharts` (`=` assignment) rather than calling `.set*(...)` methods. Use method syntax only for action/data/multi-argument methods (`BeginUpdate`, `AddDataSet`, `AddLabels`, `AddValues`, `SetDataSetColors`, `SetExtraOffsets`, `EndUpdate`, ...).

```b4x
chart.BeginUpdate
chart.Title = "Monthly Visitors"
chart.ShowTitle = True
chart.XAxisPosition = chart.XAXIS_BOTTOM
chart.DrawValues = False
chart.XTitle = "Month"
chart.YTitle = "Visitors"
chart.AxisMinimum = 0
Dim ds As Int = chart.AddDataSet("Visitors", 0)
chart.AddLabels(Array("Jan", "Feb", "Mar", "Apr", "May", "Jun"))
chart.AddValues(ds, Array(12, 19, 15, 28, 24, 35))
chart.EndUpdate
```

**Init signature**: `Initialize(Callback As Object, Name As String, EventName As String)` | **Has DesignerCreateView**: Yes

## Designer Properties
| Key | Type | Default | List |
|---|---|---|---|
| `ParentID` | String | — | — |
| `ChartType` | String | line | line, column, bar, pie, scatter, bubble, radar, combo, candle, polar-area, radial |
| `Theme` | String | default | default, nightfall, nightfall-dark, material, pastel, cyberpunk, liberty |
| `Title` | String | — | — |
| `ShowTitle` | Boolean | False | — |
| `TitleColor` | String | — | — |
| `TitleSize` | Int | 12 | — |
| `TitleBold` | Boolean | False | — |
| `TitleGravity` | String | left | left, center, right |
| `Subtitle` | String | — | — |
| `ShowSubtitle` | Boolean | False | — |
| `SubtitleColor` | String | — | — |
| `SubtitleSize` | Int | 11 | — |
| `SubtitleBold` | Boolean | False | — |
| `SubtitleGravity` | String | left | left, center, right |
| `BadgeText` | String | — | — |
| `BadgeTextColor` | String | — | — |
| `BadgeBackgroundColor` | String | — | — |
| `BackgroundColor` | String | — | — |
| `CornerRadius` | Int | 0 | — |
| `Elevation` | Int | 0 | — |
| `Palette` | String | — | — |
| `NoDataText` | String | No data yet | — |
| `Loading` | Boolean | False | — |
| `LoadingText` | String | — | — |
| `SampleLabels` | String | — | — |
| `SampleValues` | String | — | — |
| `LegendEnabled` | String | show | auto, show, hide |
| `LegendPosition` | String | bottom | right, left, bottom, top |
| `LegendTextColor` | String | — | — |
| `LegendFontSize` | Int | 10 | — |
| `LegendForm` | String | square | default, square, circle, line |
| `LegendFormSize` | Float | 8 | — |
| `LegendDrawInside` | Boolean | False | — |
| `LegendOrientation` | String | auto | auto, horizontal, vertical |
| `LegendDirection` | String | auto | auto, ltr, rtl |
| `XTitle` | String | — | — |
| `YTitle` | String | — | — |
| `XTitleColor` | String | — | — |
| `YTitleColor` | String | — | — |
| `XTitleSize` | Int | 11 | — |
| `YTitleSize` | Int | 11 | — |
| `YTitlePosition` | String | left | top, left, right |
| `AxisPrefix` | String | — | — |
| `AxisSuffix` | String | — | — |
| `Decimals` | Int | -1 | — |
| `ThousandSeparator` | Boolean | False | — |
| `LabelCount` | Int | 6 | — |
| `AxisMinimum` | Float | -999999 | — |
| `AxisMaximum` | Float | 999999 | — |
| `ShowRightAxis` | Boolean | False | — |
| `XAxisPosition` | String | top | bottom, top, both-sided, top-inside, bottom-inside |
| `XLabelAngle` | Float | 0 | — |
| `InvertedY` | Boolean | False | — |
| `DrawGrid` | Boolean | True | — |
| `DrawXGrid` | Boolean | True | — |
| `DrawYGrid` | Boolean | True | — |
| `DrawDashedGrid` | Boolean | False | — |
| `GridColor` | String | — | — |
| `DrawAxisLine` | Boolean | True | — |
| `DrawAxisValues` | Boolean | True | — |
| `DrawZeroLine` | Boolean | False | — |
| `DrawBorders` | Boolean | False | — |
| `BorderColor` | String | — | — |
| `DrawValues` | Boolean | True | — |
| `ValueTextColor` | String | — | — |
| `ValueFontSize` | Float | 7 | — |
| `ValueAngle` | Float | 0 | — |
| `ValueAlign` | String | center | left, center, right |
| `LineWidth` | Float | 1 | — |
| `LineMode` | String | linear | linear, stepped, cubic-bezier, horizontal-bezier |
| `CircleRadius` | Float | 4 | — |
| `DrawCirclesEnabled` | Boolean | True | — |
| `DrawFilledEnabled` | Boolean | False | — |
| `FillColor` | String | — | — |
| `FillAlpha` | Int | 85 | — |
| `FillGradient` | Boolean | False | — |
| `Stacked` | Boolean | False | — |
| `StackLabels` | String | — | — |
| `BarWidth` | Float | 0.85 | — |
| `BarCornerRadius` | Float | 0 | — |
| `BarCornerStyle` | String | all | all, tip, none |
| `BarGradient` | Boolean | False | — |
| `PillShape` | Boolean | False | — |
| `DrawValueAboveBar` | Boolean | True | — |
| `DrawBarShadow` | Boolean | False | — |
| `BarShadowColor` | String | — | — |
| `StackGap` | Float | 0 | — |
| `StackSectionsRounded` | Boolean | False | — |
| `IsDonut` | Boolean | True | — |
| `HoleRadius` | Float | 50 | — |
| `HoleColor` | String | — | — |
| `SliceSpace` | Float | 0 | — |
| `SliceCornerRadius` | Float | 0 | — |
| `PadAngle` | Float | 0 | — |
| `SliceGradient` | Boolean | False | — |
| `DrawEntryLabels` | Boolean | True | — |
| `EntryLabelColor` | String | — | — |
| `CenterText` | String | — | — |
| `CenterSubtext` | String | — | — |
| `UsePercentValues` | Boolean | False | — |
| `MaxAngle` | Float | 360 | — |
| `RotationAngle` | Float | 270 | — |
| `RingWidth` | Int | 16 | — |
| `RingGap` | Int | 8 | — |
| `RingGradient` | Boolean | False | — |
| `RingEndLabels` | Boolean | False | — |
| `ScatterShape` | String | square | square, circle, triangle, cross, x, chevron-up, chevron-down |
| `ScatterShapeSize` | Float | 7.5 | — |
| `NormalizeBubbleSize` | Boolean | True | — |
| `DrawWebEnabled` | Boolean | True | — |
| `WebColor` | String | — | — |
| `WebLineWidth` | Float | 1.5 | — |
| `CandleIncreasingColor` | String | — | — |
| `CandleDecreasingColor` | String | — | — |
| `CandleIncreasingFill` | Boolean | False | — |
| `TouchEnabled` | Boolean | True | — |
| `AllowZoom` | Boolean | True | — |
| `PinchZoom` | Boolean | False | — |
| `DoubleTapZoom` | Boolean | True | — |
| `DragEnabled` | Boolean | True | — |
| `HighlightPerDrag` | Boolean | True | — |
| `Animate` | Boolean | False | — |
| `AnimateXYEnabled` | Boolean | False | — |
| `AnimationDuration` | Int | 650 | — |
| `AnimationEasing` | Int | 5 | — |
| `Width` | String | 100% | — |
| `Height` | String | 400px | — |
| `Rounded` | String | none | 0, 2xl, 3xl, full, lg, md, none, rounded, sm, xl |
| `RoundedBox` | Boolean | False | — |
| `Shadow` | String | none | 2xl, inner, lg, md, none, shadow, sm, xl |
| `Visible` | Boolean | True | — |
| `Enabled` | Boolean | True | — |
| `PositionStyle` | String | none | absolute, fixed, none, relative, static, sticky |
| `Position` | String | t=?; b=?; r=?; l=? | — |
| `MarginAXYTBLR` | String | a=?; x=?; y=?; t=?; b=?; l=?; r=? | — |
| `PaddingAXYTBLR` | String | a=?; x=?; y=?; t=?; b=?; l=?; r=? | — |
| `RawClasses` | String | — | — |
| `RawStyles` | String | — | — |
| `RawAttributes` | String | — | — |

## Events
- `ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float)`
- `ValueSelectedEx (SeriesIndex As Int, EntryIndex As Int, Value As Float, StackIndex As Int, Axis As Int)`
- `NothingSelected`
- `ChartClicked (X As Float, Y As Float)`
- `ChartLongClicked (X As Float, Y As Float)`
- `ChartDoubleTapped (X As Float, Y As Float)`
- `ChartScaled (ScaleX As Float, ScaleY As Float)`
- `ChartTranslated (Dx As Float, Dy As Float)`
- `ChartFlung (VelocityX As Float, VelocityY As Float)`
- `GestureStart (Gesture As Int)`
- `GestureEnd (Gesture As Int)`

## Methods & Accessors

> **Property Assignment Rule**: All single-argument `set<Prop>(value)` accessors below are B4J property setters — assign them with `chart.<Prop> = value` (e.g., `chart.Title = "..."`, `chart.DrawValues = False`, `chart.XTitle = "..."`, `chart.YTitle = "..."`), NOT `chart.set<Prop>(value)`. Reserve parentheses for multi-argument setters and methods.

- `Class_Globals`
- `Initialize (Callback As Object, Name As String, EventName As String)`
- `getID() As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove()`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere() As String`
- `OnEvent(event As String, methodName As String)`
- `setVisible(b As Boolean)`
- `getVisible As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled As Boolean`
- `setPositionStyle(s As String)`
- `getPositionStyle As String`
- `setPosition(s As String)`
- `getPosition As String`
- `setAttributes(s As String)`
- `getAttributes As String`
- `setStyles(s As String)`
- `getStyles As String`
- `setClasses(s As String)`
- `getClasses As String`
- `setPaddingAXYTBLR(s As String)`
- `getPaddingAXYTBLR As String`
- `setMarginAXYTBLR(s As String)`
- `getMarginAXYTBLR As String`
- `setRounded(s As String)`
- `getRounded As String`
- `setRoundedBox(b As Boolean)`
- `getRoundedBox As Boolean`
- `setShadow(s As String)`
- `getShadow As String`
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `DesignerCreateView (Target As BANanoElement, Props As Map)`
- `setChartType(v As Object)`
- `getChartType As Object`
- `setTheme(v As Object)`
- `getTheme As Object`
- `setTitle(s As String)`
- `getTitle As String`
- `setShowTitle(b As Boolean)`
- `getShowTitle As Boolean`
- `setTitleColor(c As Object)`
- `getTitleColor As Object`
- `setTitleSize(i As Int)`
- `getTitleSize As Int`
- `setTitleBold(b As Boolean)`
- `getTitleBold As Boolean`
- `setTitleGravity(v As Object)`
- `getTitleGravity As Object`
- `setSubtitle(s As String)`
- `getSubtitle As String`
- `setShowSubtitle(b As Boolean)`
- `getShowSubtitle As Boolean`
- `setSubtitleColor(c As Object)`
- `getSubtitleColor As Object`
- `setSubtitleSize(i As Int)`
- `getSubtitleSize As Int`
- `setSubtitleBold(b As Boolean)`
- `getSubtitleBold As Boolean`
- `setSubtitleGravity(v As Object)`
- `getSubtitleGravity As Object`
- `setBadgeText(s As String)`
- `getBadgeText As String`
- `setBadgeTextColor(c As Object)`
- `getBadgeTextColor As Object`
- `setBadgeBackgroundColor(c As Object)`
- `getBadgeBackgroundColor As Object`
- `setBackgroundColor(c As Object)`
- `getBackgroundColor As Object`
- `setCornerRadius(i As Int)`
- `getCornerRadius As Int`
- `setElevation(i As Int)`
- `getElevation As Int`
- `setPalette(v As Object)`
- `getPalette As Object`
- `setNoDataText(s As String)`
- `getNoDataText As String`
- `setLoading(b As Boolean)`
- `getLoading As Boolean`
- `setLoadingText(s As String)`
- `getLoadingText As String`
- `setSampleLabels(s As String)`
- `getSampleLabels As String`
- `setSampleValues(s As String)`
- `getSampleValues As String`
- `setHeaderPaddingHorizontal(i As Int)`
- `getHeaderPaddingHorizontal As Int`
- `setHeaderPaddingTop(i As Int)`
- `getHeaderPaddingTop As Int`
- `setHeaderPaddingBottom(i As Int)`
- `getHeaderPaddingBottom As Int`
- `setLegendEnabled(v As Object)`
- `getLegendEnabled As Object`
- `setLegendPosition(v As Object)`
- `getLegendPosition As Object`
- `setLegendTextColor(c As Object)`
- `getLegendTextColor As Object`
- `setLegendFontSize(i As Int)`
- `getLegendFontSize As Int`
- `setLegendForm(v As Object)`
- `getLegendForm As Object`
- `setLegendFormSize(d As Double)`
- `getLegendFormSize As Double`
- `setLegendDrawInside(b As Boolean)`
- `getLegendDrawInside As Boolean`
- `setLegendOrientation(v As Object)`
- `getLegendOrientation As Object`
- `setLegendDirection(v As Object)`
- `getLegendDirection As Object`
- `setLegendXEntrySpace(d As Double)`
- `getLegendXEntrySpace As Double`
- `setLegendYEntrySpace(d As Double)`
- `getLegendYEntrySpace As Double`
- `setLegendFormToTextSpace(d As Double)`
- `getLegendFormToTextSpace As Double`
- `setLegendStackSpace(d As Double)`
- `getLegendStackSpace As Double`
- `setXTitle(s As String)`
- `getXTitle As String`
- `setYTitle(s As String)`
- `getYTitle As String`
- `setXTitleColor(c As Object)`
- `getXTitleColor As Object`
- `setYTitleColor(c As Object)`
- `getYTitleColor As Object`
- `setXTitleSize(i As Int)`
- `getXTitleSize As Int`
- `setYTitleSize(i As Int)`
- `getYTitleSize As Int`
- `setYTitlePosition(v As Object)`
- `getYTitlePosition As Object`
- `setAxisPrefix(s As String)`
- `getAxisPrefix As String`
- `setAxisSuffix(s As String)`
- `getAxisSuffix As String`
- `setDecimals(i As Int)`
- `getDecimals As Int`
- `setThousandSeparator(b As Boolean)`
- `getThousandSeparator As Boolean`
- `setLabelCount(i As Int)`
- `getLabelCount As Int`
- `setAxisMinimum(d As Double)`
- `getAxisMinimum As Double`
- `setAxisMaximum(d As Double)`
- `getAxisMaximum As Double`
- `setAxisMinLabels(i As Int)`
- `getAxisMinLabels As Int`
- `setAxisMaxLabels(i As Int)`
- `getAxisMaxLabels As Int`
- `setAxisGranularity(d As Double)`
- `getAxisGranularity As Double`
- `setGranularityEnabled(b As Boolean)`
- `getGranularityEnabled As Boolean`
- `setForceLabels(b As Boolean)`
- `getForceLabels As Boolean`
- `setShowRightAxis(b As Boolean)`
- `getShowRightAxis As Boolean`
- `setXAxisPosition(v As Object)`
- `getXAxisPosition As Object`
- `setXLabelAngle(d As Double)`
- `getXLabelAngle As Double`
- `setYLabelAngle(d As Double)`
- `getYLabelAngle As Double`
- `setYLabelPosition(i As Int)`
- `getYLabelPosition As Int`
- `setInvertedY(b As Boolean)`
- `getInvertedY As Boolean`
- `setDrawGrid(b As Boolean)`
- `getDrawGrid As Boolean`
- `setDrawXGrid(b As Boolean)`
- `getDrawXGrid As Boolean`
- `setDrawYGrid(b As Boolean)`
- `getDrawYGrid As Boolean`
- `setDrawDashedGrid(b As Boolean)`
- `getDrawDashedGrid As Boolean`
- `setGridDashLength(d As Double)`
- `getGridDashLength As Double`
- `setGridDashSpace(d As Double)`
- `getGridDashSpace As Double`
- `setGridColor(c As Object)`
- `getGridColor As Object`
- `setGridLineWidth(d As Double)`
- `getGridLineWidth As Double`
- `setGridBackgroundColor(c As Object)`
- `getGridBackgroundColor As Object`
- `setDrawGridBackground(b As Boolean)`
- `getDrawGridBackground As Boolean`
- `setDrawGridLinesBehindData(b As Boolean)`
- `getDrawGridLinesBehindData As Boolean`
- `setDrawLimitLinesBehindData(b As Boolean)`
- `getDrawLimitLinesBehindData As Boolean`
- `setLimitLinePosition(i As Int)`
- `getLimitLinePosition As Int`
- `setDrawAxisLine(b As Boolean)`
- `getDrawAxisLine As Boolean`
- `setAxisLineColor(c As Object)`
- `getAxisLineColor As Object`
- `setAxisLineWidth(d As Double)`
- `getAxisLineWidth As Double`
- `setDrawAxisValues(b As Boolean)`
- `getDrawAxisValues As Boolean`
- `setDrawZeroLine(b As Boolean)`
- `getDrawZeroLine As Boolean`
- `setZeroLineColor(c As Object)`
- `getZeroLineColor As Object`
- `setZeroLineWidth(d As Double)`
- `getZeroLineWidth As Double`
- `setDrawBorders(b As Boolean)`
- `getDrawBorders As Boolean`
- `setBorderColor(c As Object)`
- `getBorderColor As Object`
- `setBorderWidth(d As Double)`
- `getBorderWidth As Double`
- `setBorderRadius(d As Double)`
- `getBorderRadius As Double`
- `setSpaceTop(d As Double)`
- `getSpaceTop As Double`
- `setSpaceBottom(d As Double)`
- `getSpaceBottom As Double`
- `setSpaceMin(d As Double)`
- `getSpaceMin As Double`
- `setSpaceMax(d As Double)`
- `getSpaceMax As Double`
- `setAvoidFirstLastClipping(b As Boolean)`
- `getAvoidFirstLastClipping As Boolean`
- `setExtraLeftOffset(d As Double)`
- `getExtraLeftOffset As Double`
- `setExtraTopOffset(d As Double)`
- `getExtraTopOffset As Double`
- `setExtraRightOffset(d As Double)`
- `getExtraRightOffset As Double`
- `setExtraBottomOffset(d As Double)`
- `getExtraBottomOffset As Double`
- `setMinOffset(d As Double)`
- `getMinOffset As Double`
- `setDrawValues(b As Boolean)`
- `getDrawValues As Boolean`
- `setValueTextColor(c As Object)`
- `getValueTextColor As Object`
- `setValueFontSize(d As Double)`
- `getValueFontSize As Double`
- `setValueAngle(d As Double)`
- `getValueAngle As Double`
- `setValueAlign(v As Object)`
- `getValueAlign As Object`
- `setClipValuesToContent(b As Boolean)`
- `getClipValuesToContent As Boolean`
- `setClipDataToContent(b As Boolean)`
- `getClipDataToContent As Boolean`
- `setLineWidth(d As Double)`
- `getLineWidth As Double`
- `setLineMode(v As Object)`
- `getLineMode As Object`
- `setCubicIntensity(d As Double)`
- `getCubicIntensity As Double`
- `setCircleRadius(d As Double)`
- `getCircleRadius As Double`
- `setCircleHoleRadius(d As Double)`
- `getCircleHoleRadius As Double`
- `setCircleHoleColor(c As Object)`
- `getCircleHoleColor As Object`
- `setDrawCirclesEnabled(b As Boolean)`
- `getDrawCirclesEnabled As Boolean`
- `setDrawFilledEnabled(b As Boolean)`
- `getDrawFilledEnabled As Boolean`
- `setFillColor(c As Object)`
- `getFillColor As Object`
- `setFillAlpha(i As Int)`
- `getFillAlpha As Int`
- `setFillGradient(b As Boolean)`
- `getFillGradient As Boolean`
- `setFillBaseline(d As Double)`
- `getFillBaseline As Double`
- `setFillBaselineEnabled(b As Boolean)`
- `getFillBaselineEnabled As Boolean`
- `setStacked(b As Boolean)`
- `getStacked As Boolean`
- `setStackLabels(v As Object)`
- `getStackLabels As Object`
- `setBarWidth(d As Double)`
- `getBarWidth As Double`
- `setBarCornerRadius(d As Double)`
- `getBarCornerRadius As Double`
- `setBarCornerStyle(v As Object)`
- `getBarCornerStyle As Object`
- `setBarGradient(b As Boolean)`
- `getBarGradient As Boolean`
- `setBarBorderWidth(d As Double)`
- `getBarBorderWidth As Double`
- `setBarBorderColor(c As Object)`
- `getBarBorderColor As Object`
- `setPillShape(b As Boolean)`
- `getPillShape As Boolean`
- `setFitBars(b As Boolean)`
- `getFitBars As Boolean`
- `setDrawValueAboveBar(b As Boolean)`
- `getDrawValueAboveBar As Boolean`
- `setDrawWholeStack(b As Boolean)`
- `getDrawWholeStack As Boolean`
- `setDrawBarShadow(b As Boolean)`
- `getDrawBarShadow As Boolean`
- `setBarShadowColor(c As Object)`
- `getBarShadowColor As Object`
- `setStackGap(d As Double)`
- `getStackGap As Double`
- `setStackSectionsRounded(b As Boolean)`
- `getStackSectionsRounded As Boolean`
- `setGroupSpace(d As Double)`
- `getGroupSpace As Double`
- `setBarSpace(d As Double)`
- `getBarSpace As Double`
- `setDrawOrder(s As String)`
- `getDrawOrder As String`
- `setIsDonut(b As Boolean)`
- `getIsDonut As Boolean`
- `setDrawHoleEnabled(b As Boolean)`
- `getDrawHoleEnabled As Boolean`
- `setHoleRadius(d As Double)`
- `getHoleRadius As Double`
- `setHoleColor(c As Object)`
- `getHoleColor As Object`
- `setTransparentCircleRadius(d As Double)`
- `getTransparentCircleRadius As Double`
- `setTransparentCircleAlpha(i As Int)`
- `getTransparentCircleAlpha As Int`
- `setTransparentCircleColor(c As Object)`
- `getTransparentCircleColor As Object`
- `setTransparentCircleClippedToSlices(b As Boolean)`
- `getTransparentCircleClippedToSlices As Boolean`
- `setSliceSpace(d As Double)`
- `getSliceSpace As Double`
- `setAutomaticallyDisableSliceSpacing(b As Boolean)`
- `getAutomaticallyDisableSliceSpacing As Boolean`
- `setSliceCornerRadius(d As Double)`
- `getSliceCornerRadius As Double`
- `setPadAngle(d As Double)`
- `getPadAngle As Double`
- `setSliceGradient(b As Boolean)`
- `getSliceGradient As Boolean`
- `setDrawRoundedSlices(b As Boolean)`
- `getDrawRoundedSlices As Boolean`
- `setRoundedSlicesReversed(b As Boolean)`
- `getRoundedSlicesReversed As Boolean`
- `setDrawSlicesUnderHole(b As Boolean)`
- `getDrawSlicesUnderHole As Boolean`
- `setDrawEntryLabels(b As Boolean)`
- `getDrawEntryLabels As Boolean`
- `setEntryLabelColor(c As Object)`
- `getEntryLabelColor As Object`
- `setCenterText(s As String)`
- `getCenterText As String`
- `setCenterSubtext(s As String)`
- `getCenterSubtext As String`
- `setDrawCenterText(b As Boolean)`
- `getDrawCenterText As Boolean`
- `setCenterOffsetY(i As Int)`
- `getCenterOffsetY As Int`
- `setUsePercentValues(b As Boolean)`
- `getUsePercentValues As Boolean`
- `setMaxAngle(d As Double)`
- `getMaxAngle As Double`
- `setMinAngleForSlices(d As Double)`
- `getMinAngleForSlices As Double`
- `setRotationAngle(d As Double)`
- `getRotationAngle As Double`
- `setRotationEnabled(b As Boolean)`
- `getRotationEnabled As Boolean`
- `setKeepPositionOnRotation(b As Boolean)`
- `getKeepPositionOnRotation As Boolean`
- `setPieMaxVisibleCount(i As Int)`
- `getPieMaxVisibleCount As Int`
- `setSelectionShift(d As Double)`
- `getSelectionShift As Double`
- `setPieHighlightColor(c As Object)`
- `getPieHighlightColor As Object`
- `setXValuePosition(i As Int)`
- `getXValuePosition As Int`
- `setYValuePosition(i As Int)`
- `getYValuePosition As Int`
- `setValueLineColor(c As Object)`
- `getValueLineColor As Object`
- `setValueLineWidth(d As Double)`
- `getValueLineWidth As Double`
- `setValueLinePart1Length(d As Double)`
- `getValueLinePart1Length As Double`
- `setValueLinePart2Length(d As Double)`
- `getValueLinePart2Length As Double`
- `setValueLinePart1OffsetPercentage(d As Double)`
- `getValueLinePart1OffsetPercentage As Double`
- `setUseValueColorForLine(b As Boolean)`
- `getUseValueColorForLine As Boolean`
- `setValueLineVariableLength(b As Boolean)`
- `getValueLineVariableLength As Boolean`
- `setIgnoreZero(b As Boolean)`
- `getIgnoreZero As Boolean`
- `setRingWidth(i As Int)`
- `getRingWidth As Int`
- `setRingGap(i As Int)`
- `getRingGap As Int`
- `setRadialDashed(b As Boolean)`
- `getRadialDashed As Boolean`
- `setRingDashLength(i As Int)`
- `getRingDashLength As Int`
- `setRingDashSpace(i As Int)`
- `getRingDashSpace As Int`
- `setRingGradient(b As Boolean)`
- `getRingGradient As Boolean`
- `setRingLineCap(i As Int)`
- `getRingLineCap As Int`
- `setRingEndLabels(b As Boolean)`
- `getRingEndLabels As Boolean`
- `setRingCenterImage(s As String)`
- `getRingCenterImage As String`
- `setRingCenterImageSize(i As Int)`
- `getRingCenterImageSize As Int`
- `setScatterShape(v As Object)`
- `getScatterShape As Object`
- `setScatterShapeSize(d As Double)`
- `getScatterShapeSize As Double`
- `setScatterHoleRadius(d As Double)`
- `getScatterHoleRadius As Double`
- `setScatterHoleColor(c As Object)`
- `getScatterHoleColor As Object`
- `setNormalizeBubbleSize(b As Boolean)`
- `getNormalizeBubbleSize As Boolean`
- `setDrawWebEnabled(b As Boolean)`
- `getDrawWebEnabled As Boolean`
- `setWebColor(c As Object)`
- `getWebColor As Object`
- `setWebLineWidth(d As Double)`
- `getWebLineWidth As Double`
- `setWebColorInner(c As Object)`
- `getWebColorInner As Object`
- `setWebLineWidthInner(d As Double)`
- `getWebLineWidthInner As Double`
- `setWebAlpha(i As Int)`
- `getWebAlpha As Int`
- `setSkipWebLineCount(i As Int)`
- `getSkipWebLineCount As Int`
- `setRadarCornerRadius(d As Double)`
- `getRadarCornerRadius As Double`
- `setRadarHaloFillColor(c As Object)`
- `getRadarHaloFillColor As Object`
- `setRadarHaloStrokeColor(c As Object)`
- `getRadarHaloStrokeColor As Object`
- `setRadarHaloAlpha(i As Int)`
- `getRadarHaloAlpha As Int`
- `setRadarHaloInnerRadius(d As Double)`
- `getRadarHaloInnerRadius As Double`
- `setRadarHaloOuterRadius(d As Double)`
- `getRadarHaloOuterRadius As Double`
- `setRadarHaloStrokeWidth(d As Double)`
- `getRadarHaloStrokeWidth As Double`
- `setCandleIncreasingColor(c As Object)`
- `getCandleIncreasingColor As Object`
- `setCandleDecreasingColor(c As Object)`
- `getCandleDecreasingColor As Object`
- `setCandleIncreasingFill(b As Boolean)`
- `getCandleIncreasingFill As Boolean`
- `setCandleShadowWidth(d As Double)`
- `getCandleShadowWidth As Double`
- `setCandleBarSpace(d As Double)`
- `getCandleBarSpace As Double`
- `setCandleShadowColor(c As Object)`
- `getCandleShadowColor As Object`
- `setCandleShadowColorSameAsCandle(b As Boolean)`
- `getCandleShadowColorSameAsCandle As Boolean`
- `setCandleNeutralColor(c As Object)`
- `getCandleNeutralColor As Object`
- `setShowCandleBar(b As Boolean)`
- `getShowCandleBar As Boolean`
- `setHighlightIndex(i As Int)`
- `getHighlightIndex As Int`
- `setHighlightDataSetIndex(i As Int)`
- `getHighlightDataSetIndex As Int`
- `setHighlightFullBar(b As Boolean)`
- `getHighlightFullBar As Boolean`
- `setHighlightAlpha(i As Int)`
- `getHighlightAlpha As Int`
- `setHighlightColor(c As Object)`
- `getHighlightColor As Object`
- `setHighlightLineWidth(d As Double)`
- `getHighlightLineWidth As Double`
- `setDrawHighlightCircle(b As Boolean)`
- `getDrawHighlightCircle As Boolean`
- `setHighlightCircleRadius(d As Double)`
- `getHighlightCircleRadius As Double`
- `setDrawHorizontalHighlightIndicator(b As Boolean)`
- `getDrawHorizontalHighlightIndicator As Boolean`
- `setDrawVerticalHighlightIndicator(b As Boolean)`
- `getDrawVerticalHighlightIndicator As Boolean`
- `setHorizontalHighlightSpan(i As Int)`
- `getHorizontalHighlightSpan As Int`
- `setVerticalHighlightSpan(i As Int)`
- `getVerticalHighlightSpan As Int`
- `setPillMarkerEnabled(b As Boolean)`
- `getPillMarkerEnabled As Boolean`
- `setDashedHighlightLine(b As Boolean)`
- `getDashedHighlightLine As Boolean`
- `setDrawMarkers(b As Boolean)`
- `getDrawMarkers As Boolean`
- `setMaxHighlightDistance(d As Double)`
- `getMaxHighlightDistance As Double`
- `setTouchEnabled(b As Boolean)`
- `getTouchEnabled As Boolean`
- `setAllowZoom(b As Boolean)`
- `getAllowZoom As Boolean`
- `setPinchZoom(b As Boolean)`
- `getPinchZoom As Boolean`
- `setDoubleTapZoom(b As Boolean)`
- `getDoubleTapZoom As Boolean`
- `setDragEnabled(b As Boolean)`
- `getDragEnabled As Boolean`
- `setDragXEnabled(b As Boolean)`
- `getDragXEnabled As Boolean`
- `setDragYEnabled(b As Boolean)`
- `getDragYEnabled As Boolean`
- `setScaleXEnabled(b As Boolean)`
- `getScaleXEnabled As Boolean`
- `setScaleYEnabled(b As Boolean)`
- `getScaleYEnabled As Boolean`
- `setScaleMinimaX(d As Double)`
- `getScaleMinimaX As Double`
- `setScaleMinimaY(d As Double)`
- `getScaleMinimaY As Double`
- `setScrollEnabled(b As Boolean)`
- `getScrollEnabled As Boolean`
- `setHighlightPerDrag(b As Boolean)`
- `getHighlightPerDrag As Boolean`
- `setDragDecelerationEnabled(b As Boolean)`
- `getDragDecelerationEnabled As Boolean`
- `setDragDecelerationFriction(d As Double)`
- `getDragDecelerationFriction As Double`
- `setDragOffsetX(d As Double)`
- `getDragOffsetX As Double`
- `setDragOffsetY(d As Double)`
- `getDragOffsetY As Double`
- `setAutoScaleMinMax(b As Boolean)`
- `getAutoScaleMinMax As Boolean`
- `setDecimationEnabled(b As Boolean)`
- `getDecimationEnabled As Boolean`
- `setHardwareAcceleration(b As Boolean)`
- `getHardwareAcceleration As Boolean`
- `setVisibleYRangeMin(d As Double)`
- `getVisibleYRangeMin As Double`
- `setVisibleYRangeMax(d As Double)`
- `getVisibleYRangeMax As Double`
- `setAnimate(b As Boolean)`
- `getAnimate As Boolean`
- `setAnimateXYEnabled(b As Boolean)`
- `getAnimateXYEnabled As Boolean`
- `setAnimationDuration(i As Int)`
- `getAnimationDuration As Int`
- `setAnimationEasing(i As Int)`
- `getAnimationEasing As Int`
- `Refresh`
- `BeginUpdate`
- `EndUpdate`
- `ResetProperties`
- `ResetToDefaults`
- `ApplyProps(PropsMap As Map)`
- `ApplyCardStyle(ElevationPx As Int, RadiusPx As Int, BgColor As Object)`
- `ApplyNightfallTheme`
- `ApplyNightfallDarkTheme`
- `ApplyMaterialTheme`
- `ApplyPastelTheme`
- `ApplyCyberpunkTheme`
- `ApplyLibertyTheme`
- `ClearData`
- `ClearValues`
- `AddLabel(Label As String)`
- `AddLabels(Labels As List)`
- `AddLabelsMV(Labels As String)`
- `GetLabels As List`
- `AddDataSet(Name As String, Color As Object) As Int`
- `AddBarDataSet(Name As String, Color As Object) As Int`
- `AddLineDataSet(Name As String, Color As Object) As Int`
- `AddScatterDataSet(Name As String, Color As Object) As Int`
- `AddCandleDataSet(Name As String, Color As Object) As Int`
- `AddBubbleDataSet(Name As String, Color As Object) As Int`
- `AddEntry(X As Object, Y As Double, SeriesIndex As Int)`
- `AddDataSetEntry(DataSetIndex As Int, X As Object, Y As Double)`
- `AddValues(DataSetIndex As Int, Values As List)`
- `AddMapEntries(DataSetIndex As Int, Entries As Map)`
- `AddBubble(DataSetIndex As Int, X As Object, Y As Double, Size As Double)`
- `AddDataSetBubble(DataSetIndex As Int, X As Object, Y As Double, Size As Double)`
- `AddCandle(DataSetIndex As Int, High As Double, Low As Double, Open As Double, Close As Double)`
- `AddDataSetCandle(DataSetIndex As Int, High As Double, Low As Double, Open As Double, Close As Double)`
- `AddDataSetStack(DataSetIndex As Int, StackValues As List)`
- `AddRealtimeEntry(X As Object, Y As Double, SeriesIndex As Int, MaxVisiblePoints As Int)`
- `AddRealtimeValue(Value As Double, SeriesIndex As Int, MaxVisiblePoints As Int)`
- `UpdateEntry(DataSetIndex As Int, EntryIndex As Int, X As Object, Y As Double)`
- `RemoveEntry(DataSetIndex As Int, EntryIndex As Int)`
- `RemoveDataSet(DataSetIndex As Int)`
- `RemoveSeries(DataSetIndex As Int)`
- `GetSeriesData(DataSetIndex As Int) As List`
- `GetSeriesName(DataSetIndex As Int) As String`
- `GetSeriesCount As Int`
- `GetDataSetCount As Int`
- `GetEntryCount(DataSetIndex As Int) As Int`
- `GetEntry(DataSetIndex As Int, EntryIndex As Int) As Object`
- `SetDataSetType(DataSetIndex As Int, SeriesType As Object)`
- `GetDataSetType(DataSetIndex As Int) As String`
- `SetDataSetColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetColors(DataSetIndex As Int, Colors As List)`
- `SetDataSetName(DataSetIndex As Int, Name As String)`
- `GetDataSetName(DataSetIndex As Int) As String`
- `SetDataSetVisible(DataSetIndex As Int, Visible As Boolean)`
- `GetDataSetVisible(DataSetIndex As Int) As Boolean`
- `ToggleDataSetVisible(DataSetIndex As Int)`
- `SetDataSetAxis(DataSetIndex As Int, Axis As String)`
- `SetDataSetYAxis(DataSetIndex As Int, Axis As String)`
- `GetDataSetYAxis(DataSetIndex As Int) As String`
- `SetDataSetLineWidth(DataSetIndex As Int, Width As Double)`
- `SetDataSetPointRadius(DataSetIndex As Int, Radius As Double)`
- `SetDataSetShowPoints(DataSetIndex As Int, Show As Boolean)`
- `SetDataSetShowValues(DataSetIndex As Int, Show As Boolean)`
- `GetDataSetShowValues(DataSetIndex As Int) As Boolean`
- `SetDataSetFillVisible(DataSetIndex As Int, Visible As Boolean)`
- `SetDataSetFillColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetFillAlpha(DataSetIndex As Int, Alpha As Int)`
- `SetDataSetFillGradient(DataSetIndex As Int, Gradient As Boolean)`
- `SetDataSetFillBaseline(DataSetIndex As Int, Baseline As Object)`
- `GetDataSetFillBaseline(DataSetIndex As Int) As Object`
- `SetDataSetValueLabelColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetValueLabelSize(DataSetIndex As Int, Size As Double)`
- `SetDataSetCandleColors(DataSetIndex As Int, IncreasingColor As Object, DecreasingColor As Object)`
- `SetDataSetLineMode(DataSetIndex As Int, Mode As Object)`
- `GetDataSetLineMode(DataSetIndex As Int) As Object`
- `SetDataSetCubicIntensity(DataSetIndex As Int, Intensity As Double)`
- `GetDataSetCubicIntensity(DataSetIndex As Int) As Double`
- `SetDataSetLineStyle(DataSetIndex As Int, Style As String)`
- `GetDataSetLineStyle(DataSetIndex As Int) As String`
- `SetDataSetDashPattern(DataSetIndex As Int, DashLength As Double, GapLength As Double)`
- `GetDataSetDashPattern(DataSetIndex As Int) As Map`
- `SetDataSetShape(DataSetIndex As Int, Shape As Object)`
- `SetDataSetMarkerShape(DataSetIndex As Int, Shape As Object)`
- `GetDataSetMarkerShape(DataSetIndex As Int) As Object`
- `SetDataSetMarkerFilled(DataSetIndex As Int, Filled As Boolean)`
- `GetDataSetMarkerFilled(DataSetIndex As Int) As Boolean`
- `SetDataSetDashed(DataSetIndex As Int, Dashed As Boolean)`
- `SetDataSetStack(DataSetIndex As Int, Values As List)`
- `SetDataSetHighlightEnabled(DataSetIndex As Int, Enabled As Boolean)`
- `GetDataSetHighlightEnabled(DataSetIndex As Int) As Boolean`
- `SetDataSetHighlightColor(DataSetIndex As Int, Color As Object)`
- `SetEntryColor(DataSetIndex As Int, EntryIndex As Int, Color As Object)`
- `AddLimitLine(Label As String, Value As Double, Color As Object, LineWidth As Object, Dashed As Boolean)`
- `AddLimitLinePosition(Label As String, Value As Double, Color As Object, LineWidth As Object, Dashed As Boolean, Position As Int)`
- `ClearLimitLines`
- `RemoveLimitLine(Label As String)`
- `AddLimitArea(MinVal As Double, MaxVal As Double, Color As Object)`
- `ClearLimitAreas`
- `SetCustomLegend(Labels As List, Colors As List)`
- `ClearCustomLegend`
- `SetChartTitle(Text As String)`
- `SetXAxisTitle(Text As String)`
- `SetYAxisTitle(Text As String)`
- `SetTitleAlignment(Align As Int)`
- `SetChartTitleAlignment(Align As Object)`
- `SetLegendVisible(Visible As Boolean)`
- `SetGridVisible(Visible As Boolean)`
- `SetXAxisLabelRotation(Deg As Double)`
- `SetZoomEnabled(Enabled As Boolean)`
- `SetPanEnabled(Enabled As Boolean)`
- `SetDonutMode(IsDonutMode As Boolean, HolePercent As Double)`
- `SetRingDash(Dash As Int, Space As Int)`
- `SetRingGradientEnabled(Enabled As Boolean)`
- `SetCenterTextEx(MainText As String, SubText As String)`
- `SetCenterImage(Url As String, Size As Int)`
- `SetShowPercentages(Enabled As Boolean)`
- `SetShowValues(Enabled As Boolean)`
- `SetYRange(MinVal As Double, MaxVal As Double)`
- `SetXRange(MinVal As Double, MaxVal As Double)`
- `ResetAxisRanges`
- `SetExtraOffsets(LeftPx As Double, TopPx As Double, RightPx As Double, BottomPx As Double)`
- `SetHeaderPadding(HorizontalPx As Int, TopPx As Int, BottomPx As Int)`
- `SetBadge(Text As String, TextColor As Object, BgColor As Object)`
- `SetCandleColors(UpColor As Object, DownColor As Object)`
- `SetRadialRingWidth(Width As Int)`
- `SetRadialRingSpacing(Spacing As Int)`
- `SetRadialInnerRadius(Radius As Double)`
- `SetRadialMaxValue(MaxVal As Double)`
- `SetBarMode(Mode As String)`
- `SetValueLabelRotation(Angle As Double)`
- `SetChartValueTextColor(Color As Object)`
- `SetChartValueFontSize(Size As Double)`
- `SetAxisTitleSize(Size As Int)`
- `SetAxisLabelSize(Size As Double)`
- `AnimateX(DurationMs As Int)`
- `AnimateY(DurationMs As Int)`
- `AnimateXY(DurationXMs As Int, DurationYMs As Int)`
- `AnimateXWithEasing(DurationMs As Int, Easing As Int)`
- `AnimateYWithEasing(DurationMs As Int, Easing As Int)`
- `AnimateXYWithEasing(DurationXMs As Int, DurationYMs As Int, Easing As Int)`
- `AnimateXYWithEasings(DurationXMs As Int, DurationYMs As Int, EasingX As Int, EasingY As Int)`
- `AnimateDataChange(DurationMs As Int)`
- `AnimateValue(DataSetIndex As Int, EntryIndex As Int, ToY As Double, DurationMs As Int)`
- `StopAnimations`
- `ZoomIn`
- `ZoomOut`
- `ResetZoom`
- `FitScreen`
- `Zoom(ScaleX As Double, ScaleY As Double, XValue As Double, YValue As Double)`
- `ZoomToCenter(ScaleX As Double, ScaleY As Double)`
- `ZoomAnimated(ScaleX As Double, ScaleY As Double, XValue As Double, YValue As Double, DurationMs As Int)`
- `MoveViewToX(XValue As Double)`
- `MoveViewTo(XValue As Double, YValue As Double)`
- `MoveViewToAnimated(XValue As Double, YValue As Double, Axis As Int, DurationMs As Int)`
- `CenterViewTo(XValue As Double, YValue As Double, Axis As Int)`
- `CenterViewToY(YValue As Double, Axis As Int)`
- `CenterViewToAnimated(XValue As Double, YValue As Double, Axis As Int, DurationMs As Int)`
- `SetVisibleXRange(MinVal As Double, MaxVal As Double)`
- `SetVisibleXRangeMaximum(MaxVal As Double)`
- `SetVisibleXRangeMinimum(MinVal As Double)`
- `SetVisibleYRange(MinVal As Double, MaxVal As Double, Axis As Int)`
- `SetVisibleYRangeMaximum(MaxVal As Double, Axis As Int)`
- `SetVisibleYRangeMinimum(MinVal As Double, Axis As Int)`
- `SetScaleMinima(ScaleX As Double, ScaleY As Double)`
- `SetViewPortOffsets(LeftPx As Double, TopPx As Double, RightPx As Double, BottomPx As Double)`
- `ResetViewPortOffsets`
- `DisableScroll`
- `EnableScroll`
- `Spin(DurationMs As Int, FromAngle As Double, ToAngle As Double, Easing As Int)`
- `SpinDefault(DurationMs As Int, FromAngle As Double, ToAngle As Double)`
- `ClearHighlight`
- `SelectEntry(DataSetIndex As Int, EntryIndex As Int)`
- `ClearSelection`
- `ClearSelectedPoint`
- `GetSelectedEntry As Map`
- `SetSelectionHitRadius(Radius As Double)`
- `GetSelectedStackIndex As Int`
- `GetSelectedAxis As Int`
- `GetLowestVisibleX As Double`
- `GetHighestVisibleX As Double`
- `GetVisibleXRange As Double`
- `GetZoomX As Double`
- `GetZoomY As Double`
- `IsFullyZoomedOut As Boolean`
- `IsHighlightActive As Boolean`
- `GetValuesByTouchPoint(X As Double, Y As Double, Axis As Int) As Map`
- `GetPixelForValues(X As Double, Y As Double, Axis As Int) As Map`
- `GetEntryByTouchPoint(X As Double, Y As Double) As Map`
- `GetDataSetByTouchPoint(X As Double, Y As Double) As Int`
- `GetEntryPosition(SeriesIndex As Int, EntryIndex As Int, Axis As Int) As Map`
- `GetBarBounds(SeriesIndex As Int, EntryIndex As Int) As Map`
- `GetIndexForAngle(Angle As Double) As Int`
- `GetAngleForPoint(X As Double, Y As Double) As Double`
- `DistanceToCenter(X As Double, Y As Double) As Double`
- `GetSliceAngle As Double`
- `GetRadarFactor As Double`
- `GetRadarYRange As Double`
- `GetOffsetForDrawingAtPoint(PosX As Double, PosY As Double) As Map`
- `GetFormattedValue(Value As Double, Axis As Int) As String`
- `GetVersion As String`
- `GetNativeChart As BANanoObject`
- `IsAnimating As Boolean`
- `ToDataURL(MimeType As String, Quality As Double) As String`
- `GetBitmap As String`
- `GetBitmapWH(WidthPx As Int, HeightPx As Int) As String`
- `ExportToPng As String`
- `SaveToDownloads(FileName As String) As String`
- `SaveToDownloadsEx(FileName As String, Format As String, Quality As Int) As String`
- `SaveToGallery(TitleText As String, Description As String) As Boolean`
- `SaveToGalleryEx(TitleText As String, Description As String, Format As String, Quality As Int) As Boolean`
- `SaveToPath(TitleText As String, PathOnStorage As String) As Boolean`
- `ViewImage(FilePath As String) As Boolean`
