# Production Workflows (`SDUI5WebChart`)

Guidance for multi-chart dashboards, data transformation, reuse, timers, and PNG/JPEG export in B4J/BANano web apps.

## Dashboard Composition

- Arrange charts with `SDUI5Row` and `SDUI5Column` (`Classes = "min-w-0"`) wrapping `SDUI5Card` hosts.
- Keep data fetching and transformation separate from `SDUI5WebChart` rendering routines.
- Render explicit loading (`chart.Loading = True`, `chart.LoadingText = "..."`), empty (`chart.NoDataText = "..."`), and host error/retry UI states rather than faking zero-valued data.

## JSON Payload to DataSet Mapping

Normalize API payloads before calling `BeginUpdate`:
- Validate category/time ordering and equal array lengths between `Labels` and `Values`.
- Preserve numeric decimal precision (`Double`) and negative values; distinguish missing (`Null`) from `0`.
- Keep dataset creation and styling inside one `BeginUpdate` / `EndUpdate` batch.

## Reusing and Updating Charts

- **Type/theme/config change on an existing mounted chart:** call `chart.ResetProperties` (and `chart.ClearData`), then `chart.BeginUpdate`, configure properties, add datasets, and call `chart.EndUpdate`. Never re-run `Initialize` or `AddComponent` on the same host element.
- **Data-only refresh of the same chart type:** call `chart.ClearValues` and repopulate `AddValues(...)` (see `SliceLeaderTick` in `pgViewer.bas`).
- **Clear labels & series while keeping visual properties:** call `chart.ClearData`.

## Realtime Streaming Lifecycle

In `pgViewer.bas` (Example `054`):
1. Disable entrance animation (`Animate = False`) so tick updates remain smooth.
2. Start a browser interval with `ActiveTimerId = app.SetInterval(Me, "RealtimeTick", 500, Null)`.
3. Append bounded samples with `chart.AddRealtimeValue(sample, 0, 35)`.
4. Always implement `Public Sub Cleanup` calling `BANano.Window.RunMethod("clearInterval", Array(ActiveTimerId))` whenever navigating away or re-showing the page.

## Browser Image Export (`SithasoWebCharts.min.js`)

Unlike Android (`SaveToGallery` / `SaveToPath` storage permissions), all export helpers in `SDUI5WebChart` run directly in the browser:

- `chart.SaveToDownloads("report.png")` — renders a composite PNG (card background, title, subtitle, badge, canvas, legend) and downloads it.
- `chart.SaveToDownloadsEx("report.jpg", "jpeg", 90)` — downloads JPEG at quality `0`–`100`.
- `chart.ToDataURL("image/png", 1)` / `chart.GetBitmap` / `chart.ExportToPng` — returns a base64 `data:` URL `String`.
- `chart.GetBitmapWH(WidthPx, HeightPx)` — returns a scaled composite PNG data URL.
- `chart.ViewImage("")` — opens the data URL in a new browser tab.

Note: `SaveToGallery`, `SaveToGalleryEx`, and `SaveToPath` also alias to browser downloads in `SithasoWebCharts.min.js`; prefer `SaveToDownloads` / `SaveToDownloadsEx` in B4J web code for clarity.

## Pre-Release Verification

1. Run `sd5-web-verify` static checks (`pre-scan.ps1`, `verify-conformance.ps1`).
2. Compile with B4JBuilder (`BANano.Build(Publish)` -> `conversion finished!`).
3. Verify in headless/live browser: 0 console errors, 0 failed assets, desktop + mobile layout clean.
