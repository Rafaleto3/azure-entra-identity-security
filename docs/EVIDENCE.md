# Lab evidence — 2026-12-20

[Live preflight and deployment acceptance gate](LIVE_PREFLIGHT.md). Deployment is blocked pending a standalone test tenant and isolated subscription; no production directory changes were made.
This repository contains an independently implemented lab. It is not a claim of commercial production experience.
Do not commit tokens, subscription/tenant IDs, user object IDs, account names, real client data, state files, or sensitive screenshots.

| Test | Date | Expected behavior | Actual result | Redacted artifact |
|---|---|---|---|---|
| Tenant isolation preflight | 2026-12-20 | Identify an isolated standalone workforce test tenant | BLOCKED — business directory is the only accessible tenant; standalone tenant selected; no changes made | Live Azure portal inspection |
| Terraform validate and fmt | 2026-12-20 | Pass | PASS — GitHub Actions; not an authenticated Azure plan | [CI run 8](https://github.com/Rafaleto3/azure-entra-identity-security/actions/runs/50631385559) |
| Offline mocked security assertions | 2026-12-20 | Pass, no real resources | PASS — 5 passed, 0 failed: defaults, report-only, emergency exclusion, immutable OIDC and wildcard rejection | [CI run 8](https://github.com/Rafaleto3/azure-entra-identity-security/actions/runs/50631385559) |
| Terraform plan | | Reviewed, only lab resources | Pending | |
| Deployment | | Successful | Pending | |
| Security checks | | As documented | Pending | |
| Failure/recovery test | | As documented | Pending | |
| Cleanup | | Lab resources removed | Pending | |

Add sanitized screenshots and short commands, record problems honestly, and include your troubleshooting decisions.
