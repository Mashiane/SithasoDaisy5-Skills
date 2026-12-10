# SDUI5AOS

## Framework Source

`C:\b4j\workspace\0SithasoDaisy5\SDUI5AOS.bas`

## Core Idea

Headless AOS scroll-animation controller. It initializes AOS and can animate matching elements or set per-target animation options.

## Lifecycle

Load `app.UsesAOS` before `Initialize`. `Initialize` throws a uses error when the AOS assets are not registered.

```b4x
BANano.Await(app.UsesAOS)
Dim aos As SDUI5AOS 'ignore
aos.Initialize(Me, "aos", "aos")
aos.Duration = 800
aos.Once = True
BANano.Await(aos.AddComponent)
```

## Designer Properties

Key properties include `ParentID`, `Duration`, `Delay`, `Offset`, `Easing`, `Once`, `Mirror`, `AnchorPlacement`, `Disable`, `StartEvent`, `ThrottleDelay`, `DebounceDelay`, and `DisableMutationObserver`.

## Key Methods

- `Refresh`
- `RefreshHard`
- `Animate(selectorOrID, animation)`
- `AnimateAdvanced(...)`
- `SetAnimation(...)`
- `SetDurationOn(...)`
- `SetDelayOn(...)`
- `SetEasingOn(...)`
- `SetAnchorOn(...)`
- `SetAnchorPlacementOn(...)`
- `SetOnceOn(...)`
- `Remove`
