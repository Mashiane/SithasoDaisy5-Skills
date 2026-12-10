# Web API Catalog & B4A Parity Deltas (`SDUI5WebChart`)

**Source:** `C:\b4j\workspace\0SithasoDaisy5\SDUI5WebChart.bas` (4,409 lines, 808 `Sub`s: 132 constants, 11 events, 140 Designer properties, 217 Public Subs, 351 setters, 324 getters) and `SithasoWebCharts.min.js` (`SithasoWebCharts 2.0 / Chart.js 4.6.3`).

For the full line-by-line auto-generated member inventory (all 140 Designer properties and 808 Subs), consult [SDUI5WebChart.md](../../sithasodaisy5/components/SDUI5WebChart.md).

## 1. Constants (132 Total)

- **Chart types:** `CHART_LINE`, `CHART_COLUMN`, `CHART_BAR`, `CHART_PIE`, `CHART_SCATTER`, `CHART_BUBBLE`, `CHART_RADAR`, `CHART_COMBO`, `CHART_CANDLE`, `CHART_POLAR_AREA`, `CHART_RADIAL`.
- **Series draw types:** `SERIES_DEFAULT`, `SERIES_LINE`, `SERIES_BAR`, `SERIES_SCATTER`, `SERIES_BUBBLE`, `SERIES_CANDLE`.
- **Themes:** `THEME_DEFAULT`, `THEME_NIGHTFALL`, `THEME_NIGHTFALL_DARK`, `THEME_MATERIAL`, `THEME_PASTEL`, `THEME_CYBERPUNK`, `THEME_LIBERTY`.
- **Nightfall palette:** `NIGHTFALL_ACCENT`, `NIGHTFALL_CORAL`, `NIGHTFALL_AMBER`, `NIGHTFALL_VIOLET`, `NIGHTFALL_GREEN`, `NIGHTFALL_CARD`, `NIGHTFALL_TEXT`, `NIGHTFALL_MUTED`, `NIGHTFALL_GRID`, `NIGHTFALL_TRACK`.
- **Line modes:** `MODE_LINEAR`, `MODE_STEPPED`, `MODE_CUBIC_BEZIER`, `MODE_HORIZONTAL_BEZIER`.
- **Scatter shapes:** `SHAPE_SQUARE`, `SHAPE_CIRCLE`, `SHAPE_TRIANGLE`, `SHAPE_CROSS`, `SHAPE_X`, `SHAPE_CHEVRON_UP`, `SHAPE_CHEVRON_DOWN`.
- **Axes & titles:** `AXIS_LEFT`, `AXIS_RIGHT`, `YLABEL_OUTSIDE`, `YLABEL_INSIDE`, `YTITLE_TOP`, `YTITLE_LEFT`, `YTITLE_RIGHT`, `XAXIS_BOTTOM`, `XAXIS_TOP`, `XAXIS_BOTH_SIDED`, `XAXIS_TOP_INSIDE`, `XAXIS_BOTTOM_INSIDE`.
- **Legend:** `LEGEND_AUTO`, `LEGEND_SHOW`, `LEGEND_HIDE`, `LEGEND_RIGHT`, `LEGEND_LEFT`, `LEGEND_BOTTOM`, `LEGEND_TOP`, `LEGEND_FORM_DEFAULT`, `LEGEND_FORM_SQUARE`, `LEGEND_FORM_CIRCLE`, `LEGEND_FORM_LINE`, `LEGEND_ORIENT_AUTO`, `LEGEND_ORIENT_HORIZONTAL`, `LEGEND_ORIENT_VERTICAL`, `LEGEND_DIR_AUTO`, `LEGEND_DIR_LEFT_TO_RIGHT`, `LEGEND_DIR_RIGHT_TO_LEFT`.
- **Values, bars, caps, limit lines, highlights:** `TITLE_ALIGN_LEFT/CENTER/RIGHT`, `VALUE_POS_INSIDE/OUTSIDE`, `VALUE_ALIGN_LEFT/CENTER/RIGHT`, `BAR_CORNER_ALL/TIP/NONE`, `RING_CAP_BUTT/ROUND`, `LIMIT_LINE_POS_LEFT_TOP/LEFT_BOTTOM/RIGHT_TOP/RIGHT_BOTTOM`, `HIGHLIGHT_SPAN_FULL/TO_ENTRY/FROM_ENTRY`.
- **Animation easing (`0`–`27`):** `EASING_LINEAR` through `EASING_EASE_IN_OUT_BOUNCE`.
- **Gestures (`0`–`9`):** `GESTURE_NONE`, `GESTURE_DRAG`, `GESTURE_X_ZOOM`, `GESTURE_Y_ZOOM`, `GESTURE_PINCH_ZOOM`, `GESTURE_ROTATE`, `GESTURE_SINGLE_TAP`, `GESTURE_DOUBLE_TAP`, `GESTURE_LONG_PRESS`, `GESTURE_FLING`.

## 2. Events (11 Total)

`ValueSelected`, `ValueSelectedEx`, `NothingSelected`, `ChartClicked`, `ChartLongClicked`, `ChartDoubleTapped`, `ChartScaled`, `ChartTranslated`, `ChartFlung`, `GestureStart`, `GestureEnd`.

## 3. Web vs B4A Parity Differences

| Area | B4A (`SithasoMPACharts`) | B4J / BANano (`SDUI5WebChart`) |
|---|---|---|
| Asset loading | `#AdditionalJar: mpChartLib` + `kotlin-stdlib` | `BANano.Await(App.UsesWebCharts)` in `pgIndex.Initialize` |
| Mounting | `Activity.AddView(Chart, l, t, w, h)` | `chart.ParentID = ...`, `Width`/`Height` CSS, `BANano.Await(chart.AddComponent)` |
| Property syntax | `Chart.Prop = val` | `chart.Prop = val` (never `.setProp(val)` or `.SetProp(val)`) |
| Colors | `Colors.RGB(...)` / `0xAARRGGBB` `Int` | CSS hex (`"#FF2FB4B6"`), `rgba(...)`, `"0x..."`, ARGB `Int`, or `0` |
| `RingCenterImage` | B4A `Bitmap` via `LoadBitmap` | Asset URL string (for example `"./assets/clock.png"`) |
| `GetBitmap` / `ExportToPng` | Android `Bitmap` object | Base64 `data:image/png;base64,...` `String` |
| `SaveToDownloads` / `Gallery` | Android MediaStore / Downloads | Browser download trigger (`SaveToGallery`/`SaveToPath` alias to `SaveToDownloads`; `ViewImage` opens `_blank` tab) |
| Realtime loop | B4A `Timer` (`Sub Timer_Tick`) | `app.SetInterval(Me, "TickSub", ms, Null)` + `clearInterval` |
| Web-only helpers | — | `ApplyProps(PropsMap)`, `ApplyCardStyle(ElevationPx, RadiusPx, BgColor)`, `ResetToDefaults`, `GetNativeChart`, `AddLabelsMV`, `ToDataURL` |
| Designer props vs runtime | 250 Designer + 8 code-only | 140 Designer properties (includes `Width`, `Height`, `Rounded`, `RoundedBox`, `Shadow`, `Visible`, `Enabled`, `Position*`, `Margin*`, `Padding*`) + 214 code-only runtime setters |
