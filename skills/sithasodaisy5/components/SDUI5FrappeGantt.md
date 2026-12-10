# SDUI5FrappeGantt

## Framework Source

`C:\b4j\workspace\0SithasoDaisy5\SDUI5FrappeGantt.bas`

## Core Idea

Frappe Gantt timeline wrapper for tasks, dependencies, progress, view modes, holidays, ignored dates, and editable or readonly project schedules.

## Lifecycle

Load `BANano.Await(app.UsesFrappeGantt)` before `Initialize`, set the host and dimensions, then call `AddComponent`.

```b4x
BANano.Await(app.UsesFrappeGantt)
Dim gantt As SDUI5FrappeGantt 'ignore
gantt.Initialize(Me, "gantt", "gantt")
gantt.ParentID = hostId
gantt.Width = "100%"
gantt.Height = "500px"
BANano.Await(gantt.AddComponent)
gantt.AddTask("T1", "Discovery", "2026-12-10", "2026-12-12", 100)
gantt.Refresh
```

## Key Designer Properties

`ViewMode`, `ViewModes`, `DateFormat`, `Language`, `BarHeight`, `BarCornerRadius`, `ArrowCurve`, `Padding`, `UpperHeaderHeight`, `LowerHeaderHeight`, `ColumnWidth`, `Lines`, `Popup`, `PopupOn`, `ScrollTo`, `TodayButton`, `Readonly`, `ReadonlyDates`, `ReadonlyProgress`, `FixedDuration`, `HoverOnDate`, `SnapAt`, `InfinitePadding`, `ContainerHeight`, `Height`, and `Width`.

## Key Task Methods

- `AddTask`, `AddTask1`, `AddTask2`, `AddTask3`, `AddTask4`
- `AddTaskObject`, `SetTasks`
- `SetTaskDates`, `SetTaskProgress`, `SetTaskDependencies`, `SetTaskColor`
- `AddHoliday`, `AddHolidays`, `ClearHolidays`
- `AddIgnoredDate`, `SetIgnoredDates`, `ClearIgnoredDates`
- `Refresh`, `ClearTasks`, `Clear`

## Events

Click, DoubleClick, DateChange, ProgressChange, ViewChange, Hover, and DateClick.
