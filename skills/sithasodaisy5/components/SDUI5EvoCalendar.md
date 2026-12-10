# SDUI5EvoCalendar

## Framework Source

`C:\b4j\workspace\0SithasoDaisy5\SDUI5EvoCalendar.bas`

## Core Idea

Interactive EvoCalendar wrapper for month/day calendars and event lists.

## Lifecycle

Load `BANano.Await(app.UsesEvoCalendar)` before `Initialize`, then set properties and call `AddComponent`.

```b4x
BANano.Await(app.UsesEvoCalendar)
Dim calendar As SDUI5EvoCalendar 'ignore
calendar.Initialize(Me, "calendar", "calendar")
calendar.ParentID = hostId
calendar.Theme = "default"
calendar.Language = "en"
BANano.Await(calendar.AddComponent)
```

## Designer Properties

Key properties include `ParentID`, `Theme`, `Language`, `Format`, `TitleFormat`, `EventHeaderFormat`, `CanAddEvent`, `FirstDayOfWeek`, `EventDisplayDefault`, `EventListToggler`, `SidebarDisplayDefault`, `SidebarToggler`, `TodayHighlight`, `Height`, `Width`, `Visible`, `Enabled`, `PositionStyle`, `Position`, margins, padding, and styling attributes.

## Events

- `_selectDate`
- `_selectEvent`
- `_selectMonth`
- `_selectYear`
- `_destroy`
- `_toggleSidebar`
- `_toggleEventList`

Wire events using `${mEventName}_<event>` signature conventions.
