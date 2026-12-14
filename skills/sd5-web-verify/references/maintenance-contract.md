# Maintenance Contract

Gate scripts stay in sync with `rules-enforcer.md` and `ux-master-doctrine.md`. When you:

- add a rule, update `rules-enforcer.md` and the relevant script check;
- add a NEG, update `negative-knowledge.md` and `pre-scan.ps1` when regex-detectable;
- add an ARCH pattern, update `page-architectures.md` and check for false positives;
- add a documented setter, update the `$docSetters` allowlist in `pre-scan.ps1`;
- add or change a gate, update `Evidence.psm1` and both `run-pipeline.ps1` and `check-delivery.ps1`.

If a script is out of sync with the rules, fix the script; do not work around it.

## Which engine, when

- **Gate scripts** (pre-scan, verify-conformance, check-contract, capture-screens, build-banano-app,
  build-watch, production-hardening, check-delivery) are PowerShell. Invoke with
  `powershell.exe -NoProfile -ExecutionPolicy Bypass -File`; Windows PowerShell 5.1+ is sufficient.
  Exit codes 0/1/2.
- **Regeneration utilities** (`extract.py`, `gen_components.py`, `generate_manifest.py`,
  `generate_core_index.py`, `generate_provenance.py`, `crossref_daisyui.py`,
  `enrich_components.py`, `add_verified_demo_citations.py`) stay Python stdlib-only.
  They are skill-maintenance tooling, not delivery gates.
- **Playwright interactive verification** (`browser_capture.js`, `playwright_test.js`,
  `navigate.js`) executes live CDP capture, WCAG keyboard/focus checks, and JSON journey
  steps under G5/G6.
- **Package hygiene** is enforced by `tools/verify-dist.ps1`; temporary dev one-off debug
  scripts must not remain tracked under `skills/sd5-web-verify/scripts/`.
