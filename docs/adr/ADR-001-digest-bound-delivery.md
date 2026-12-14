# ADR-001: Digest-Bound Delivery Authority (`DELIVERY.json` / `check-delivery.ps1`)

## Status
Accepted

## Context
Prose handoffs and historical screenshots can remain green in a project folder after `.b4j`, `.bas`, `Files/`, or `contract/` edits invalidate them. Without a single machine-checked verdict bound to a current source digest, agents can report a stale app as delivered.

## Decision
`run-pipeline.ps1` is the sole writer of `.agent/DELIVERY.json`, and `check-delivery.ps1` is the sole reader and delivery authority (`skills/ENGINEERING-CONSTITUTION.md` Art XII). Any post-run edit to `.b4j`, `.bas`, `contract/`, `Files/`, or `JsonLayouts/` invalidates the source digest and yields `STALE` (exit 1).

## Consequences
- Delivery readiness cannot be claimed by reading prose logs alone.
- Every gate artifact (`G2` implementation manifest, `G6` UX evidence, `G7` regression evidence) must carry the current source digest and pass `Evidence.psm1` structural validation.
