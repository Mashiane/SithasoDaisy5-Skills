# ADR-003: Generated Provenance, Manifests, and Per-Class API Corpus

## Status
Accepted

## Context
Checking only `SDUI5*` class existence and a flat setter allowlist (`framework_setters.json`) allows invented properties, methods, events, and wrong argument counts on typed `SDUI5*` variables to slip past static verification.

## Decision
1. `skills/sithasodaisy5/references/component-api.json`, `component-events.json`, and `component-properties.json` are mechanically extracted from all 163 registered `.bas` modules in `SithasoDaisy5.b4j` via `tools/generate_web_api_corpus.py`.
2. `skills/sd5-web-verify/scripts/verify-conformance.ps1` enforces member-level API conformance and method/event argument counts against this per-class corpus (Check `[9/9]`).
3. `component-manifest.md`, `component-provenance.json`, and `component-summary.json` remain generated artifacts, verified by `skills/sd5-web-verify/scripts/tests/test_manifest_integrity.py`.

## Consequences
- Invented members and wrong argument counts fail statically before `B4JBuilder` runs.
- Framework updates require re-running `tools/generate_web_api_corpus.py` alongside `generate_manifest.py` / `generate_provenance.py`.
