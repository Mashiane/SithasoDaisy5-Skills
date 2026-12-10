# Interactions, Events, Animation, and Realtime (`SDUI5WebChart`)

Covers pointer/touch events, highlighting, zoom/pan, animation easing, and browser realtime streaming.

## Event Signatures (`#Event:` in `SDUI5WebChart.bas`)

Declare handlers as `Private Sub <EventName>_<Event> (...) 'ignore`:

| Event | Exact B4J Signature |
|---|---|
| `ValueSelected` | `(SeriesIndex As Int, EntryIndex As Int, Value As Float)` |
| `ValueSelectedEx` | `(SeriesIndex As Int, EntryIndex As Int, Value As Float, StackIndex As Int, Axis As Int)` |
| `NothingSelected` | `()` |
| `ChartClicked` | `(X As Float, Y As Float)` |
| `ChartLongClicked` | `(X As Float, Y As Float)` |
| `ChartDoubleTapped` | `(X As Float, Y As Float)` |
| `ChartScaled` | `(ScaleX As Float, ScaleY As Float)` |
| `ChartTranslated` | `(Dx As Float, Dy As Float)` |
| `ChartFlung` | `(VelocityX As Float, VelocityY As Float)` |
| `GestureStart` | `(Gesture As Int)` |
| `GestureEnd` | `(Gesture As Int)` |

## Selection & Highlighting

```b4x
Private Sub chartViewer_ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float) 'ignore
    Dim name As String = chartViewer.GetSeriesName(SeriesIndex)
    Dim labels As List = chartViewer.GetLabels
    Dim lbl As String = ""
    If EntryIndex >= 0 And EntryIndex < labels.Size Then lbl = labels.Get(EntryIndex)
    app.ShowToastInfo(name & ": " & lbl & " = " & Value)
End Sub
```

Programmatic highlight (`PillMarkerEnabled = True`, `HighlightIndex`, `HighlightDataSetIndex`, `DashedHighlightLine = True`, `SelectEntry`, `ClearHighlight`, `ClearSelection`, `GetSelectedEntry`, `IsHighlightActive`). Note: programmatic highlighting draws the marker without raising `ValueSelected`.

Built-in hover tooltips use Chart.js `plugins.tooltip` (`boxPadding = 8`, rounded swatches, and spacing when `TouchEnabled` and `DrawMarkers` are `True`). Override globally via `Chart.defaults.plugins.tooltip`, or per chart after `EndUpdate` via `chart.GetNativeChart` (`options.plugins.tooltip`, then `update("none")`).

## Zoom, Pan, and Viewport

| Property / Method | Effect |
|---|---|
| `AllowZoom`, `PinchZoom`, `DoubleTapZoom` | Wheel, pinch, and double-tap zoom |
| `DragEnabled`, `DragXEnabled`, `DragYEnabled` | Panning controls |
| `ScaleXEnabled`, `ScaleYEnabled`, `TouchEnabled` | Axis zoom toggles and master touch switch |
| `DecimationEnabled` | Decimate dense datasets sharing a pixel column |
| `DisableScroll` / `EnableScroll` | Parameterless methods; call without `=` |
| `ZoomIn`, `ZoomOut`, `ResetZoom`, `FitScreen` | Viewport zoom actions |
| `Zoom(ScaleX, ScaleY, XValue, YValue)`, `ZoomToCenter(ScaleX, ScaleY)` | Targeted zoom |
| `MoveViewToX(XValue)`, `MoveViewTo(XValue, YValue)`, `CenterViewTo(...)` | Pan viewport |
| `SetVisibleXRange(MinVal, MaxVal)`, `SetVisibleXRangeMaximum(MaxVal)` | Clamp visible window |

For static dashboard cards where page scroll matters more than chart pan/zoom, set `AllowZoom = False`, `DragEnabled = False`, or call `chart.DisableScroll`.

## Animation and Easing

- Property-driven animation: `Animate = True`, `AnimateXYEnabled = True`, `AnimationDuration = 650`, `AnimationEasing = chart.EASING_EASE_OUT_BOUNCE` (`EASING_*` constants `0`–`27`).
- Method-driven animation: `AnimateX(DurationMs)`, `AnimateY(DurationMs)`, `AnimateXY(DurationXMs, DurationYMs)`, `AnimateXWithEasing`, `AnimateYWithEasing`, `AnimateXYWithEasing`, `AnimateXYWithEasings`, `AnimateDataChange(DurationMs)`, `AnimateValue(DataSetIndex, EntryIndex, ToY, DurationMs)`, `StopAnimations`.

## Realtime Streaming (`pgViewer.bas` + `Build054`)

Disable entrance animation (`Animate = False`), bound retained points with `MaxVisiblePoints`, use `app.SetInterval` + `clearInterval` cleanup, and toggle pause/clear via `ChartClicked` / `ChartLongClicked`:

```b4x
' Start interval in Show:
ActiveTimerId = app.SetInterval(Me, "RealtimeTick", 500, Null)

Private Sub RealtimeTick(e As BANanoEvent) 'ignore
    If RealtimeRunning = False Then Return
    chartViewer.AddRealtimeValue(NextSampleValue, 0, 35)
End Sub

Public Sub Cleanup
    If ActiveTimerId <> 0 Then
        BANano.Window.RunMethod("clearInterval", Array(ActiveTimerId))
        ActiveTimerId = 0
    End If
End Sub
```

Adjust interval cadence (for example `500`–`1000` ms) to match real telemetry; avoid copying the demo's `60` ms showcase loop into production dashboards.
