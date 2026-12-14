---
name: SDUI5AOS
description: Source-verified SithasoDaisy5 SDUI5AOS API, properties, events, defaults, methods, dependencies, and usage evidence.
---

# SDUI5AOS

## Source References

- Framework source: `C:\b4j\workspace\0SithasoDaisy5\SDUI5AOS.bas` (designer properties lines 8-20; Initialize line 108; no #Event declarations; SHA-256 `f376c65fe8706451b338608864638ad50f1132d08274be1c9a74a400cd3cfc79`; configured local snapshot, no Git metadata in that checkout).
- Framework registration: `SithasoDaisy5.b4j` `Module9=SDUI5AOS`; project SHA-256 `9dc6168e02bc7e66fd671ee0b273648451b6a096a2b14144b5cb66aa3e66a2b3`.
- Demo source: `C:\b4j\workspace\0SithasoDaisy5DemoCode\B4J\pgAOS.bas` (initialization at line 43; SHA-256 `a80247f251d908cf98b393b3bb284a914bbc1963f08a2c565c46db149cdb5d38`).

## Core Idea

Headless B4J wrapper for Animate On Scroll. AddComponent initializes the AOS bridge; animation attributes are applied to elements elsewhere in the page.

## Lifecycle and Dependencies

- Call `BANano.Await(app.UsesAOS)` before `Initialize`; source checks that the lazy-loaded asset bundle is available during initialization. The loader is provided by `SDUI5App`.
- The source API is `Initialize(Callback As Object, Name As String, EventName As String)`, property assignment, then `BANano.Await(component.AddComponent)`. Use an already-mounted `SDUI5Column` as the parent for visual components.
- `DesignerCreateView` is framework-internal; application code does not call it.

## Designer Properties

| Key | Type | Default | Allowed values | Setter | Getter |
|---|---|---|---|---|---|
| `ParentID` | String | `""` | Not enumerated | `setParentID` | `getParentID` |
| `Duration` | Int | `800` | Not enumerated | `setDuration` | `getDuration` |
| `Delay` | Int | `0` | Not enumerated | `setDelay` | `getDelay` |
| `Offset` | Int | `120` | Not enumerated | `setOffset` | `getOffset` |
| `Easing` | String | `ease` | ease, ease-in, ease-out, ease-in-out, ease-in-back, ease-out-back, ease-in-out-back, ease-in-sine, ease-out-sine, ease-in-out-sine, ease-in-quad, ease-out-quad, ease-in-out-quad, ease-in-cubic, ease-out-cubic, ease-in-out-cubic, ease-in-quart, ease-out-quart, ease-in-out-quart, linear | `setEasing` | `getEasing` |
| `Once` | Boolean | `False` | Not enumerated | `setOnce` | `getOnce` |
| `Mirror` | Boolean | `False` | Not enumerated | `setMirror` | `getMirror` |
| `AnchorPlacement` | String | `top-bottom` | top-bottom, top-center, top-top, center-bottom, center-center, center-top, bottom-bottom, bottom-center, bottom-top | `setAnchorPlacement` | `getAnchorPlacement` |
| `Disable` | String | `none` | none, phone, tablet, mobile, true, false | `setDisable` | `getDisable` |
| `StartEvent` | String | `DOMContentLoaded` | Not enumerated | `setStartEvent` | `getStartEvent` |
| `ThrottleDelay` | Int | `99` | Not enumerated | `setThrottleDelay` | `getThrottleDelay` |
| `DebounceDelay` | Int | `50` | Not enumerated | `setDebounceDelay` | `getDebounceDelay` |
| `DisableMutationObserver` | Boolean | `False` | Not enumerated | `setDisableMutationObserver` | `getDisableMutationObserver` |

## Events

_(none declared)_

Event names and argument signatures above are the source `#Event` declarations.

## Public Methods (49)

- `Initialize (Callback As Object, Name As String, EventName As String)`
- `getID() As String`
- `SetProperties(props As Map)`
- `GetProperties As Map`
- `AddComponent`
- `Remove()`
- `setParentID(s As String)`
- `getParentID As String`
- `getHere() As String`
- `OnEvent(event As String, methodName As String)`
- `setDuration(i As Int)`
- `getDuration As Int`
- `setDelay(i As Int)`
- `getDelay As Int`
- `setOffset(i As Int)`
- `getOffset As Int`
- `setEasing(s As String)`
- `getEasing As String`
- `setOnce(b As Boolean)`
- `getOnce As Boolean`
- `setMirror(b As Boolean)`
- `getMirror As Boolean`
- `setAnchorPlacement(s As String)`
- `getAnchorPlacement As String`
- `setDisable(s As String)`
- `getDisable As String`
- `setStartEvent(s As String)`
- `getStartEvent As String`
- `setThrottleDelay(i As Int)`
- `getThrottleDelay As Int`
- `setDebounceDelay(i As Int)`
- `getDebounceDelay As Int`
- `setDisableMutationObserver(b As Boolean)`
- `getDisableMutationObserver As Boolean`
- `BuildOptions As Map`
- `DesignerCreateView (Target As BANanoElement, Props As Map)`
- `Init`
- `InitWithOptions(options As Map)`
- `Refresh`
- `RefreshHard`
- `Animate(selectorOrID As String, animation As String) As SDUI5AOS`
- `AnimateAdvanced(selectorOrID As String, animation As String, duration As Int, delay As Int, once As Boolean, offset As Int, easing As String) As SDUI5AOS`
- `SetAnimation(selectorOrID As String, animation As String) As SDUI5AOS`
- `SetDurationOn(selectorOrID As String, duration As Int) As SDUI5AOS`
- `SetDelayOn(selectorOrID As String, delay As Int) As SDUI5AOS`
- `SetEasingOn(selectorOrID As String, easing As String) As SDUI5AOS`
- `SetAnchorOn(selectorOrID As String, anchorSelector As String) As SDUI5AOS`
- `SetAnchorPlacementOn(selectorOrID As String, placement As String) As SDUI5AOS`
- `SetOnceOn(selectorOrID As String, once As Boolean) As SDUI5AOS`

## Public Constants (52)

- `ANIM_FADE As String = "fade"`
- `ANIM_FADE_UP As String = "fade-up"`
- `ANIM_FADE_DOWN As String = "fade-down"`
- `ANIM_FADE_LEFT As String = "fade-left"`
- `ANIM_FADE_RIGHT As String = "fade-right"`
- `ANIM_FADE_UP_RIGHT As String = "fade-up-right"`
- `ANIM_FADE_UP_LEFT As String = "fade-up-left"`
- `ANIM_FADE_DOWN_RIGHT As String = "fade-down-right"`
- `ANIM_FADE_DOWN_LEFT As String = "fade-down-left"`
- `ANIM_FLIP_UP As String = "flip-up"`
- `ANIM_FLIP_DOWN As String = "flip-down"`
- `ANIM_FLIP_LEFT As String = "flip-left"`
- `ANIM_FLIP_RIGHT As String = "flip-right"`
- `ANIM_SLIDE_UP As String = "slide-up"`
- `ANIM_SLIDE_DOWN As String = "slide-down"`
- `ANIM_SLIDE_LEFT As String = "slide-left"`
- `ANIM_SLIDE_RIGHT As String = "slide-right"`
- `ANIM_ZOOM_IN As String = "zoom-in"`
- `ANIM_ZOOM_IN_UP As String = "zoom-in-up"`
- `ANIM_ZOOM_IN_DOWN As String = "zoom-in-down"`
- `ANIM_ZOOM_IN_LEFT As String = "zoom-in-left"`
- `ANIM_ZOOM_IN_RIGHT As String = "zoom-in-right"`
- `ANIM_ZOOM_OUT As String = "zoom-out"`
- `EASING_LINEAR As String = "linear"`
- `EASING_EASE As String = "ease"`
- `EASING_EASE_IN As String = "ease-in"`
- `EASING_EASE_OUT As String = "ease-out"`
- `EASING_EASE_IN_OUT As String = "ease-in-out"`
- `EASING_EASE_IN_BACK As String = "ease-in-back"`
- `EASING_EASE_OUT_BACK As String = "ease-out-back"`
- `EASING_EASE_IN_OUT_BACK As String = "ease-in-out-back"`
- `EASING_EASE_IN_SINE As String = "ease-in-sine"`
- `EASING_EASE_OUT_SINE As String = "ease-out-sine"`
- `EASING_EASE_IN_OUT_SINE As String = "ease-in-out-sine"`
- `EASING_EASE_IN_QUAD As String = "ease-in-quad"`
- `EASING_EASE_OUT_QUAD As String = "ease-out-quad"`
- `EASING_EASE_IN_OUT_QUAD As String = "ease-in-out-quad"`
- `EASING_EASE_IN_CUBIC As String = "ease-in-cubic"`
- `EASING_EASE_OUT_CUBIC As String = "ease-out-cubic"`
- `EASING_EASE_IN_OUT_CUBIC As String = "ease-in-out-cubic"`
- `EASING_EASE_IN_QUART As String = "ease-in-quart"`
- `EASING_EASE_OUT_QUART As String = "ease-out-quart"`
- `EASING_EASE_IN_OUT_QUART As String = "ease-in-out-quart"`
- `ANCHOR_TOP_BOTTOM As String = "top-bottom"`
- `ANCHOR_TOP_CENTER As String = "top-center"`
- `ANCHOR_TOP_TOP As String = "top-top"`
- `ANCHOR_CENTER_BOTTOM As String = "center-bottom"`
- `ANCHOR_CENTER_CENTER As String = "center-center"`
- `ANCHOR_CENTER_TOP As String = "center-top"`
- `ANCHOR_BOTTOM_BOTTOM As String = "bottom-bottom"`
- `ANCHOR_BOTTOM_CENTER As String = "bottom-center"`
- `ANCHOR_BOTTOM_TOP As String = "bottom-top"`

## Private Methods (1)

- `SetDefaults`

## Key Setters (21)

- `SetProperties(props As Map)`
- `setParentID(s As String)`
- `setDuration(i As Int)`
- `setDelay(i As Int)`
- `setOffset(i As Int)`
- `setEasing(s As String)`
- `setOnce(b As Boolean)`
- `setMirror(b As Boolean)`
- `setAnchorPlacement(s As String)`
- `setDisable(s As String)`
- `setStartEvent(s As String)`
- `setThrottleDelay(i As Int)`
- `setDebounceDelay(i As Int)`
- `setDisableMutationObserver(b As Boolean)`
- `SetAnimation(selectorOrID As String, animation As String) As SDUI5AOS`
- `SetDurationOn(selectorOrID As String, duration As Int) As SDUI5AOS`
- `SetDelayOn(selectorOrID As String, delay As Int) As SDUI5AOS`
- `SetEasingOn(selectorOrID As String, easing As String) As SDUI5AOS`
- `SetAnchorOn(selectorOrID As String, anchorSelector As String) As SDUI5AOS`
- `SetAnchorPlacementOn(selectorOrID As String, placement As String) As SDUI5AOS`
- `SetOnceOn(selectorOrID As String, once As Boolean) As SDUI5AOS`

## Getters (2)

- `getID() As String`
- `getHere() As String`

## Verified Demo Usage

The demo initializes the headless wrapper, sets Duration, Once, Offset, and Easing, and awaits AddComponent. It calls app.UsesAOS before Initialize.
The snippet follows the demonstrated call order from `pgAOS.bas`; the parent ID refers to a pre-existing mounted column/container in that page.

## Code Example

```vb
BANano.Await(app.UsesAOS)

Dim aos As SDUI5AOS 'ignore
aos.Initialize(Me, "aos", "aos")
aos.ParentID = "SDUI5Container1"
aos.Duration = 800
aos.Once = True
aos.Offset = 100
aos.Easing = "ease-out-cubic"
BANano.Await(aos.AddComponent)
```
