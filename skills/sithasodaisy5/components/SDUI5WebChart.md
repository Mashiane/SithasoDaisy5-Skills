---
name: SDUI5WebChart
description: Source-verified SithasoDaisy5 SDUI5WebChart API, properties, events, defaults, methods, dependencies, and usage evidence.
---

# SDUI5WebChart

## Source References

- Framework source: `C:\b4j\workspace\0SithasoDaisy5\SDUI5WebChart.bas` (designer properties lines 20-159; Initialize line 370; events lines 8-18; SHA-256 `47ad0c7964513380cc55609063daaacc3bd272fc4572b6fc90797f1a5f29be25`; configured local snapshot, no Git metadata in that checkout).
- Framework registration: `SithasoDaisy5.b4j` `Module145=SDUI5WebChart`; project SHA-256 `9dc6168e02bc7e66fd671ee0b273648451b6a096a2b14144b5cb66aa3e66a2b3`.
- Framework demo snapshot evidence: no direct `As`/`New SDUI5WebChart` reference in the audited framework `pg*.bas` snapshot (`C:\b4j\workspace\0SithasoDaisy5DemoCode\B4J\pg*.bas`, checked 2026-12-14).
- External BANano demo evidence (separate from framework API authority): `C:\b4a\workspace\B4XChartKick\demo\BANano` (`SithasoDaisy5WebCharts.b4j`) — `pgIndex.bas` calls `BANano.Await(App.UsesWebCharts)`; `pgHome.bas` initializes and mounts `starterChart As SDUI5WebChart`; `pgViewer.bas` declares `chartViewer As SDUI5WebChart`; `modExamples1.bas`–`modExamples4.bas` implement `Build001`–`Build133`. See the companion [sd5-web-chart](../../sd5-web-chart/SKILL.md) skill and [example-index.md](../../sd5-web-chart/references/example-index.md).

## Core Idea

B4J wrapper for SithasoWebCharts. Its source exposes designer properties, chart data/configuration methods, presets, update batching, and events. Framework API authority comes from `SDUI5WebChart.bas` (and `SithasoDaisy5.b4j`); the audited framework `pg*.bas` demo snapshot contains no direct `As`/`New SDUI5WebChart` declaration, while the external B4XChartKick BANano demo exercises live initialization and 133 chart examples (`Build001`–`Build133`).

## Lifecycle and Dependencies

- Call `BANano.Await(app.UsesWebCharts)` before `Initialize`; source checks that the lazy-loaded asset bundle is available during initialization. The loader is provided by `SDUI5App`.
- The source API is `Initialize(Callback As Object, Name As String, EventName As String)`, property assignment, then `BANano.Await(component.AddComponent)`. Use an already-mounted `SDUI5Column` as the parent for visual components.
- `DesignerCreateView` is framework-internal; application code does not call it.

## Designer Properties

| Key | Type | Default | Allowed values | Setter | Getter |
|---|---|---|---|---|---|
| `ParentID` | String | `""` | Not enumerated | `setParentID` | `getParentID` |
| `ChartType` | String | `line` | line, column, bar, pie, scatter, bubble, radar, combo, candle, polar-area, radial | `setChartType` | `getChartType` |
| `Theme` | String | `default` | default, nightfall, nightfall-dark, material, pastel, cyberpunk, liberty | `setTheme` | `getTheme` |
| `Title` | String | `""` | Not enumerated | `setTitle` | `getTitle` |
| `ShowTitle` | Boolean | `False` | Not enumerated | `setShowTitle` | `getShowTitle` |
| `TitleColor` | String | `""` | Not enumerated | `setTitleColor` | `getTitleColor` |
| `TitleSize` | Int | `12` | Not enumerated | `setTitleSize` | `getTitleSize` |
| `TitleBold` | Boolean | `False` | Not enumerated | `setTitleBold` | `getTitleBold` |
| `TitleGravity` | String | `left` | left, center, right | `setTitleGravity` | `getTitleGravity` |
| `Subtitle` | String | `""` | Not enumerated | `setSubtitle` | `getSubtitle` |
| `ShowSubtitle` | Boolean | `False` | Not enumerated | `setShowSubtitle` | `getShowSubtitle` |
| `SubtitleColor` | String | `""` | Not enumerated | `setSubtitleColor` | `getSubtitleColor` |
| `SubtitleSize` | Int | `11` | Not enumerated | `setSubtitleSize` | `getSubtitleSize` |
| `SubtitleBold` | Boolean | `False` | Not enumerated | `setSubtitleBold` | `getSubtitleBold` |
| `SubtitleGravity` | String | `left` | left, center, right | `setSubtitleGravity` | `getSubtitleGravity` |
| `BadgeText` | String | `""` | Not enumerated | `setBadgeText` | `getBadgeText` |
| `BadgeTextColor` | String | `""` | Not enumerated | `setBadgeTextColor` | `getBadgeTextColor` |
| `BadgeBackgroundColor` | String | `""` | Not enumerated | `setBadgeBackgroundColor` | `getBadgeBackgroundColor` |
| `BackgroundColor` | String | `""` | Not enumerated | `setBackgroundColor` | `getBackgroundColor` |
| `CornerRadius` | Int | `0` | Not enumerated | `setCornerRadius` | `getCornerRadius` |
| `Elevation` | Int | `0` | Not enumerated | `setElevation` | `getElevation` |
| `Palette` | String | `""` | Not enumerated | `setPalette` | `getPalette` |
| `NoDataText` | String | `No data yet` | Not enumerated | `setNoDataText` | `getNoDataText` |
| `Loading` | Boolean | `False` | Not enumerated | `setLoading` | `getLoading` |
| `LoadingText` | String | `""` | Not enumerated | `setLoadingText` | `getLoadingText` |
| `SampleLabels` | String | `""` | Not enumerated | `setSampleLabels` | `getSampleLabels` |
| `SampleValues` | String | `""` | Not enumerated | `setSampleValues` | `getSampleValues` |
| `LegendEnabled` | String | `show` | auto, show, hide | `setLegendEnabled` | `getLegendEnabled` |
| `LegendPosition` | String | `bottom` | right, left, bottom, top | `setLegendPosition` | `getLegendPosition` |
| `LegendTextColor` | String | `""` | Not enumerated | `setLegendTextColor` | `getLegendTextColor` |
| `LegendFontSize` | Int | `10` | Not enumerated | `setLegendFontSize` | `getLegendFontSize` |
| `LegendForm` | String | `square` | default, square, circle, line | `setLegendForm` | `getLegendForm` |
| `LegendFormSize` | Float | `8` | Not enumerated | `setLegendFormSize` | `getLegendFormSize` |
| `LegendDrawInside` | Boolean | `False` | Not enumerated | `setLegendDrawInside` | `getLegendDrawInside` |
| `LegendOrientation` | String | `auto` | auto, horizontal, vertical | `setLegendOrientation` | `getLegendOrientation` |
| `LegendDirection` | String | `auto` | auto, ltr, rtl | `setLegendDirection` | `getLegendDirection` |
| `XTitle` | String | `""` | Not enumerated | `setXTitle` | `getXTitle` |
| `YTitle` | String | `""` | Not enumerated | `setYTitle` | `getYTitle` |
| `XTitleColor` | String | `""` | Not enumerated | `setXTitleColor` | `getXTitleColor` |
| `YTitleColor` | String | `""` | Not enumerated | `setYTitleColor` | `getYTitleColor` |
| `XTitleSize` | Int | `11` | Not enumerated | `setXTitleSize` | `getXTitleSize` |
| `YTitleSize` | Int | `11` | Not enumerated | `setYTitleSize` | `getYTitleSize` |
| `YTitlePosition` | String | `left` | top, left, right | `setYTitlePosition` | `getYTitlePosition` |
| `AxisPrefix` | String | `""` | Not enumerated | `setAxisPrefix` | `getAxisPrefix` |
| `AxisSuffix` | String | `""` | Not enumerated | `setAxisSuffix` | `getAxisSuffix` |
| `Decimals` | Int | `-1` | Not enumerated | `setDecimals` | `getDecimals` |
| `ThousandSeparator` | Boolean | `False` | Not enumerated | `setThousandSeparator` | `getThousandSeparator` |
| `LabelCount` | Int | `6` | Not enumerated | `setLabelCount` | `getLabelCount` |
| `AxisMinimum` | Float | `-999999` | Not enumerated | `setAxisMinimum` | `getAxisMinimum` |
| `AxisMaximum` | Float | `999999` | Not enumerated | `setAxisMaximum` | `getAxisMaximum` |
| `ShowRightAxis` | Boolean | `False` | Not enumerated | `setShowRightAxis` | `getShowRightAxis` |
| `XAxisPosition` | String | `top` | bottom, top, both-sided, top-inside, bottom-inside | `setXAxisPosition` | `getXAxisPosition` |
| `XLabelAngle` | Float | `0` | Not enumerated | `setXLabelAngle` | `getXLabelAngle` |
| `InvertedY` | Boolean | `False` | Not enumerated | `setInvertedY` | `getInvertedY` |
| `DrawGrid` | Boolean | `True` | Not enumerated | `setDrawGrid` | `getDrawGrid` |
| `DrawXGrid` | Boolean | `True` | Not enumerated | `setDrawXGrid` | `getDrawXGrid` |
| `DrawYGrid` | Boolean | `True` | Not enumerated | `setDrawYGrid` | `getDrawYGrid` |
| `DrawDashedGrid` | Boolean | `False` | Not enumerated | `setDrawDashedGrid` | `getDrawDashedGrid` |
| `GridColor` | String | `""` | Not enumerated | `setGridColor` | `getGridColor` |
| `DrawAxisLine` | Boolean | `True` | Not enumerated | `setDrawAxisLine` | `getDrawAxisLine` |
| `DrawAxisValues` | Boolean | `True` | Not enumerated | `setDrawAxisValues` | `getDrawAxisValues` |
| `DrawZeroLine` | Boolean | `False` | Not enumerated | `setDrawZeroLine` | `getDrawZeroLine` |
| `DrawBorders` | Boolean | `False` | Not enumerated | `setDrawBorders` | `getDrawBorders` |
| `BorderColor` | String | `""` | Not enumerated | `setBorderColor` | `getBorderColor` |
| `DrawValues` | Boolean | `True` | Not enumerated | `setDrawValues` | `getDrawValues` |
| `ValueTextColor` | String | `""` | Not enumerated | `setValueTextColor` | `getValueTextColor` |
| `ValueFontSize` | Float | `7` | Not enumerated | `setValueFontSize` | `getValueFontSize` |
| `ValueAngle` | Float | `0` | Not enumerated | `setValueAngle` | `getValueAngle` |
| `ValueAlign` | String | `center` | left, center, right | `setValueAlign` | `getValueAlign` |
| `LineWidth` | Float | `1` | Not enumerated | `setLineWidth` | `getLineWidth` |
| `LineMode` | String | `linear` | linear, stepped, cubic-bezier, horizontal-bezier | `setLineMode` | `getLineMode` |
| `CircleRadius` | Float | `4` | Not enumerated | `setCircleRadius` | `getCircleRadius` |
| `DrawCirclesEnabled` | Boolean | `True` | Not enumerated | `setDrawCirclesEnabled` | `getDrawCirclesEnabled` |
| `DrawFilledEnabled` | Boolean | `False` | Not enumerated | `setDrawFilledEnabled` | `getDrawFilledEnabled` |
| `FillColor` | String | `""` | Not enumerated | `setFillColor` | `getFillColor` |
| `FillAlpha` | Int | `85` | Not enumerated | `setFillAlpha` | `getFillAlpha` |
| `FillGradient` | Boolean | `False` | Not enumerated | `setFillGradient` | `getFillGradient` |
| `Stacked` | Boolean | `False` | Not enumerated | `setStacked` | `getStacked` |
| `StackLabels` | String | `""` | Not enumerated | `setStackLabels` | `getStackLabels` |
| `BarWidth` | Float | `0.85` | Not enumerated | `setBarWidth` | `getBarWidth` |
| `BarCornerRadius` | Float | `0` | Not enumerated | `setBarCornerRadius` | `getBarCornerRadius` |
| `BarCornerStyle` | String | `all` | all, tip, none | `setBarCornerStyle` | `getBarCornerStyle` |
| `BarGradient` | Boolean | `False` | Not enumerated | `setBarGradient` | `getBarGradient` |
| `PillShape` | Boolean | `False` | Not enumerated | `setPillShape` | `getPillShape` |
| `DrawValueAboveBar` | Boolean | `True` | Not enumerated | `setDrawValueAboveBar` | `getDrawValueAboveBar` |
| `DrawBarShadow` | Boolean | `False` | Not enumerated | `setDrawBarShadow` | `getDrawBarShadow` |
| `BarShadowColor` | String | `""` | Not enumerated | `setBarShadowColor` | `getBarShadowColor` |
| `StackGap` | Float | `0` | Not enumerated | `setStackGap` | `getStackGap` |
| `StackSectionsRounded` | Boolean | `False` | Not enumerated | `setStackSectionsRounded` | `getStackSectionsRounded` |
| `IsDonut` | Boolean | `True` | Not enumerated | `setIsDonut` | `getIsDonut` |
| `HoleRadius` | Float | `50` | Not enumerated | `setHoleRadius` | `getHoleRadius` |
| `HoleColor` | String | `""` | Not enumerated | `setHoleColor` | `getHoleColor` |
| `SliceSpace` | Float | `0` | Not enumerated | `setSliceSpace` | `getSliceSpace` |
| `SliceCornerRadius` | Float | `0` | Not enumerated | `setSliceCornerRadius` | `getSliceCornerRadius` |
| `PadAngle` | Float | `0` | Not enumerated | `setPadAngle` | `getPadAngle` |
| `SliceGradient` | Boolean | `False` | Not enumerated | `setSliceGradient` | `getSliceGradient` |
| `DrawEntryLabels` | Boolean | `True` | Not enumerated | `setDrawEntryLabels` | `getDrawEntryLabels` |
| `EntryLabelColor` | String | `""` | Not enumerated | `setEntryLabelColor` | `getEntryLabelColor` |
| `CenterText` | String | `""` | Not enumerated | `setCenterText` | `getCenterText` |
| `CenterSubtext` | String | `""` | Not enumerated | `setCenterSubtext` | `getCenterSubtext` |
| `UsePercentValues` | Boolean | `False` | Not enumerated | `setUsePercentValues` | `getUsePercentValues` |
| `MaxAngle` | Float | `360` | Not enumerated | `setMaxAngle` | `getMaxAngle` |
| `RotationAngle` | Float | `270` | Not enumerated | `setRotationAngle` | `getRotationAngle` |
| `RingWidth` | Int | `16` | Not enumerated | `setRingWidth` | `getRingWidth` |
| `RingGap` | Int | `8` | Not enumerated | `setRingGap` | `getRingGap` |
| `RingGradient` | Boolean | `False` | Not enumerated | `setRingGradient` | `getRingGradient` |
| `RingEndLabels` | Boolean | `False` | Not enumerated | `setRingEndLabels` | `getRingEndLabels` |
| `ScatterShape` | String | `square` | square, circle, triangle, cross, x, chevron-up, chevron-down | `setScatterShape` | `getScatterShape` |
| `ScatterShapeSize` | Float | `7.5` | Not enumerated | `setScatterShapeSize` | `getScatterShapeSize` |
| `NormalizeBubbleSize` | Boolean | `True` | Not enumerated | `setNormalizeBubbleSize` | `getNormalizeBubbleSize` |
| `DrawWebEnabled` | Boolean | `True` | Not enumerated | `setDrawWebEnabled` | `getDrawWebEnabled` |
| `WebColor` | String | `""` | Not enumerated | `setWebColor` | `getWebColor` |
| `WebLineWidth` | Float | `1.5` | Not enumerated | `setWebLineWidth` | `getWebLineWidth` |
| `CandleIncreasingColor` | String | `""` | Not enumerated | `setCandleIncreasingColor` | `getCandleIncreasingColor` |
| `CandleDecreasingColor` | String | `""` | Not enumerated | `setCandleDecreasingColor` | `getCandleDecreasingColor` |
| `CandleIncreasingFill` | Boolean | `False` | Not enumerated | `setCandleIncreasingFill` | `getCandleIncreasingFill` |
| `TouchEnabled` | Boolean | `True` | Not enumerated | `setTouchEnabled` | `getTouchEnabled` |
| `AllowZoom` | Boolean | `True` | Not enumerated | `setAllowZoom` | `getAllowZoom` |
| `PinchZoom` | Boolean | `False` | Not enumerated | `setPinchZoom` | `getPinchZoom` |
| `DoubleTapZoom` | Boolean | `True` | Not enumerated | `setDoubleTapZoom` | `getDoubleTapZoom` |
| `DragEnabled` | Boolean | `True` | Not enumerated | `setDragEnabled` | `getDragEnabled` |
| `HighlightPerDrag` | Boolean | `True` | Not enumerated | `setHighlightPerDrag` | `getHighlightPerDrag` |
| `Animate` | Boolean | `False` | Not enumerated | `setAnimate` | `getAnimate` |
| `AnimateXYEnabled` | Boolean | `False` | Not enumerated | `setAnimateXYEnabled` | `getAnimateXYEnabled` |
| `AnimationDuration` | Int | `650` | Not enumerated | `setAnimationDuration` | `getAnimationDuration` |
| `AnimationEasing` | Int | `5` | Not enumerated | `setAnimationEasing` | `getAnimationEasing` |
| `Width` | String | `100%` | Not enumerated | `setWidth` | `getWidth` |
| `Height` | String | `400px` | Not enumerated | `setHeight` | `getHeight` |
| `Rounded` | String | `none` | 0, 2xl, 3xl, full, lg, md, none, rounded, sm, xl | `setRounded` | `getRounded` |
| `RoundedBox` | Boolean | `False` | Not enumerated | `setRoundedBox` | `getRoundedBox` |
| `Shadow` | String | `none` | 2xl, inner, lg, md, none, shadow, sm, xl | `setShadow` | `getShadow` |
| `Visible` | Boolean | `True` | Not enumerated | `setVisible` | `getVisible` |
| `Enabled` | Boolean | `True` | Not enumerated | `setEnabled` | `getEnabled` |
| `PositionStyle` | String | `none` | absolute, fixed, none, relative, static, sticky | `setPositionStyle` | `getPositionStyle` |
| `Position` | String | `t=?; b=?; r=?; l=?` | Not enumerated | `setPosition` | `getPosition` |
| `MarginAXYTBLR` | String | `a=?; x=?; y=?; t=?; b=?; l=?; r=?` | Not enumerated | `setMarginAXYTBLR` | `getMarginAXYTBLR` |
| `PaddingAXYTBLR` | String | `a=?; x=?; y=?; t=?; b=?; l=?; r=?` | Not enumerated | `setPaddingAXYTBLR` | `getPaddingAXYTBLR` |
| `RawClasses` | String | `""` | Not enumerated | `setClasses` | `getClasses` |
| `RawStyles` | String | `""` | Not enumerated | `setStyles` | `getStyles` |
| `RawAttributes` | String | `""` | Not enumerated | `setAttributes` | `getAttributes` |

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

Event names and argument signatures above are the source `#Event` declarations.

## Public Methods (217)

- `Initialize (Callback As Object, Name As String, EventName As String)`
- `getID() As String`
- `AddComponent`
- `Remove()`
- `getHere() As String`
- `DesignerCreateView (Target As BANanoElement, Props As Map)`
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

## Public Constants (132)

- `CHART_LINE As Int = 0`
- `CHART_COLUMN As Int = 1`
- `CHART_BAR As Int = 2`
- `CHART_PIE As Int = 3`
- `CHART_SCATTER As Int = 4`
- `CHART_BUBBLE As Int = 5`
- `CHART_RADAR As Int = 6`
- `CHART_COMBO As Int = 7`
- `CHART_CANDLE As Int = 8`
- `CHART_POLAR_AREA As Int = 9`
- `CHART_RADIAL As Int = 10`
- `SERIES_DEFAULT As Int = -1`
- `SERIES_LINE As Int = 0`
- `SERIES_BAR As Int = 1`
- `SERIES_SCATTER As Int = 4`
- `SERIES_BUBBLE As Int = 5`
- `SERIES_CANDLE As Int = 8`
- `LEGEND_AUTO As Int = 0`
- `LEGEND_SHOW As Int = 1`
- `LEGEND_HIDE As Int = 2`
- `LEGEND_RIGHT As Int = 0`
- `LEGEND_LEFT As Int = 1`
- `LEGEND_BOTTOM As Int = 2`
- `LEGEND_TOP As Int = 3`
- `LEGEND_FORM_DEFAULT As Int = 0`
- `LEGEND_FORM_SQUARE As Int = 1`
- `LEGEND_FORM_CIRCLE As Int = 2`
- `LEGEND_FORM_LINE As Int = 3`
- `LEGEND_ORIENT_AUTO As Int = 0`
- `LEGEND_ORIENT_HORIZONTAL As Int = 1`
- `LEGEND_ORIENT_VERTICAL As Int = 2`
- `LEGEND_DIR_AUTO As Int = 0`
- `LEGEND_DIR_LEFT_TO_RIGHT As Int = 1`
- `LEGEND_DIR_RIGHT_TO_LEFT As Int = 2`
- `RING_CAP_BUTT As Int = 0`
- `RING_CAP_ROUND As Int = 1`
- `MODE_LINEAR As Int = 0`
- `MODE_STEPPED As Int = 1`
- `MODE_CUBIC_BEZIER As Int = 2`
- `MODE_HORIZONTAL_BEZIER As Int = 3`
- `SHAPE_SQUARE As Int = 0`
- `SHAPE_CIRCLE As Int = 1`
- `SHAPE_TRIANGLE As Int = 2`
- `SHAPE_CROSS As Int = 3`
- `SHAPE_X As Int = 4`
- `SHAPE_CHEVRON_UP As Int = 5`
- `SHAPE_CHEVRON_DOWN As Int = 6`
- `XAXIS_BOTTOM As Int = 0`
- `XAXIS_TOP As Int = 1`
- `XAXIS_BOTH_SIDED As Int = 2`
- `XAXIS_TOP_INSIDE As Int = 3`
- `XAXIS_BOTTOM_INSIDE As Int = 4`
- `AXIS_LEFT As Int = 0`
- `AXIS_RIGHT As Int = 1`
- `YLABEL_OUTSIDE As Int = 0`
- `YLABEL_INSIDE As Int = 1`
- `YTITLE_TOP As Int = 0`
- `YTITLE_LEFT As Int = 1`
- `YTITLE_RIGHT As Int = 2`
- `VALUE_POS_INSIDE As Int = 0`
- `VALUE_POS_OUTSIDE As Int = 1`
- `VALUE_ALIGN_LEFT As Int = 0`
- `VALUE_ALIGN_CENTER As Int = 1`
- `VALUE_ALIGN_RIGHT As Int = 2`
- `TITLE_ALIGN_LEFT As Int = 0`
- `TITLE_ALIGN_CENTER As Int = 1`
- `TITLE_ALIGN_RIGHT As Int = 2`
- `BAR_CORNER_ALL As Int = 0`
- `BAR_CORNER_TIP As Int = 1`
- `BAR_CORNER_NONE As Int = 2`
- `LIMIT_LINE_POS_LEFT_TOP As Int = 0`
- `LIMIT_LINE_POS_LEFT_BOTTOM As Int = 1`
- `LIMIT_LINE_POS_RIGHT_TOP As Int = 2`
- `LIMIT_LINE_POS_RIGHT_BOTTOM As Int = 3`
- `HIGHLIGHT_SPAN_FULL As Int = 0`
- `HIGHLIGHT_SPAN_TO_ENTRY As Int = 1`
- `HIGHLIGHT_SPAN_FROM_ENTRY As Int = 2`
- `THEME_DEFAULT As Int = 0`
- `THEME_NIGHTFALL As Int = 1`
- `THEME_NIGHTFALL_DARK As Int = 2`
- `THEME_MATERIAL As Int = 3`
- `THEME_PASTEL As Int = 4`
- `THEME_CYBERPUNK As Int = 5`
- `THEME_LIBERTY As Int = 6`
- `NIGHTFALL_ACCENT As Int = -13650762 '0xFF2FB4B6`
- `NIGHTFALL_CORAL As Int = -429978 '0xFFF97066`
- `NIGHTFALL_AMBER As Int = -675775 '0xFFF5B041`
- `NIGHTFALL_VIOLET As Int = -7635722 '0xFF8B7CF6`
- `NIGHTFALL_GREEN As Int = -10628194 '0xFF5DD39E`
- `NIGHTFALL_CARD As Int = -1 '0xFFFFFFFF`
- `NIGHTFALL_TEXT As Int = -15788246 '0xFF0F172A`
- `NIGHTFALL_MUTED As Int = -10193781 '0xFF64748B`
- `NIGHTFALL_GRID As Int = -1906448 '0xFFE2E8F0`
- `NIGHTFALL_TRACK As Int = -1117449 '0xFFEEF2F7`
- `EASING_LINEAR As Int = 0`
- `EASING_EASE_IN_QUAD As Int = 1`
- `EASING_EASE_OUT_QUAD As Int = 2`
- `EASING_EASE_IN_OUT_QUAD As Int = 3`
- `EASING_EASE_IN_CUBIC As Int = 4`
- `EASING_EASE_OUT_CUBIC As Int = 5`
- `EASING_EASE_IN_OUT_CUBIC As Int = 6`
- `EASING_EASE_IN_QUART As Int = 7`
- `EASING_EASE_OUT_QUART As Int = 8`
- `EASING_EASE_IN_OUT_QUART As Int = 9`
- `EASING_EASE_IN_SINE As Int = 10`
- `EASING_EASE_OUT_SINE As Int = 11`
- `EASING_EASE_IN_OUT_SINE As Int = 12`
- `EASING_EASE_IN_EXPO As Int = 13`
- `EASING_EASE_OUT_EXPO As Int = 14`
- `EASING_EASE_IN_OUT_EXPO As Int = 15`
- `EASING_EASE_IN_CIRC As Int = 16`
- `EASING_EASE_OUT_CIRC As Int = 17`
- `EASING_EASE_IN_OUT_CIRC As Int = 18`
- `EASING_EASE_IN_ELASTIC As Int = 19`
- `EASING_EASE_OUT_ELASTIC As Int = 20`
- `EASING_EASE_IN_OUT_ELASTIC As Int = 21`
- `EASING_EASE_IN_BACK As Int = 22`
- `EASING_EASE_OUT_BACK As Int = 23`
- `EASING_EASE_IN_OUT_BACK As Int = 24`
- `EASING_EASE_IN_BOUNCE As Int = 25`
- `EASING_EASE_OUT_BOUNCE As Int = 26`
- `EASING_EASE_IN_OUT_BOUNCE As Int = 27`
- `GESTURE_NONE As Int = 0`
- `GESTURE_DRAG As Int = 1`
- `GESTURE_X_ZOOM As Int = 2`
- `GESTURE_Y_ZOOM As Int = 3`
- `GESTURE_PINCH_ZOOM As Int = 4`
- `GESTURE_ROTATE As Int = 5`
- `GESTURE_SINGLE_TAP As Int = 6`
- `GESTURE_DOUBLE_TAP As Int = 7`
- `GESTURE_LONG_PRESS As Int = 8`
- `GESTURE_FLING As Int = 9`

## Private Methods (35)

- `SetDefaults`
- `BindChartEvents`
- `EventDetailMap(e As BANanoEvent) As Map`
- `ReadEventNum(m As Map, Key As String) As Double`
- `ReadEventInt(m As Map, Key As String) As Int`
- `InternalValueSelected(e As BANanoEvent) 'ignore`
- `InternalValueSelectedEx(e As BANanoEvent) 'ignore`
- `InternalNothingSelected(e As BANanoEvent) 'ignore`
- `InternalChartClicked(e As BANanoEvent) 'ignore`
- `InternalChartLongClicked(e As BANanoEvent) 'ignore`
- `InternalChartDoubleTapped(e As BANanoEvent) 'ignore`
- `InternalChartScaled(e As BANanoEvent) 'ignore`
- `InternalChartTranslated(e As BANanoEvent) 'ignore`
- `InternalChartFlung(e As BANanoEvent) 'ignore`
- `InternalGestureStart(e As BANanoEvent) 'ignore`
- `InternalGestureEnd(e As BANanoEvent) 'ignore`
- `NormalizeCssDim(v As String, fallback As String) As String`
- `NormalizeChartColor(v As Object) As Object`
- `ResolveChartType(v As Object) As Int`
- `ResolveTheme(v As Object) As Int`
- `ResolveAlign(v As Object) As Int`
- `ResolveLegendEnabled(v As Object) As Int`
- `ResolveLegendPosition(v As Object) As Int`
- `ResolveLegendForm(v As Object) As Int`
- `ResolveLegendOrientation(v As Object) As Int`
- `ResolveLegendDirection(v As Object) As Int`
- `ResolveYTitlePosition(v As Object) As Int`
- `ResolveXAxisPosition(v As Object) As Int`
- `ResolveLineMode(v As Object) As Int`
- `ResolveBarCornerStyle(v As Object) As Int`
- `ResolveScatterShape(v As Object) As Int`
- `CDbl(v As Object) As Double`
- `BuildInitialPropsMap(Props As Map) As Map`
- `ApplyChartProp(PropName As String, Val As Object)`
- `ReadChartProp(PropName As String, Fallback As Object) As Object`

## Key Setters (74)

- `SetDataSetType(DataSetIndex As Int, SeriesType As Object)`
- `SetDataSetColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetColors(DataSetIndex As Int, Colors As List)`
- `SetDataSetName(DataSetIndex As Int, Name As String)`
- `SetDataSetVisible(DataSetIndex As Int, Visible As Boolean)`
- `SetDataSetAxis(DataSetIndex As Int, Axis As String)`
- `SetDataSetYAxis(DataSetIndex As Int, Axis As String)`
- `SetDataSetLineWidth(DataSetIndex As Int, Width As Double)`
- `SetDataSetPointRadius(DataSetIndex As Int, Radius As Double)`
- `SetDataSetShowPoints(DataSetIndex As Int, Show As Boolean)`
- `SetDataSetShowValues(DataSetIndex As Int, Show As Boolean)`
- `SetDataSetFillVisible(DataSetIndex As Int, Visible As Boolean)`
- `SetDataSetFillColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetFillAlpha(DataSetIndex As Int, Alpha As Int)`
- `SetDataSetFillGradient(DataSetIndex As Int, Gradient As Boolean)`
- `SetDataSetFillBaseline(DataSetIndex As Int, Baseline As Object)`
- `SetDataSetValueLabelColor(DataSetIndex As Int, Color As Object)`
- `SetDataSetValueLabelSize(DataSetIndex As Int, Size As Double)`
- `SetDataSetCandleColors(DataSetIndex As Int, IncreasingColor As Object, DecreasingColor As Object)`
- `SetDataSetLineMode(DataSetIndex As Int, Mode As Object)`
- `SetDataSetCubicIntensity(DataSetIndex As Int, Intensity As Double)`
- `SetDataSetLineStyle(DataSetIndex As Int, Style As String)`
- `SetDataSetDashPattern(DataSetIndex As Int, DashLength As Double, GapLength As Double)`
- `SetDataSetShape(DataSetIndex As Int, Shape As Object)`
- `SetDataSetMarkerShape(DataSetIndex As Int, Shape As Object)`
- `SetDataSetMarkerFilled(DataSetIndex As Int, Filled As Boolean)`
- `SetDataSetDashed(DataSetIndex As Int, Dashed As Boolean)`
- `SetDataSetStack(DataSetIndex As Int, Values As List)`
- `SetDataSetHighlightEnabled(DataSetIndex As Int, Enabled As Boolean)`
- `SetDataSetHighlightColor(DataSetIndex As Int, Color As Object)`
- `SetEntryColor(DataSetIndex As Int, EntryIndex As Int, Color As Object)`
- `SetCustomLegend(Labels As List, Colors As List)`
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
- `SetVisibleXRange(MinVal As Double, MaxVal As Double)`
- `SetVisibleXRangeMaximum(MaxVal As Double)`
- `SetVisibleXRangeMinimum(MinVal As Double)`
- `SetVisibleYRange(MinVal As Double, MaxVal As Double, Axis As Int)`
- `SetVisibleYRangeMaximum(MaxVal As Double, Axis As Int)`
- `SetVisibleYRangeMinimum(MinVal As Double, Axis As Int)`
- `SetScaleMinima(ScaleX As Double, ScaleY As Double)`
- `SetViewPortOffsets(LeftPx As Double, TopPx As Double, RightPx As Double, BottomPx As Double)`
- `SetSelectionHitRadius(Radius As Double)`

## Getters (30)

- `getID() As String`
- `getHere() As String`
- `GetSeriesData(DataSetIndex As Int) As List`
- `GetSeriesName(DataSetIndex As Int) As String`
- `GetEntryCount(DataSetIndex As Int) As Int`
- `GetEntry(DataSetIndex As Int, EntryIndex As Int) As Object`
- `GetDataSetType(DataSetIndex As Int) As String`
- `GetDataSetName(DataSetIndex As Int) As String`
- `GetDataSetVisible(DataSetIndex As Int) As Boolean`
- `GetDataSetYAxis(DataSetIndex As Int) As String`
- `GetDataSetShowValues(DataSetIndex As Int) As Boolean`
- `GetDataSetFillBaseline(DataSetIndex As Int) As Object`
- `GetDataSetLineMode(DataSetIndex As Int) As Object`
- `GetDataSetCubicIntensity(DataSetIndex As Int) As Double`
- `GetDataSetLineStyle(DataSetIndex As Int) As String`
- `GetDataSetDashPattern(DataSetIndex As Int) As Map`
- `GetDataSetMarkerShape(DataSetIndex As Int) As Object`
- `GetDataSetMarkerFilled(DataSetIndex As Int) As Boolean`
- `GetDataSetHighlightEnabled(DataSetIndex As Int) As Boolean`
- `GetValuesByTouchPoint(X As Double, Y As Double, Axis As Int) As Map`
- `GetPixelForValues(X As Double, Y As Double, Axis As Int) As Map`
- `GetEntryByTouchPoint(X As Double, Y As Double) As Map`
- `GetDataSetByTouchPoint(X As Double, Y As Double) As Int`
- `GetEntryPosition(SeriesIndex As Int, EntryIndex As Int, Axis As Int) As Map`
- `GetBarBounds(SeriesIndex As Int, EntryIndex As Int) As Map`
- `GetIndexForAngle(Angle As Double) As Int`
- `GetAngleForPoint(X As Double, Y As Double) As Double`
- `GetOffsetForDrawingAtPoint(PosX As Double, PosY As Double) As Map`
- `GetFormattedValue(Value As Double, Axis As Int) As String`
- `GetBitmapWH(WidthPx As Int, HeightPx As Int) As String`

## Verified Demo Usage

No direct `As`/`New SDUI5WebChart` reference was detected in the audited framework `pg*.bas` demo snapshot (`C:\b4j\workspace\0SithasoDaisy5DemoCode\B4J\pg*.bas`). Separately, the external B4XChartKick BANano demo (`C:\b4a\workspace\B4XChartKick\demo\BANano`) demonstrates `SDUI5WebChart` across `pgIndex.bas` (`BANano.Await(App.UsesWebCharts)`), `pgHome.bas` (initialization, mounting, and `BeginUpdate`/`EndUpdate` series setup), `pgViewer.bas` (`chartViewer As SDUI5WebChart`), and `modExamples1.bas`–`modExamples4.bas` (`Build001`–`Build133`); see [sd5-web-chart](../../sd5-web-chart/SKILL.md) and [example-index.md](../../sd5-web-chart/references/example-index.md).

The minimal snippet below demonstrates source-verified initialization and mounting. The additional API composition in the next section is verified against `SDUI5WebChart.bas`, keeping framework API authority distinct from external demo evidence.

## Code Example

```vb
BANano.Await(app.UsesWebCharts)

Dim chart As SDUI5WebChart 'ignore
chart.Initialize(Me, "chart", "chart")
chart.ParentID = "SDUI5Column1"
BANano.Await(chart.AddComponent)
```

## Source-Verified Chart Configuration

These method signatures and the `CHART_COLUMN` constant are declared in `SDUI5WebChart.bas`. This is a source-verified framework API composition, not copied from the audited framework `pg*.bas` snapshot or an external demo.

```vb
BANano.Await(app.UsesWebCharts)
Dim chart As SDUI5WebChart 'ignore
chart.Initialize(Me, "chart", "chart")
chart.ParentID = "SDUI5Column1"
chart.Width = "100%"
chart.Height = "400px"
BANano.Await(chart.AddComponent)

chart.BeginUpdate
chart.ChartType = chart.CHART_COLUMN
chart.Title = "Visitors"
chart.ShowTitle = True
Dim dataSetIndex As Int = chart.AddDataSet("Visitors", 0)
chart.AddLabels(Array("Jan", "Feb", "Mar"))
chart.AddValues(dataSetIndex, Array(12, 19, 15))
chart.EndUpdate
```
