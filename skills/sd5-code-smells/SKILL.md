---
name: sd5-code-smells
description: Review and remediate code smells in SithasoDaisy5 skills, B4J/BANano samples, Python scripts, and JSON configuration. Use the advisory validator for executable-source triage, not as a complete smell catalog or a hard gate.
metadata:
  category: quality
  triggers: code smell, quality, refactoring, clean code, validation, smell review
---

# SithasoDaisy5 Code Smell Review

Use this skill to review code-smell risk in repository documentation and executable source. It complements, but does not replace, `sd5-web-verify`.

## Scope

| Artifact | Primary review |
|---|---|
| `SKILL.md` and reference Markdown | duplication, fallacious comments, inconsistent vocabulary, obfuscated instructions |
| B4J/BANano `.bas` and `.b4j` files | bloated subs/classes, change preventers, weak names, coupling, invalid framework calls |
| Python scripts | side effects, mutable globals, long functions, data/coupling issues |
| JSON and registry files | duplicate data, primitive data clumps, inconsistent keys and versions |

## Review Classes

Apply established smell categories only where the evidence is meaningful:

- **Bloaters:** long method, large class, long parameter list, data clump, primitive obsession
- **Object-orientation abuse:** feature envy, data class, inappropriate static behavior
- **Change preventers:** shotgun surgery, divergent change
- **Dispensables:** duplicated code, dead code, speculative generality, lazy element
- **Couplers:** message chain, middle man, insider trading
- **Obfuscators:** complicated Boolean, magic number, vertical separation, inconsistent style
- **Functional/Python:** side effects, mutable global state, imperative loop where a clearer transformation exists

Do not infer a smell from a filename or one regex match. Confirm intent and behavior before recommending a change.

## Advisory Validator

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File tools/validate-skills.ps1 -CodeSmells
```

The validator is intentionally advisory:

- It scans shipped `.py` and `.bas` files only.
- Markdown and JSON remain manual-review artifacts.
- Findings never change PASS/FAIL.
- Regex findings are triage signals, not confirmed defects.
- Every real finding must include file, line/location, smell class, evidence, impact, and a manual review decision.

The current implementation is a small heuristic set for common risks. It does not claim complete coverage of any external 56-smell catalog.

## Remediation Rules

- Extract duplication only after responsibility is clear.
- Rename only when behavior and domain language support the new name.
- Remove dead code only after confirming reachability and external configuration.
- Split large classes or methods only along stable responsibilities.
- Preserve public framework APIs and existing app behavior.
- Keep generated and framework-source files out of app-building changes.
- Re-run `validate-skills.ps1`, documentation structure validation, and the applicable package gate after remediation.

## Metadata

```yaml
name: sd5-code-smells
description: Advisory code-smell review for SithasoDaisy5 repository artifacts
category: quality
depends: []
recommends: [sd5-web-verify]
risk: safe
status: stable
version: 0.93
authority: 4
platforms: [web, b4j, banano, python, markdown, json]
```

## Related

- `sd5-web-verify` - static conformance and package gates
- `sd5-web-regression` - impact and baseline review
