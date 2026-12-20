# Live Azure lab deployment journal

**Date:** 2026-12-20  
**Scope:** Authorized personal portfolio lab; not a customer or production workload.  
**Evidence status:** Live tenant isolation preflight completed; live deployment remains blocked pending a standalone test tenant and lab subscription. Configuration validation and five offline mocked security tests passed (see [current evidence](EVIDENCE.md)). Mock tests do not prove live identity outcomes.

## Shared preparation

- The Azure subscription was verified as enabled. A dedicated Standard LRS Azure Files share was provisioned and verified mounted in Cloud Shell to preserve Terraform state between sessions.
- Cloned all three public project repositories into Cloud Shell; executed `terraform init`, `terraform validate`, and `terraform test` for each. Raw logs and Terraform plan/state files remain private; this journal contains only sanitized results.
- Required resource provider registrations initially were missing. With authorization, submitted registration for Compute, Network, Key Vault, Operational Insights, Insights, Managed Identity, App and Container Registry. Initial verification showed Insights and Managed Identity registered; the other six were registering. The registrations were subsequently verified for the existing subscription; the separate identity lab subscription must be checked independently.
- Budget target: USD 40/month for the labs; use small resources, deallocate test compute and scale the demo to zero when idle. A budget target is not an enforced spending cap.

## Execution results

| Step | Observed result |
|---|---|
| Terraform provider initialization / validation | PASS |
| Mock opt-in defaults | PASS |
| Mock report-only Conditional Access policy | PASS |
| Mock rejection of emergency-access account as a pilot user | PASS |
| Mock immutable OIDC subject and wildcard rejection | PASS — both added tests passed in [CI run 8](https://github.com/Rafaleto3/azure-entra-identity-security/actions/runs/50631385559), 5 total |
| Live identity group / policies / diagnostics / privileged identity management tests | NOT RUN |

### Isolation gate

The existing Azure subscription is associated with the company's current Entra directory; the account list showed one enabled subscription in that directory. The portal showed only the existing directory; the user selected a standalone workforce test tenant rather than creating a governance relationship with the business directory. See [live preflight](LIVE_PREFLIGHT.md). No Conditional Access policy was enabled, no users or administrative roles were modified, and no production directory policy was changed. The live identity lab requires a verified, authorized non-production directory and an appropriate Azure subscription/licensing arrangement. The design uses report-only controls and explicit pilot user/emergency-access exclusion safeguards.

**Lesson:** Treat the identity tenant and Azure resource-group scope as different security boundaries. A resource group isolates Azure resources but does not itself isolate tenant-wide directory policies. Mock tests demonstrate intent, not actual sign-in outcomes. PIM, Conditional Access logging and any premium-license features must be confirmed in the separate tenant before claiming live evidence.

## Interview discussion

Walk through the pilot group, report-only MFA policy, emergency-account exclusions, workload federation scoped to a lab resource group, and diagnostic KQL. Describe why live tests were deliberately stopped at the isolation boundary rather than modifying a company's current identity environment. Explain the five mock test assertions and how you will validate them using authorized test users and sign-in data.

## Next evidence to collect

- Test-tenant and licensing readiness; synthetic pilot and emergency-access accounts, with personal data excluded from the journal.
- Report-only CA policy and simulated sign-in outcomes, workload identity OIDC access proof, PIM exercise if licensed, sanitized test logs/detection findings.
- Explicit confirmation that no production tenant policies changed.
