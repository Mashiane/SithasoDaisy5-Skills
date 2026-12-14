# ADR-002: Single-Source Rules (`rules-enforcer.md`), `NEG-*` Registry, and Remediation Counters

## Status
Accepted

## Context
Duplicating normative `RULE-*` or `NEG-*` definitions across `SKILL.md` files and scripts leads to conflicting rule IDs and undocumented gate citations.

## Decision
1. All `RULE-*` rules live canonically in `skills/sithasodaisy5/references/rules-enforcer.md`, and all `NEG-*` rules live canonically in `skills/sithasodaisy5/references/negative-knowledge.md`.
2. Every cited `RULE-*` or `NEG-*` ID must resolve to a canonical heading; repo validation (`tools/validate-skills.ps1`) rejects undefined IDs.
3. Gate remediation follows `skills/sd5-web-orchestrator/references/gate-state-machine.md`: a 4th consecutive failure on the same `(gate, scope)` halts and escalates rather than looping indefinitely.

## Consequences
- `CONSTRAINTS.md` and `tools/check-constraints.ps1` enforce zero undefined rule/NEG IDs on every commit and CI run.
- Adding a new trap or rule requires updating the canonical reference first.
