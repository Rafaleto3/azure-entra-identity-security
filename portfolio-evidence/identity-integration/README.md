# Microsoft Entra application integration and validation — offline lab

## Purpose
Demonstrate disciplined identity application onboarding, change-control checks, MFA/Conditional Access assignment, SAML/OIDC terminology, certificate lifecycle tracking and SCIM readiness. This is a portfolio practice exercise, not a production integration and not evidence of an employment duration.

## Run
```powershell
pwsh -File ./Entra_Identity_Integration_Lab.ps1
```
Windows PowerShell can also execute the script. No Azure subscription or secret is required.

## Evidence
The script processes three fictional applications, exports an application-validation CSV and a JSON test summary, and fails if the expected two pass and one hold outcomes are not observed. The held legacy application identifies missing MFA and Conditional Access, test-login failure, an overbroad group and near-expiry certificate. All input attributes are simulated; no SAML assertion, OIDC token, SCIM endpoint, or live Entra configuration has been validated.

## Proposed real-tenant acceptance gate
1. Confirm owner, approved application assignment and identity governance scope.
2. Use an authorized non-production tenant to configure SAML/OIDC, app registration and least-privilege group assignment.
3. Validate test authentication, MFA, Conditional Access and SCIM create/update/disable where supported.
4. Preserve sanitized configuration, sign-in and provisioning evidence; remediate or document exceptions.
5. Require approval and rollback before production change.

Targets: IAM Security Engineer, Identity Security Engineer, Entra Administrator. Related skills to demonstrate through actual hands-on personal practice: SSO/SAML/OIDC, Microsoft Graph PowerShell, Entra Connect, PIM, BeyondTrust and SailPoint. Those integrations are deliberately not claimed as completed.