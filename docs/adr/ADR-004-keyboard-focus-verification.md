# ADR-004: Keyboard-Path and Focus Verification Scope

## Status
Accepted

## Context
`skills/ENGINEERING-CONSTITUTION.md` Art II.15 previously declared all keyboard traversal and form checks out of scope, leaving a WCAG 2.2 AA gap where pages could pass `G6` with unreachable controls, invisible focus, or positive `tabindex` anti-patterns.

## Decision
Reopen Art II.15 strictly for **keyboard-path and focus verification** (`playwright_test.js` `auditKeyboardAndFocus`: Tab progression over visible interactive elements, visible focus styling, and zero `tabindex > 0`), while keeping domain-specific form validation semantics out of scope unless explicitly requested by the user.

## Consequences
- `G5`/`G6` Playwright runs surface keyboard-reachability and focus defects automatically.
- Does not import Android IME / soft-keyboard resize rules onto web.
