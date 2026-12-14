---
name: SDUI5FrappeGantt
description: Source-verified SithasoDaisy5 SDUI5FrappeGantt API, properties, events, defaults, methods, dependencies, and usage evidence.
---

# SDUI5FrappeGantt

## Source References

- Framework source: `C:\b4j\workspace\0SithasoDaisy5\SDUI5FrappeGantt.bas` (designer properties lines 17-66; Initialize line 142; events lines 9-15; SHA-256 `dce3ed2b5ef4d4a4d9c8317cc1ff0aa578107a22a3b39053b4c319d4061ca83a`; configured local snapshot, no Git metadata in that checkout).
- Framework registration: `SithasoDaisy5.b4j` `Module62=SDUI5FrappeGantt`; project SHA-256 `9dc6168e02bc7e66fd671ee0b273648451b6a096a2b14144b5cb66aa3e66a2b3`.
- Demo source: `C:\b4j\workspace\0SithasoDaisy5DemoCode\B4J\pgFrappeGantt.bas` (initialization at line 237; SHA-256 `d79c19ca27a3df50bcbcb112d2a45efba35692ca08fc811a21b6bc2b9c42527e`).

## Core Idea

B4J wrapper for Frappe Gantt task timelines. The API covers view modes, timeline styling, task editing, dependencies, and task/date interaction. Task method signatures are listed from source.

## Lifecycle and Dependencies

- Call `BANano.Await(app.UsesFrappeGantt)` before `Initialize`; source checks that the lazy-loaded asset bundle is available during initialization. The loader is provided by `SDUI5App`.
- The source API is `Initialize(Callback As Object, Name As String, EventName As String)`, property assignment, then `BANano.Await(component.AddComponent)`. Use an already-mounted `SDUI5Column` as the parent for visual components.
- `DesignerCreateView` is framework-internal; application code does not call it.

## Designer Properties

| Key | Type | Default | Allowed values | Setter | Getter |
|---|---|---|---|---|---|
| `ParentID` | String | `""` | Not enumerated | `setParentID` | `getParentID` |
| `ViewMode` | String | `Day` | Day, Half Day, Hour, Month, Quarter Day, Week, Year | `setViewMode` | `getViewMode` |
| `ViewModes` | String | `Quarter Day;Half Day;Day;Week;Month;Year` | Not enumerated | `setViewModes` | `getViewModes` |
| `DateFormat` | String | `YYYY-MM-DD` | Not enumerated | `setDateFormat` | `getDateFormat` |
| `Language` | String | `en` | de, en, es, fr, hu, it, ptBr, ru, tr, zh | `setLanguage` | `getLanguage` |
| `BarHeight` | Int | `30` | Not enumerated | `setBarHeight` | `getBarHeight` |
| `BarCornerRadius` | Int | `3` | Not enumerated | `setBarCornerRadius` | `getBarCornerRadius` |
| `ArrowCurve` | Int | `5` | Not enumerated | `setArrowCurve` | `getArrowCurve` |
| `Padding` | Int | `18` | Not enumerated | `setPadding` | `getPadding` |
| `UpperHeaderHeight` | Int | `45` | Not enumerated | `setUpperHeaderHeight` | `getUpperHeaderHeight` |
| `LowerHeaderHeight` | Int | `30` | Not enumerated | `setLowerHeaderHeight` | `getLowerHeaderHeight` |
| `ColumnWidth` | Int | `45` | Not enumerated | `setColumnWidth` | `getColumnWidth` |
| `Lines` | String | `both` | both, horizontal, none, vertical | `setLines` | `getLines` |
| `Popup` | Boolean | `True` | Not enumerated | `setPopup` | `getPopup` |
| `PopupOn` | String | `click` | click, hover | `setPopupOn` | `getPopupOn` |
| `ScrollTo` | String | `today` | end, start, today | `setScrollTo` | `getScrollTo` |
| `TodayButton` | Boolean | `True` | Not enumerated | `setTodayButton` | `getTodayButton` |
| `ViewModeSelect` | Boolean | `False` | Not enumerated | `setViewModeSelect` | `getViewModeSelect` |
| `AutoMoveLabel` | Boolean | `False` | Not enumerated | `setAutoMoveLabel` | `getAutoMoveLabel` |
| `MoveDependencies` | Boolean | `True` | Not enumerated | `setMoveDependencies` | `getMoveDependencies` |
| `ShowExpectedProgress` | Boolean | `False` | Not enumerated | `setShowExpectedProgress` | `getShowExpectedProgress` |
| `IgnoreWeekends` | Boolean | `False` | Not enumerated | `setIgnoreWeekends` | `getIgnoreWeekends` |
| `Readonly` | Boolean | `False` | Not enumerated | `setReadonly` | `getReadonly` |
| `ReadonlyDates` | Boolean | `False` | Not enumerated | `setReadonlyDates` | `getReadonlyDates` |
| `ReadonlyProgress` | Boolean | `False` | Not enumerated | `setReadonlyProgress` | `getReadonlyProgress` |
| `FixedDuration` | Boolean | `False` | Not enumerated | `setFixedDuration` | `getFixedDuration` |
| `HoverOnDate` | Boolean | `False` | Not enumerated | `setHoverOnDate` | `getHoverOnDate` |
| `SnapAt` | String | `1d` | Not enumerated | `setSnapAt` | `getSnapAt` |
| `InfinitePadding` | Boolean | `True` | Not enumerated | `setInfinitePadding` | `getInfinitePadding` |
| `ContainerHeight` | String | `auto` | Not enumerated | `setContainerHeight` | `getContainerHeight` |
| `BarColor` | String | `""` | Not enumerated | `setBarColor` | `getBarColor` |
| `BarLabelColor` | String | `""` | Not enumerated | `setBarLabelColor` | `getBarLabelColor` |
| `BarProgressColor` | String | `""` | Not enumerated | `setBarProgressColor` | `getBarProgressColor` |
| `ArrowColor` | String | `""` | Not enumerated | `SetArrowColorWidth` | Not declared |
| `ArrowWidth` | String | `""` | Not enumerated | `SetArrowColorWidth` | Not declared |
| `TickColor` | String | `""` | Not enumerated | `setTickColor` | `getTickColor` |
| `ExpectedProgressColor` | String | `""` | Not enumerated | `setExpectedProgressColor` | `getExpectedProgressColor` |
| `TodayHighlightColor` | String | `""` | Not enumerated | `setTodayHighlightColor` | `getTodayHighlightColor` |
| `WeekendHighlightColor` | String | `""` | Not enumerated | `setWeekendHighlightColor` | `getWeekendHighlightColor` |
| `Height` | String | `500px` | Not enumerated | `setHeight` | `getHeight` |
| `Width` | String | `100%` | Not enumerated | `setWidth` | `getWidth` |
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

- `Click (task As Map)`
- `DoubleClick (task As Map)`
- `DateChange (task As Map, startDate As Object, endDate As Object)`
- `ProgressChange (task As Map, progress As Object)`
- `ViewChange (mode As Object)`
- `Hover (task As Map, screenX As Int, screenY As Int, event As Object)`
- `DateClick (dateString As String)`

Event names and argument signatures above are the source `#Event` declarations.

## Public Methods (188)

- `Initialize (Callback As Object, Name As String, EventName As String)`
- `DesignerCreateView (Target As BANanoElement, Props As Map)`
- `Refresh`
- `RefreshTasks(tasksList As List)`
- `UpdateTask(taskID As String, newDetails As Map)`
- `AddComponent`
- `AddToParent(targetID As String, props As Map)`
- `AddFrappeGantt(Callback As Object, ParentID As String, ID As String)`
- `Remove()`
- `getID() As String`
- `getHere() As String`
- `getName As String`
- `setParentID(s As String)`
- `getParentID() As String`
- `setVisible(b As Boolean)`
- `getVisible() As Boolean`
- `Show`
- `Hide`
- `setEnabled(b As Boolean)`
- `getEnabled() As Boolean`
- `Enable`
- `Disable`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `OnEvent(event As String, methodName As String)`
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
- `setWidth(s As String)`
- `getWidth As String`
- `setHeight(s As String)`
- `getHeight As String`
- `shadow(s As String)`
- `RoundedBox`
- `ApplyStyles`
- `setBarColor(s As String)`
- `getBarColor As String`
- `setBarLabelColor(s As String)`
- `getBarLabelColor As String`
- `setBarProgressColor(s As String)`
- `getBarProgressColor As String`
- `SetArrowColorWidth(c As String, w As String)`
- `setTickColor(s As String)`
- `getTickColor As String`
- `AddCustomClass(className As String, barColor As String, barProgressColor As String, barLabelColor As String)`
- `ClearTasks As SDUI5FrappeGantt`
- `Clear As SDUI5FrappeGantt`
- `AddTaskObject(obj As Map) As SDUI5FrappeGantt`
- `AddTask(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int) As SDUI5FrappeGantt`
- `AddTask1(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tClass As String) As SDUI5FrappeGantt`
- `AddTask2(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tClass As String, tDependencies As List) As SDUI5FrappeGantt`
- `AddTask3(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tClass As String, tDependencies As List, tDescription As String, tColor As String, tColorProgress As String, tThumbnail As String) As SDUI5FrappeGantt`
- `AddTask4(tID As String, tName As String, tStart As String, tEnd As String, tProgress As Int, tExpectedProgress As Double, tClass As String, tDependencies As List, tDescription As String, tColor As String, tColorProgress As String, tThumbnail As String) As SDUI5FrappeGantt`
- `AddTaskDuration(tID As String, tName As String, tStart As String, tDuration As String, tProgress As Int) As SDUI5FrappeGantt`
- `AddTaskWithDuration(tID As String, tName As String, tStart As String, tDuration As String, tProgress As Int, tClass As String, tDependencies As List, tDescription As String, tColor As String, tColorProgress As String, tThumbnail As String) As SDUI5FrappeGantt`
- `SetTasks(taskList As List) As SDUI5FrappeGantt`
- `GetTasks As List`
- `GetTask(tID As String) As Map`
- `HasTask(tID As String) As Boolean`
- `DeleteTask(tID As String) As SDUI5FrappeGantt`
- `GetTaskCount As Int`
- `GetTaskIds As List`
- `SetTaskClass(tID As String, tCustomClass As String) As SDUI5FrappeGantt`
- `SetTaskDependencies(tID As String, tDependencies As List) As SDUI5FrappeGantt`
- `SetTaskExpectedProgress(tID As String, ExpectedProgress As Double) As SDUI5FrappeGantt`
- `SetTaskColor(tID As String, color As String, progressColor As String) As SDUI5FrappeGantt`
- `SetTaskColor1(tID As String, color As String) As SDUI5FrappeGantt`
- `SetTaskColorByID(tID As String, barColor As String, progressColor As String, labelColor As String) As SDUI5FrappeGantt`
- `SetTaskColors(colorsMap As Map) As SDUI5FrappeGantt`
- `SetTaskElementColor(tID As String, barColor As String) As SDUI5FrappeGantt`
- `SetTaskElementProgressColor(tID As String, progressColor As String) As SDUI5FrappeGantt`
- `SetTaskElementLabelColor(tID As String, labelColor As String) As SDUI5FrappeGantt`
- `SetTaskDescription(tID As String, description As String) As SDUI5FrappeGantt`
- `SetTaskThumbnail(tID As String, thumbnailURL As String) As SDUI5FrappeGantt`
- `SetTaskDates(tID As String, startDate As String, endDate As String) As SDUI5FrappeGantt`
- `SetTaskProgress(tID As String, progress As Int) As SDUI5FrappeGantt`
- `ChangeViewMode(mode As String)`
- `ChangeViewMode1(mode As String, maintainPos As Boolean)`
- `DayMode`
- `HalfDayMode`
- `QuarterDayMode`
- `HourMode`
- `WeekMode`
- `MonthMode`
- `YearMode`
- `ScrollCurrent`
- `ScrollToToday`
- `ScrollTo(pos As String)`
- `UnselectAll`
- `HidePopup`
- `UpdateOptions(newOptions As Map)`
- `GetGantt As BANanoObject`
- `GetTaskBar(tID As String) As BANanoObject`
- `GetTaskFromGantt(tID As String) As BANanoObject`
- `SetThemeVariable(varName As String, varValue As String) As SDUI5FrappeGantt`
- `SetHeaderBackground(color As String) As SDUI5FrappeGantt`
- `SetRowColor(color As String) As SDUI5FrappeGantt`
- `SetRowBorderColor(color As String) As SDUI5FrappeGantt`
- `setTodayHighlightColor(color As String)`
- `getTodayHighlightColor As String`
- `setWeekendHighlightColor(color As String)`
- `getWeekendHighlightColor As String`
- `setExpectedProgressColor(color As String)`
- `getExpectedProgressColor As String`
- `AddDaisyUIThemeClasses As SDUI5FrappeGantt`
- `AddHoliday(dateStr As String, holidayName As String, highlightColor As String) As SDUI5FrappeGantt`
- `AddHolidays(highlightColor As String, dateList As List) As SDUI5FrappeGantt`
- `ClearHolidays As SDUI5FrappeGantt`
- `AddIgnoredDate(dateStr As String) As SDUI5FrappeGantt`
- `SetIgnoredDates(dateList As List) As SDUI5FrappeGantt`
- `setIgnoreWeekends(b As Boolean)`
- `getIgnoreWeekends As Boolean`
- `ClearIgnoredDates As SDUI5FrappeGantt`
- `setViewMode(s As String)`
- `getViewMode As String`
- `setViewModes(s As String)`
- `getViewModes As String`
- `setDateFormat(s As String)`
- `getDateFormat As String`
- `setLanguage(s As String)`
- `getLanguage As String`
- `setBarHeight(i As Int)`
- `getBarHeight As Int`
- `setBarCornerRadius(i As Int)`
- `getBarCornerRadius As Int`
- `setArrowCurve(i As Int)`
- `getArrowCurve As Int`
- `setPadding(i As Int)`
- `getPadding As Int`
- `setUpperHeaderHeight(i As Int)`
- `getUpperHeaderHeight As Int`
- `setLowerHeaderHeight(i As Int)`
- `getLowerHeaderHeight As Int`
- `setHeaderHeight(i As Int)`
- `setColumnWidth(i As Int)`
- `getColumnWidth As Int`
- `setStepValue(i As Int)`
- `setLines(s As String)`
- `getLines As String`
- `setPopup(b As Boolean)`
- `getPopup As Boolean`
- `setPopupOn(s As String)`
- `getPopupOn As String`
- `setScrollTo(s As String)`
- `getScrollTo As String`
- `setTodayButton(b As Boolean)`
- `getTodayButton As Boolean`
- `setViewModeSelect(b As Boolean)`
- `getViewModeSelect As Boolean`
- `setAutoMoveLabel(b As Boolean)`
- `getAutoMoveLabel As Boolean`
- `setMoveDependencies(b As Boolean)`
- `getMoveDependencies As Boolean`
- `setShowExpectedProgress(b As Boolean)`
- `getShowExpectedProgress As Boolean`
- `setReadonly(b As Boolean)`
- `getReadonly As Boolean`
- `setReadonlyDates(b As Boolean)`
- `getReadonlyDates As Boolean`
- `setReadonlyProgress(b As Boolean)`
- `getReadonlyProgress As Boolean`
- `setFixedDuration(b As Boolean)`
- `getFixedDuration As Boolean`
- `setHoverOnDate(b As Boolean)`
- `getHoverOnDate As Boolean`
- `setSnapAt(s As String)`
- `getSnapAt As String`
- `setContainerHeight(s As String)`
- `getContainerHeight As String`
- `setInfinitePadding(b As Boolean)`
- `getInfinitePadding As Boolean`
- `setCustomPopupHtml(s As Object)`
- `getCustomPopupHtml As Object`
- `setHolidays(h As Object)`
- `getHolidays As Object`
- `setIgnore(ig As Object)`
- `getIgnore As Object`

## Public Constants (0)

_(none declared)_

## Private Methods (2)

- `SetDefaults`
- `BuildOptions`

## Key Setters (75)

- `setParentID(s As String)`
- `setVisible(b As Boolean)`
- `setEnabled(b As Boolean)`
- `SetProperties(props As Map)`
- `setPositionStyle(s As String)`
- `setPosition(s As String)`
- `setAttributes(s As String)`
- `setStyles(s As String)`
- `setClasses(s As String)`
- `setPaddingAXYTBLR(s As String)`
- `setMarginAXYTBLR(s As String)`
- `setWidth(s As String)`
- `setHeight(s As String)`
- `setBarColor(s As String)`
- `setBarLabelColor(s As String)`
- `setBarProgressColor(s As String)`
- `SetArrowColorWidth(c As String, w As String)`
- `setTickColor(s As String)`
- `SetTasks(taskList As List) As SDUI5FrappeGantt`
- `SetTaskClass(tID As String, tCustomClass As String) As SDUI5FrappeGantt`
- `SetTaskDependencies(tID As String, tDependencies As List) As SDUI5FrappeGantt`
- `SetTaskExpectedProgress(tID As String, ExpectedProgress As Double) As SDUI5FrappeGantt`
- `SetTaskColor(tID As String, color As String, progressColor As String) As SDUI5FrappeGantt`
- `SetTaskColor1(tID As String, color As String) As SDUI5FrappeGantt`
- `SetTaskColorByID(tID As String, barColor As String, progressColor As String, labelColor As String) As SDUI5FrappeGantt`
- `SetTaskColors(colorsMap As Map) As SDUI5FrappeGantt`
- `SetTaskElementColor(tID As String, barColor As String) As SDUI5FrappeGantt`
- `SetTaskElementProgressColor(tID As String, progressColor As String) As SDUI5FrappeGantt`
- `SetTaskElementLabelColor(tID As String, labelColor As String) As SDUI5FrappeGantt`
- `SetTaskDescription(tID As String, description As String) As SDUI5FrappeGantt`
- `SetTaskThumbnail(tID As String, thumbnailURL As String) As SDUI5FrappeGantt`
- `SetTaskDates(tID As String, startDate As String, endDate As String) As SDUI5FrappeGantt`
- `SetTaskProgress(tID As String, progress As Int) As SDUI5FrappeGantt`
- `SetThemeVariable(varName As String, varValue As String) As SDUI5FrappeGantt`
- `SetHeaderBackground(color As String) As SDUI5FrappeGantt`
- `SetRowColor(color As String) As SDUI5FrappeGantt`
- `SetRowBorderColor(color As String) As SDUI5FrappeGantt`
- `setTodayHighlightColor(color As String)`
- `setWeekendHighlightColor(color As String)`
- `setExpectedProgressColor(color As String)`
- `SetIgnoredDates(dateList As List) As SDUI5FrappeGantt`
- `setIgnoreWeekends(b As Boolean)`
- `setViewMode(s As String)`
- `setViewModes(s As String)`
- `setDateFormat(s As String)`
- `setLanguage(s As String)`
- `setBarHeight(i As Int)`
- `setBarCornerRadius(i As Int)`
- `setArrowCurve(i As Int)`
- `setPadding(i As Int)`
- `setUpperHeaderHeight(i As Int)`
- `setLowerHeaderHeight(i As Int)`
- `setHeaderHeight(i As Int)`
- `setColumnWidth(i As Int)`
- `setStepValue(i As Int)`
- `setLines(s As String)`
- `setPopup(b As Boolean)`
- `setPopupOn(s As String)`
- `setScrollTo(s As String)`
- `setTodayButton(b As Boolean)`
- `setViewModeSelect(b As Boolean)`
- `setAutoMoveLabel(b As Boolean)`
- `setMoveDependencies(b As Boolean)`
- `setShowExpectedProgress(b As Boolean)`
- `setReadonly(b As Boolean)`
- `setReadonlyDates(b As Boolean)`
- `setReadonlyProgress(b As Boolean)`
- `setFixedDuration(b As Boolean)`
- `setHoverOnDate(b As Boolean)`
- `setSnapAt(s As String)`
- `setContainerHeight(s As String)`
- `setInfinitePadding(b As Boolean)`
- `setCustomPopupHtml(s As Object)`
- `setHolidays(h As Object)`
- `setIgnore(ig As Object)`

## Getters (8)

- `getID() As String`
- `getHere() As String`
- `getParentID() As String`
- `getVisible() As Boolean`
- `getEnabled() As Boolean`
- `GetTask(tID As String) As Map`
- `GetTaskBar(tID As String) As BANanoObject`
- `GetTaskFromGantt(tID As String) As BANanoObject`

## Verified Demo Usage

The demo mounts configured instances, sets view modes, adds tasks through AddTask3 with dates/progress/dependencies/descriptions, and calls Refresh.
The snippet follows the demonstrated call order from `pgFrappeGantt.bas`; the parent ID refers to a pre-existing mounted column/container in that page.

## Code Example

```vb
BANano.Await(app.UsesFrappeGantt)

Dim gantt As SDUI5FrappeGantt 'ignore
gantt.Initialize(Me, "gantt", "gantt")
gantt.ParentID = "SDUI5ColGantt1"
gantt.ViewMode = "Day"
BANano.Await(gantt.AddComponent)
gantt.AddTask3("task-req", "Requirements & Scoping", "2026-11-01", "2026-11-05", 100, "", Null, "Initial discovery & wireframing", "", "", "")
gantt.Refresh
```
