# Generated App Security Threat Model

Complete this before G8. It is a design and verification record, not a
certification. Every item needs an owner, decision and evidence status.

## Application Boundary

- App name:
- Deployment surface:
- Trust boundaries:
- Authenticated roles:
- Sensitive data:
- External services:
- Secrets and credential sources:

## Threat Matrix

| Threat | Affected area | Control | Verification | Status |
|---|---|---|---|---|
| Authentication bypass | | | | OPEN |
| Authorization/IDOR | | | | OPEN |
| Input injection | | | | OPEN |
| Reflected/stored XSS | | | | OPEN |
| Output encoding | | | | OPEN |
| CSRF | | | | OPEN |
| CORS misconfiguration | | | | OPEN |
| File upload abuse | | | | OPEN |
| Secret exposure | | | | OPEN |
| Dependency supply-chain risk | | | | OPEN |
| Transport security | | | | OPEN |
| Session/token handling | | | | OPEN |
| PWA cache/data exposure | | | | OPEN |
| Error/log data leakage | | | | OPEN |
| Destructive-action confirmation | | | | OPEN |

## Evidence Rules

- Static secret/token scans are heuristics, not penetration certification.
- A dependency audit records scope, tool, version, date and findings.
- Runtime security behavior needs browser/network evidence.
- Human security review is required for authentication, authorization,
  payments, uploads and destructive operations.
