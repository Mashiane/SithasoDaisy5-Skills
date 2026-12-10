---
name: SDUI5Select
description: SithasoDaisy5 SDUI5Select component reference — designer properties, events, ALL methods (public/private), setters, getters, emitted daisyUI classes, and usage pattern.
---

# SDUI5Select

<!-- GENERATED_SOURCE_REFERENCES_START -->
## Source References

- **Framework Source** *(read-only reference; do not add this `.bas` file to an app that uses the SithasoDaisy5 `.b4xlib`)*: [`SDUI5Select.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5/SDUI5Select.bas)
- **Demo References** *(a type reference was detected; inspect the page to confirm the component is actually instantiated before treating it as usage evidence)*:
  - [`pgContacts.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgContacts.bas)
  - [`pgEvoCalendar.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgEvoCalendar.bas)
  - [`pgFullCalendar.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgFullCalendar.bas)
  - [`pgModal.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgModal.bas)
  - [`pgSelect.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgSelect.bas)
  - [`pgValidation.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgValidation.bas)
<!-- GENERATED_SOURCE_REFERENCES_END -->

## Core Idea
SDUI5Select is a daisyUI select dropdown with options, search, multiple, and validation. **InputType controls label rendering: `normal` renders a bare select (no label), `legend`/`label-input` render the `Label` above the select, `buttons`/`buttons-floating` add prepend/append buttons.** Set `InputType = "legend"` (or `"label-input"`) for the label to display. Use GetValue/SetValue, AddItem/AddItems, and Validate/IsValid for form handling.
_SDUI5Select is a SithasoDaisy5 BANano component (daisyUI + Tailwind)._
## Skeleton Contract
Every SithasoDaisy5 component follows the same shape (see SDUI5Component base):
1. `Initialize(Callback, Name, EventName)` — sets `mCallBack`, `mName`, `mEventName`, calls `SetDefaults`.
2. `ParentID` (property / `setParentID(id)`) — attach point in the DOM.
3. `DesignerCreateView(Target, Props)` — INTERNAL (called by `AddComponent`, never from app code); reads `CustProps`, pushes daisyUI classes via `UI.AddClassDT/AddColorDT/AddRoundedDT/AddShadowDT`, appends `[BANCLEAN]<tag id="{name}">`, wires `UI.OnEvent`.
4. Live setters mutate the DOM via `UI.*ByID("{name}_child")`.

**Init signature**: `Initialize(Callback As Object, Name As String, EventName As String)` | **Has DesignerCreateView**: Yes
## Designer Properties
| Key | Type | Default | List | Setter | Getter |
|---|---|---|---|---|---|
| `ParentID` | String | — | — | `setParentID` | `getParentID` |
| `InputType` | String | normal | normal, legend, buttons, label-input, buttons-floating | `setInputType` | `getInputType` |
| `Label` | String | Select | — | `setLabel` | `getLabel` |
| `LegendColor` | String | — | — | `setLegendColor` | `getLegendColor` |
| `Placeholder` | String | Select an element | — | `setPlaceholder` | `getPlaceholder` |
| `RawOptions` | String | b4a=b4a; b4j=b4j; b4i=b4i; b4r=b4r | — | `setOptions` | `getOptions` |
| `Value` | String | — | — | `setValue` | `getValue` |
| `AllowBlank` | Boolean | True | — | `setAllowBlank` | `getAllowBlank` |
| `ValuesAsIs` | Boolean | False | — | `setValuesAsIs` | `getValuesAsIs` |
| `Color` | String | none | accent, error, info, neutral, none, primary, secondary, success, warning | `setColor` | `getColor` |
| `Size` | String | md | lg, md, none, sm, xl, xs | `setSize` | `getSize` |
| `Width` | String | full | — | `setWidth` | `getWidth` |
| `Ghost` | Boolean | False | — | `setGhost` | `getGhost` |
| `Grow` | Boolean | False | — | `setGrow` | `getGrow` |
| `Hint` | String | — | — | `setHint` | `getHint` |
| `Required` | Boolean | False | — | `setRequired` | `getRequired` |
| `Validator` | Boolean | False | — | `setValidator` | `getValidator` |
| `ValidatorHint` | String | — | — | `setValidatorHint` | `getValidatorHint` |
| `PrependColor` | String | none | — | `setPrependColor` | `getPrependColor` |
| `PrependImage` | String | — | — | `setPrependImage` | `getPrependImage` |
| `PrependIcon` | String | — | — | `setPrependIcon` | `getPrependIcon` |
| `PrependIconColor` | String | none | — | `setPrependIconColor` | `getPrependIconColor` |
| `PrependVisible` | Boolean | False | — | `setPrependVisible` | `getPrependVisible` |
| `AppendColor` | String | none | — | `setAppendColor` | `getAppendColor` |
| `AppendImage` | String | — | — | `setAppendImage` | `getAppendImage` |
| `AppendIcon` | String | — | — | `setAppendIcon` | `getAppendIcon` |
| `AppendIconColor` | String | none | — | `setAppendIconColor` | `getAppendIconColor` |
| `AppendVisible` | Boolean | False | — | `setAppendVisible` | `getAppendVisible` |
| `BackgroundColor` | String | base-200 | — | `setBackgroundColor` | `getBackgroundColor` |
| `Border` | Boolean | True | — | `setBorder` | `getBorder` |
| `BorderColor` | String | base-300 | — | `setBorderColor` | `getBorderColor` |
| `RoundedBox` | Boolean | False | — | `setRoundedBox` | `getRoundedBox` |
| `Shadow` | String | none | 2xl, inner, lg, md, none, shadow, sm, xl | `setShadow` | `getShadow` |
| `Visible` | Boolean | True | — | `setVisible` | `getVisible` |
| `Enabled` | Boolean | True | — | `setEnabled` | `getEnabled` |
| `PositionStyle` | String | none | absolute, fixed, none, relative, static, sticky | `setPositionStyle` | `getPositionStyle` |
| `Position` | String | t=?; b=?; r=?; l=? | — | `setPosition` | `getPosition` |
| `MarginAXYTBLR` | String | a=?; x=?; y=?; t=?; b=?; l=?; r=? | — | `setMarginAXYTBLR` | `getMarginAXYTBLR` |
| `PaddingAXYTBLR` | String | a=?; x=?; y=?; t=?; b=?; l=?; r=? | — | `setPaddingAXYTBLR` | `getPaddingAXYTBLR` |
| `RawClasses` | String | — | — | `setClasses` | `getClasses` |
| `RawStyles` | String | — | — | `setStyles` | `getStyles` |
| `RawAttributes` | String | — | — | `setAttributes` | `getAttributes` |

Setter and getter names are the actual source `Sub` names. `—` means this component has no named accessor for that side; designer-time values may still be consumed through `Props` in `DesignerCreateView`.
Where a designer key and method name differ, the method names shown are the source-verified mapping.
## Events
`Change(Value As String)`, `Prepend(e As BANanoEvent)`, `Append(e As BANanoEvent)`

Wire in the parent as `${mEventName}_Change`, `${mEventName}_Prepend`, or `${mEventName}_Append`. The `Change` handler receives the selected value as a `String`; the two button handlers receive a `BANanoEvent`.
## Public Methods (29)
- `Initialize(Callback As Object, Name As String, EventName As String)` _(public)_
- `SetProperties(props As Map)` _(public)_
- `GetProperties()` As Map _(public)_
- `AddComponent()` _(public)_
- `Remove()` _(public)_
- `DesignerCreateView(Target As BANanoElement, Props As Map)` _(public)_
- `Focus()` _(public)_
- `SetOptionsFromMap(m As Map)` As 'ignoredeadcode _(public)_
- `SetOptionsFromList(m As List)` _(public)_
- `Clear()` As 'ignoredeadcode _(public)_
- `AddOption(iKey As String, iValue As String)` _(public)_
- `AddOptionSelected(iKey As String, iValue As String)` _(public)_
- `HintError(s As String)` As 'ignoredeadcode _(public)_
- `IsBlank()` As Boolean _(public)_
- `ResetValidation()` _(public)_
- `SetLanguages()` _(public)_
- `SetCountries()` _(public)_
- `SetYears(yearsIntoPast As Int, yearsIntoFuture As Int)` _(public)_
- `SetMonths()` _(public)_
- `SetDays()` _(public)_
- `SetThemes()` _(public)_
- `SetValueByText(stext As String)` _(public)_
- `findValueByText(text As String)` As String _(public)_
- `MoveNext()` _(public)_
- `MovePrevious()` _(public)_
- `removeSelected()` _(public)_
- `removeByIndex(idx As Int)` _(public)_
- `findIndexByValue(value As String)` As Int _(public)_
- `removeByValue(value As String)` _(public)_
## Key Setters (43)
- `setParentID(s As String)` _(public)_
- `setVisible(b As Boolean)` _(public)_
- `setLegendColor(s As String)` As 'ignoredeadcode _(public)_
- `setEnabled(b As Boolean)` As 'ignoredeadcode _(public)_
- `setPositionStyle(s As String)` _(public)_
- `setPosition(s As String)` _(public)_
- `setAttributes(s As String)` _(public)_
- `setStyles(s As String)` _(public)_
- `setAllowBlank(b As Boolean)` _(public)_
- `setClasses(s As String)` _(public)_
- `setPaddingAXYTBLR(s As String)` _(public)_
- `setMarginAXYTBLR(s As String)` _(public)_
- `setAppendColor(s As String)` As 'ignoredeadcode _(public)_
- `setAppendIconColor(s As String)` As 'ignoredeadcode _(public)_
- `setPrependColor(s As String)` As 'ignoredeadcode _(public)_
- `setPrependIconColor(s As String)` As 'ignoredeadcode _(public)_
- `setBackgroundColor(s As String)` As 'ignoredeadcode _(public)_
- `setBorder(b As Boolean)` As 'ignoredeadcode _(public)_
- `setBorderColor(s As String)` As 'ignoredeadcode _(public)_
- `setRoundedBox(b As Boolean)` As 'ignoredeadcode _(public)_
- `setShadow(s As String)` As 'ignoredeadcode _(public)_
- `setWidth(s As String)` As 'ignoredeadcode _(public)_
- `setInputType(s As String)` _(public)_
- `setPrependVisible(b As Boolean)` As 'ignoredeadcode _(public)_
- `setAppendVisible(b As Boolean)` As 'ignoredeadcode _(public)_
- `setOptions(s As String)` As 'ignoredeadcode _(public)_
- `setValuesAsIs(b As Boolean)` _(public)_
- `setColor(s As String)` As 'ignoredeadcode _(public)_
- `setGhost(b As Boolean)` As 'ignoredeadcode _(public)_
- `setGrow(b As Boolean)` As 'ignoredeadcode _(public)_
- `setHint(s As String)` _(public)_
- `setLabel(s As String)` _(public)_
- `setPlaceholder(s As String)` As 'ignoredeadcode _(public)_
- `setRequired(b As Boolean)` As 'ignoredeadcode _(public)_
- `setAppendImage(s As String)` As 'ignoredeadcode _(public)_
- `setAppendIcon(s As String)` As 'ignoredeadcode _(public)_
- `setPrependImage(s As String)` As 'ignoredeadcode _(public)_
- `setPrependIcon(s As String)` As 'ignoredeadcode _(public)_
- `setSize(s As String)` As 'ignoredeadcode _(public)_
- `setValidator(b As Boolean)` _(public)_
- `setValidatorHint(s As String)` _(public)_
- `setValue(s As String)` As 'ignoredeadcode _(public)_
- `setSelectedIndex(i As Int)` _(public)_
## Getters (47)
- `getID()` As String _(public)_
- `getParentID()` As String _(public)_
- `getHere()` As String _(public)_
- `getVisible()` As Boolean _(public)_
- `getLegendColor()` As String _(public)_
- `getEnabled()` As Boolean _(public)_
- `getPositionStyle()` As String _(public)_
- `getPosition()` As String _(public)_
- `getAllowBlank()` As Boolean _(public)_
- `getAttributes()` As String _(public)_
- `getStyles()` As String _(public)_
- `getClasses()` As String _(public)_
- `getPaddingAXYTBLR()` As String _(public)_
- `getMarginAXYTBLR()` As String _(public)_
- `getAppendColor()` As String _(public)_
- `getAppendIconColor()` As String _(public)_
- `getPrependColor()` As String _(public)_
- `getPrependIconColor()` As String _(public)_
- `getBackgroundColor()` As String _(public)_
- `getBorder()` As Boolean _(public)_
- `getBorderColor()` As String _(public)_
- `getRoundedBox()` As Boolean _(public)_
- `getShadow()` As String _(public)_
- `getWidth()` As String _(public)_
- `getInputType()` As String _(public)_
- `getAppendIcon()` As String _(public)_
- `getAppendVisible()` As Boolean _(public)_
- `getPrependIcon()` As String _(public)_
- `getPrependVisible()` As Boolean _(public)_
- `getOptions()` As String _(public)_
- `getValuesAsIs()` As Boolean _(public)_
- `getAppendImage()` As String _(public)_
- `getPrependImage()` As String _(public)_
- `getColor()` As String _(public)_
- `getGhost()` As Boolean _(public)_
- `getGrow()` As Boolean _(public)_
- `getHint()` As String _(public)_
- `getLabel()` As String _(public)_
- `getPlaceholder()` As String _(public)_
- `getRequired()` As Boolean _(public)_
- `getSize()` As String _(public)_
- `getValidator()` As Boolean _(public)_
- `getValidatorHint()` As String _(public)_
- `getValue()` As String _(public)_
- `getText()` As String _(public)_
- `getSelectedIndex()` As Int _(public)_
- `getItemCount()` As Int _(public)_
## Private Methods (0)
_(none)_
## Verified Demo Usage

Real syntax from [`pgSelect.bas`](https://github.com/Mashiane/SithasoDaisy5/blob/main/03.%20Source%20Code/SithasoDaisy5DemoCode/B4J/pgSelect.bas) (verified demo):

```b4j
Private SDUI5Select1 As SDUI5Select		'ignore
Private SDUI5Select10 As SDUI5Select		'ignore
Private SDUI5Select11 As SDUI5Select		'ignore
Private SDUI5Select12 As SDUI5Select		'ignore
Private SDUI5Select13 As SDUI5Select		'ignore
Private SDUI5Select14 As SDUI5Select		'ignore
Private SDUI5Select15 As SDUI5Select		'ignore
Private SDUI5Select16 As SDUI5Select		'ignore
BANano.Await(SDUI5Container1.AddComponent)
```
## Emits (daisyUI classes pushed in DesignerCreateView)
_(none emitted directly — relies on base/CustProps)_
## Code Example
For a select read by its change handler, keep the component in a module field and set its initial options before mounting it:

```b4j
Private roleSelect As SDUI5Select
Private currentRole As String = "Staff"

Private Sub BuildRoleSelect(parentId As String)
	roleSelect.Initialize(Me, "roleSelect", "roleSelect")
	roleSelect.ParentID = parentId
	roleSelect.Label = "Workspace role"
	roleSelect.InputType = "legend"
	roleSelect.Options = "Staff=Staff;Manager=Manager"
	roleSelect.ValuesAsIs = True
	roleSelect.Value = "Staff"
	BANano.Await(roleSelect.AddComponent)
End Sub


Private Sub roleSelect_Change(value As String)
	currentRole = value
	BANano.Await(Show)
End Sub
```
`Options` is the source-backed `setOptions` property; option keys and values use semicolon-separated `key=value` pairs. Keeping `roleSelect` at module scope lets the handler read the same instance that `BuildRoleSelect` initialized.
## Composes With
<!-- Parent containers / child items / sibling components this pairs with. Fill for high-value components. -->
- Shared helpers: Visible/Enabled/Position/Margins/Paddings/RawClasses/RawStyles/RawAttributes/TextSize/BackgroundImage. Dimensions are component-specific: this component exposes Width, but not Height; use only dimensions listed in this component's properties and methods above.
- Add to a parent via `ParentID` then `BANano.Await(AddComponent)` — never call `DesignerCreateView` explicitly; `AddComponent` runs it internally.
