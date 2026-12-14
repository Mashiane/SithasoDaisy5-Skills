---
name: SDUI5EvoCalendar
description: Source-verified SithasoDaisy5 SDUI5EvoCalendar API, properties, events, defaults, methods, dependencies, and usage evidence.
---

# SDUI5EvoCalendar

## Source References

- Framework source: `C:\b4j\workspace\0SithasoDaisy5\SDUI5EvoCalendar.bas` (designer properties lines 16-39; Initialize line 75; events lines 8-14; SHA-256 `6e9ed80bfe24226bc8f6b0d908f22033767d5f429928b4078223e993e758d5c4`; configured local snapshot, no Git metadata in that checkout).
- Framework registration: `SithasoDaisy5.b4j` `Module52=SDUI5EvoCalendar`; project SHA-256 `9dc6168e02bc7e66fd671ee0b273648451b6a096a2b14144b5cb66aa3e66a2b3`.
- Demo source: `C:\b4j\workspace\0SithasoDaisy5DemoCode\B4J\pgEvoCalendar.bas` (initialization at line 330; SHA-256 `9e8f087f8f5478962d71017b03b327cd1f3840b56dbbaaa249d9c043123010a3`).

## Core Idea

B4J wrapper for EvoCalendar with designer controls for theme, language, date formats, event display, sidebar, and event-list behavior. Events can be added as standard records or with a custom Map payload.

## Lifecycle and Dependencies

- Call `BANano.Await(app.UsesEvoCalendar)` before `Initialize`; source checks that the lazy-loaded asset bundle is available during initialization. The loader is provided by `SDUI5App`.
- The source API is `Initialize(Callback As Object, Name As String, EventName As String)`, property assignment, then `BANano.Await(component.AddComponent)`. Use an already-mounted `SDUI5Column` as the parent for visual components.
- `DesignerCreateView` is framework-internal; application code does not call it.

## Designer Properties

| Key | Type | Default | Allowed values | Setter | Getter |
|---|---|---|---|---|---|
| `ParentID` | String | `""` | Not enumerated | `setParentID` | `getParentID` |
| `Theme` | String | `default` | blue, coral, default, navy | `setTheme` | `getTheme` |
| `Language` | String | `en` | de, en, es, pt | `setLanguage` | `getLanguage` |
| `Format` | String | `yyyy-mm-dd` | Not enumerated | `setFormat` | `getFormat` |
| `TitleFormat` | String | `MM yyyy` | Not enumerated | `setTitleFormat` | `getTitleFormat` |
| `EventHeaderFormat` | String | `MM d, yyyy` | Not enumerated | `setEventHeaderFormat` | `getEventHeaderFormat` |
| `CanAddEvent` | Boolean | `False` | Not enumerated | `setCanAddEvent` | `getCanAddEvent` |
| `FirstDayOfWeek` | String | `0` | Not enumerated | `setFirstDayOfWeek` | `getFirstDayOfWeek` |
| `EventDisplayDefault` | Boolean | `True` | Not enumerated | `setEventDisplayDefault` | `getEventDisplayDefault` |
| `EventListToggler` | Boolean | `True` | Not enumerated | `setEventListToggler` | `getEventListToggler` |
| `SidebarDisplayDefault` | Boolean | `True` | Not enumerated | `setSidebarDisplayDefault` | `getSidebarDisplayDefault` |
| `SidebarToggler` | Boolean | `True` | Not enumerated | `setSidebarToggler` | `getSidebarToggler` |
| `TodayHighlight` | Boolean | `False` | Not enumerated | `setTodayHighlight` | `getTodayHighlight` |
| `Height` | String | `auto` | Not enumerated | Not declared | Not declared |
| `Width` | String | `auto` | Not enumerated | Not declared | Not declared |
| `Visible` | Boolean | `True` | Not enumerated | `setVisible` | `getVisible` |
| `Enabled` | Boolean | `True` | Not enumerated | `setEnabled` | `getEnabled` |
| `PositionStyle` | String | `none` | absolute, fixed, none, relative, static, sticky | Not declared | Not declared |
| `Position` | String | `t=?; b=?; r=?; l=?` | Not enumerated | Not declared | Not declared |
| `MarginAXYTBLR` | String | `a=?; x=?; y=?; t=?; b=?; l=?; r=?` | Not enumerated | Not declared | Not declared |
| `PaddingAXYTBLR` | String | `a=?; x=?; y=?; t=?; b=?; l=?; r=?` | Not enumerated | Not declared | Not declared |
| `RawClasses` | String | `""` | Not enumerated | Not declared | Not declared |
| `RawStyles` | String | `""` | Not enumerated | Not declared | Not declared |
| `RawAttributes` | String | `""` | Not enumerated | Not declared | Not declared |

## Events

- `selectDate (event As Map, newDate As Object)`
- `selectEvent (event As Map, newEvent As Object)`
- `selectMonth (activeMonth As Object, monthIndex As Int)`
- `selectYear (activeYear As Int)`
- `destroy (event As Map)`
- `toggleSidebar (isOpen As Boolean)`
- `toggleEventList (isOpen As Boolean)`

Event names and argument signatures above are the source `#Event` declarations.

## Public Methods (53)

- `Initialize (Callback As Object, Name As String, EventName As String)`
- `DesignerCreateView (Target As BANanoElement, Props As Map)`
- `AddComponent`
- `Remove()`
- `getID() As String`
- `getHere() As String`
- `setParentID(s As String)`
- `getParentID() As String`
- `setVisible(b As Boolean)`
- `getVisible() As Boolean`
- `setEnabled(b As Boolean)`
- `getEnabled() As Boolean`
- `Refresh`
- `selectYear(y As Object)`
- `selectDate(d As String)`
- `selectMonth(d As Object)`
- `getActiveDate As String`
- `getActiveEvents As List`
- `Clear`
- `AddEvent(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eType As String, eColor As String, bEveryYear As Boolean)`
- `AddHoliday(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eColor As String, bEveryYear As Boolean)`
- `AddBirthday(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eColor As String, bEveryYear As Boolean)`
- `AddEvent1(eventm As Map)`
- `setTheme(s As String)`
- `getTheme() As String`
- `setLanguage(s As String)`
- `getLanguage() As String`
- `setFormat(s As String)`
- `getFormat() As String`
- `setTitleFormat(s As String)`
- `getTitleFormat() As String`
- `setEventHeaderFormat(s As String)`
- `getEventHeaderFormat() As String`
- `setFirstDayOfWeek(s As String)`
- `getFirstDayOfWeek() As String`
- `setEventDisplayDefault(b As Boolean)`
- `getEventDisplayDefault() As Boolean`
- `setEventListToggler(b As Boolean)`
- `getEventListToggler() As Boolean`
- `setSidebarDisplayDefault(b As Boolean)`
- `getSidebarDisplayDefault() As Boolean`
- `setSidebarToggler(b As Boolean)`
- `getSidebarToggler() As Boolean`
- `setTodayHighlight(b As Boolean)`
- `getTodayHighlight() As Boolean`
- `Destroy`
- `AddEventWithData(eID As String, eName As String, eBadge As String, eDate1 As String, eDate2 As String, eDescription As String, eType As String, eColor As String, bEveryYear As Boolean, CustomData As Map)`
- `AddCalendarEvent(eventMap As Map)`
- `RemoveCalendarEvent(eventId As String)`
- `ToggleSidebar(bOpen As Boolean)`
- `ToggleEventList(bOpen As Boolean)`
- `setCanAddEvent(b As Boolean)`
- `getCanAddEvent() As Boolean`

## Public Constants (0)

_(none declared)_

## Private Methods (1)

- `SetDefaults`

## Key Setters (15)

- `setParentID(s As String)`
- `setVisible(b As Boolean)`
- `setEnabled(b As Boolean)`
- `setTheme(s As String)`
- `setLanguage(s As String)`
- `setFormat(s As String)`
- `setTitleFormat(s As String)`
- `setEventHeaderFormat(s As String)`
- `setFirstDayOfWeek(s As String)`
- `setEventDisplayDefault(b As Boolean)`
- `setEventListToggler(b As Boolean)`
- `setSidebarDisplayDefault(b As Boolean)`
- `setSidebarToggler(b As Boolean)`
- `setTodayHighlight(b As Boolean)`
- `setCanAddEvent(b As Boolean)`

## Getters (17)

- `getID() As String`
- `getHere() As String`
- `getParentID() As String`
- `getVisible() As Boolean`
- `getEnabled() As Boolean`
- `getTheme() As String`
- `getLanguage() As String`
- `getFormat() As String`
- `getTitleFormat() As String`
- `getEventHeaderFormat() As String`
- `getFirstDayOfWeek() As String`
- `getEventDisplayDefault() As Boolean`
- `getEventListToggler() As Boolean`
- `getSidebarDisplayDefault() As Boolean`
- `getSidebarToggler() As Boolean`
- `getTodayHighlight() As Boolean`
- `getCanAddEvent() As Boolean`

## Verified Demo Usage

The demo initializes the calendar, configures theme/language/date formats, adds events with AddEventWithData and AddEvent, and calls Refresh.
The snippet follows the demonstrated call order from `pgEvoCalendar.bas`; the parent ID refers to a pre-existing mounted column/container in that page.

## Code Example

```vb
BANano.Await(app.UsesEvoCalendar)

Dim evo As SDUI5EvoCalendar 'ignore
evo.Initialize(Me, "evo", "evo")
evo.ParentID = "SDUI5ColCalendar"
evo.Theme = "default"
evo.Language = "en"
BANano.Await(evo.AddComponent)
evo.AddEventWithData("event-1", "Release", "SHIP", "2026-12-20", "", "Release date", "event", "#10b981", False, CreateMap("release": "v1"))
evo.Refresh
```
