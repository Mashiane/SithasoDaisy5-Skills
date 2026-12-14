# Constraints — SithasoDaisy5-Skills

**Status:** v1.1 (2026-12-14). Authority: `skills/ENGINEERING-CONSTITUTION.md` Articles VIII, IX, XII.
**Purpose:** Record this repository's quality bar as verifiable numbers and prevent backward drift.
**Check:** `powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-constraints.ps1`

## Floor (always enforced, no exception)

- Do not skip a gate, or relabel `FAIL`, `BLOCKED`, `NOT RUN`, `PARTIAL`, or `STALE` as `PASS`.
- Do not lower a threshold, delete a rule, delete a component doc, or remove a check to pass CI.
- Do not call an app delivered without `skills/sd5-web-verify/scripts/check-delivery.ps1` exit 0 on the current source digest (`docs/adr/ADR-001-digest-bound-delivery.md`).
- Do not add a suppression, stub, empty catch, or disabled check without a dated exception below.
- Do not edit framework (`C:\b4j\workspace\0SithasoDaisy5\*.bas`) or demo source to make app-authored code pass.
- Do not commit a secret, a live token, or a non-placeholder credential.
- A change that tightens the bar is silent; a change that loosens it requires an exception and a decision record in `docs/adr/`.

## Enforced with numbers

| Dimension | Floor | Current | Checked by |
|---|---|---|---|
| Documented components | >= 163 | 163 (`components/*.md`) | `tools/check-constraints.ps1` |
| Production skills | >= 12 | 12 (`skills/skills-registry.json`) | `tools/validate-skills.ps1` + `tools/check-constraints.ps1` |
| Reference guides | >= 34 | 34 (`references/*.md`) | `tools/check-constraints.ps1` |
| Domain chapters | >= 10 | 10 (`chapters/*.md`) | `tools/check-constraints.ps1` |
| Formalized negative rules (`NEG-*`) | >= 53 | 53 (`negative-knowledge.md`) | `tools/check-constraints.ps1` |
| Undefined `RULE-*` / `NEG-*` citations | 0 | 0 | `tools/validate-doc-structure.ps1` |
| Broken markdown links / anchors | 0 | 0 | `tools/validate-doc-structure.ps1` |
| Unknown `SDUI5*` tokens / chapter member drift | 0 | 0 | `tools/check-recipe-drift.ps1` |
| Skill registry / discovery errors | 0 | 0 (`6` golden tasks) | `tools/validate-skills.ps1` + `tools/check-discovery.ps1 -RequireGolden` |
| Distribution hygiene & manifests | PASS | PASS | `tools/verify-dist.ps1` |
| Conformance gate negative suite | 100% pass | 9/9 cases | `tools/test-verify-conformance.ps1` |
| Manifest & evidence receipt tests | 100% pass | PASS | `test_manifest_integrity.py` + `gate-evidence.tests.ps1` |

## Measured, not yet enforced

| Metric | Value on 2026-12-14 | Direction |
|---|---|---|
| daisyUI v5 static mapping coverage | 63/68 mapped (`92.6%`), 5 unmapped, 87 SD5 extensions (`daisyui-parity-benchmark.md`) | track accurately |
| Per-class API corpus coverage | 163/163 modules (`component-api/events/properties.json`) | maintain 100% |
| Keyboard, focus & guarded journey checks (`playwright_test.js` + `navigate.js`) | Enforced in G5 via `run-pipeline.ps1` when Playwright is installed | enforce live on target apps |

## Exceptions

| ID | Rule / gate | Reason | Owner | Expires |
|---|---|---|---|---|
| — | none open | No open exceptions. All quality floors active. | — | — |

## Verification

```powershell
# Every edit / commit
powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-constraints.ps1

# Release / CI (no warnings, no expired exceptions)
powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-constraints.ps1 -Strict

# Conformance & evidence test suites
powershell -NoProfile -ExecutionPolicy Bypass -File tools/test-verify-conformance.ps1
python skills/sd5-web-verify/scripts/tests/test_manifest_integrity.py -v
```

## Ratchet rule

A number moves only in the safe direction. Lowering a floor, deleting a doc, or removing a rule requires a dated exception above plus an ADR in `docs/adr/`.
