# Gate State Machine (`G0`–`G8`)

Canonical specification: [skills/sd5-web-orchestrator/references/gate-state-machine.md](../../skills/sd5-web-orchestrator/references/gate-state-machine.md).

This architectural index establishes the repository-level contract required by `CONSTRAINTS.md` and `docs/adr/ADR-001`–`ADR-004`:

- **Valid gate states (`5`):** `PASS`, `FAIL`, `BLOCKED`, `NOT RUN`, `NOT APPLICABLE` (`WARN` is never a gate state).
- **Mandatory progression:** `G0` (Intake & Scope) -> `G1` (Design & Contracts) -> `G2` (Implementation Evidence) -> `G3` (Static L4/L5) -> `G4` (B4J Build) -> `G5` (Browser Runtime) -> `G6` (Visual/UX & Keyboard) -> `G7` (Regression) -> `G8` (Delivery Authority).
- **Remediation ceiling:** 3 consecutive failures on the same `(gate, scope)` escalate on the 4th failure (`ADR-002`).
- **Delivery authority:** `run-pipeline.ps1` writes `.agent/DELIVERY.json`; `check-delivery.ps1` is the sole reader and returns `STALE` (exit 1) if any tracked source file changes after evidence capture (`ADR-001`).
