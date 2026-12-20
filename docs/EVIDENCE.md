# Lab evidence — 2026-12-20

[Live preflight and deployment acceptance gate](LIVE_PREFLIGHT.md). A separate lab directory was created successfully; deployment remains pending tenant sign-in, isolation/role verification, licensing and a lab-associated subscription. No production directory policies, roles or licenses were changed.
This repository contains an independently implemented lab. It is not a claim of commercial production experience.
Do not commit tokens, subscription/tenant IDs, user object IDs, account names, real client data, state files, or sensitive screenshots.

| Test | Date | Expected behavior | Actual result | Redacted artifact |
|---|---|---|---|---|
| Tenant isolation preflight | 2026-12-20 | Identify an isolated standalone workforce test tenant | BLOCKED — business directory is the only accessible tenant; standalone tenant selected; no changes made | Live Azure portal inspection |
| Tenant creation | 2026-12-20 | Create separate workforce directory with dedicated billing scope | PASS — Azure portal confirmed successful creation; tenant-specific sign-in requested Authenticator setup; governance/roles still to verify | Redacted portal observation |
| P2 licensing check | 2026-12-20 | Identify suitable license/trial | Public pricing and trial identified; in-tenant eligibility not yet verified; no purchase | [Microsoft Entra pricing](https://www.microsoft.com/en-us/security/microsoft-entra-pricing) |
| Terraform validate and fmt | 2026-12-20 | Pass | PASS — GitHub Actions; not an authenticated Azure plan | [CI run 8](https://github.com/Rafaleto3/azure-entra-identity-security/actions/runs/50631385559) |
| Offline mocked security assertions | 2026-12-20 | Pass, no real resources | PASS — 5 passed, 0 failed: defaults, report-only, emergency exclusion, immutable OIDC and wildcard rejection | [CI run 8](https://github.com/Rafaleto3/azure-entra-identity-security/actions/runs/50631385559) |
| Terraform plan | | Reviewed, only lab resources | Pending | |
| Deployment | | Successful | Pending | |
| Security checks | | As documented | Pending | |
| Failure/recovery test | | As documented | Pending | |
| Cleanup | | Lab resources removed | Pending | |

Add sanitized screenshots and short commands, record problems honestly, and include your troubleshooting decisions.

## Additional live preflight evidence — 2026-12-20

| Test | Expected | Actual | Status |
|---|---|---|---|
| Directory visibility | New lab appears alongside production tenant | Original portal refresh showed both directories and distinct lab switch option | PASS |
| Lab administrator MFA enrollment | Complete tenant-specific enrollment | My Sign-ins showed BadRequest; registration-method API returned 401. Cause not yet confirmed | BLOCKED |

No production MFA settings changed. See the deployment journal for the next troubleshooting step.
