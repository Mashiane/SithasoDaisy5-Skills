# B4J / BANano Module Structure for `SDUI5WebChart`

Scope: SithasoDaisy5 web applications built in B4J and transpiled by BANano.
Read this before generating any page or static code module that hosts `SDUI5WebChart`.

## Module Kinds and Globals Blocks

| Module kind | Globals block | Purpose |
|---|---|---|
| Embedded entry (`.b4j` Main) | `Sub Process_Globals` | `BANano`, `AppName`, `Publish` path, `AppStart` calling `BANano.Build(Publish)` |
| App shell (`pgIndex.bas`, StaticCode) | `Sub Process_Globals` | Initializes `SDUI5App`, calls `BANano.Await(App.UsesWebCharts)`, mounts navbar/pageView, routes pages |
| Page modules (`pgHome.bas`, `pgViewer.bas`, StaticCode) | `Sub Process_Globals` | Page UI component refs (`'ignore`), `Sub Show`, event subs, timer `Cleanup` |
| Chart builder modules (`modExamples1.bas`..`4.bas`) | `Sub Process_Globals` | Reusable `Public Sub BuildX(Chart As SDUI5WebChart)` helpers |
| Custom views / classes | `Sub Class_Globals` | Component class instances (like `SDUI5WebChart` itself) |

B4J BANano apps **do not use** Android `Activity`, `Sub Globals`, `#AdditionalJar: mpChartLib`, `dip`, or `ScrollView.Initialize(height)`.

## Mandatory App & Page Wiring

1. **Load WebCharts once in `pgIndex.Initialize`:**
   ```b4x
   BANano.Await(App.Initialize(Me))
   BANano.GetElement("body").RemoveClass("h-screen").RemoveClass("w-screen").AddClass("w-full")
   BANano.Await(App.UsesWebCharts)
   ```
   `SDUI5WebChart.Initialize` checks `BANano.AssetsIsDefined("WebCharts")` and throws if `App.UsesWebCharts` has not run. Replacing `w-screen` with `w-full` on `body` (from `B4XChartKick` `pgIndex.bas`) prevents 15px horizontal scrollbar overflow on desktop pages taller than `100vh`.
2. **Declare component fields with `'ignore`:**
   ```b4x
   Sub Process_Globals
       Private BANano As BANano 'ignore
       Private app As SDUI5App 'ignore
       Private chartMain As SDUI5WebChart 'ignore
   End Sub
   ```
3. **Clear page view and mount parent containers before the chart:**
   ```b4x
   Sub Show
       app = pgIndex.App
       BANano.Await(app.ClearPageView)
       ' Await parent container / card AddComponent before mounting chartMain
       chartMain.Initialize(Me, "chartMain", "chartMain")
       chartMain.ParentID = cardChart.ContentAt
       chartMain.Width = "100%"
       chartMain.Height = "420px"
       BANano.Await(chartMain.AddComponent)
   End Sub
   ```
4. **Never call `DesignerCreateView` from app code:** `AddComponent` resolves `#ParentID` and calls `DesignerCreateView` internally.

## Responsive Container & Grid Rules

- Wrap charts inside `SDUI5Card` (`card.ContentAt`) or `SDUI5Container`.
- Inside `SDUI5Row` / `SDUI5Column` splits, set `colChart.Classes = "min-w-0"` so the Chart.js `<canvas>` can shrink cleanly on narrow viewports without forcing horizontal overflow.
- Specify chart dimensions in CSS units (`Width = "100%"`, `Height = "400px"` or `"420px"`), not Android `dip` or `%x`/`%y`.

## Collections, Arrays, and BANano Idioms

- `Array("Jan", "Feb", "Mar")` and `Array(12, 19, 15)` work directly with `Chart.AddLabels(...)` and `Chart.AddValues(...)`.
- Scatter and bubble entries (`AddDataSetEntry`, `AddDataSetBubble`) should still be added in ascending X order.
- Save all `.bas` files as UTF-8 without BOM and keep string literals ASCII (`" & Chr(8594) & "` for arrow, `" & Chr(176) & "` for degree).
- Never concatenate `.SubString2(...) & "."` inline inside another method call (`labels.Add(...)`): assign `SubString2` to an intermediate `Dim` variable first so BANano generates valid JS parentheses.
- Use `e.PreventDefault` inside `SDUI5Button` click handlers (`Private Sub btnX_Click (e As BANanoEvent) 'ignore`).

## Realtime Timers & Page Cleanup

- Use `ActiveTimerId = app.SetInterval(Me, "OnTick", 1000, Null)` (never Android `Timer`).
- Always stop the interval when leaving or re-showing a page:
  ```b4x
  Public Sub Cleanup
      If ActiveTimerId <> 0 Then
          BANano.Window.RunMethod("clearInterval", Array(ActiveTimerId))
          ActiveTimerId = 0
      End If
  End Sub
  ```

## Pre-Build Checklist

- [ ] `BANano.Await(App.UsesWebCharts)` called before any `SDUI5WebChart.Initialize`.
- [ ] All component fields in `Sub Process_Globals` end with `'ignore`.
- [ ] `BANano.Await(parent.AddComponent)` runs before `chart.ParentID = ...` and `BANano.Await(chart.AddComponent)`.
- [ ] Single-argument properties use `=` assignment (`chart.Title = "..."`), never `.setTitle(...)`.
- [ ] `min-w-0` applied to `SDUI5Column` hosts in multi-column layouts.
- [ ] Timers cleaned up via `clearInterval` on page transition.
- [ ] ASCII string literals, UTF-8 without BOM.
