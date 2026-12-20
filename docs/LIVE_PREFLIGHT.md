# Live deployment preflight — 2026-12-20

## Initial tenant isolation gate (historical)

- Opened the authenticated Azure portal and examined Directories + subscriptions and Entra Manage tenants. Only the existing business directory was available; it includes real users and is not authorized for this identity lab.
- The tenant creation UI offered Governed Workforce and External. The Governed Workforce setup requires a subscription and resource group in the governing tenant. Microsoft documents that this flow establishes a governance relationship with the existing tenant. The External configuration is not the workforce IAM/PIM lab we need.
- Stopped before submitting tenant creation. No user, group, role assignment, Conditional Access policy, diagnostic setting, license, subscription or directory relationship was changed.
- The user selected a standalone workforce test tenant and separate isolated lab subscription. The existing Azure subscription and production directory must not be transferred or altered.
- Reference: [Microsoft tenant creation documentation](https://learn.microsoft.com/en-us/entra/fundamentals/create-new-tenant).

## Follow-up — new lab directory created (2026-12-20)

After the initial isolation gate, the owner authorized reusing the existing Azure billing account while creating a separate workforce directory. The default tenant governance template had no role or application assignments; the creation review reported no governance policy template available. A new dedicated resource group was created for the tenant billing asset (not the business website resource group). Azure displayed **Tenant creation was successful**, and the new-directory link led to a tenant-specific Microsoft sign-in requiring Authenticator enrollment. The directory exists; successful sign-in, effective governance relationship/roles, licensing and Azure subscription association in the new directory have not yet been verified. The existing subscription was not transferred, and no business directory policies, users, roles or licenses were changed. Do not proceed with Terraform until its lab-only tenant and Azure subscription have been verified.

P2 licensing research: Microsoft's U.S. list price is $10/user/month on an annually renewing subscription; a trial is advertised, subject to eligibility and offer terms. P1 is $7/user/month; P2 adds PIM and risk-based Conditional Access. No trial was activated and no purchase or annual commitment was made. See [Microsoft Entra pricing](https://www.microsoft.com/en-us/security/microsoft-entra-pricing). The owner must complete tenant sign-in and verify trial/license availability, licensed pilot users and budget before any premium tests.

## Preventing a known workload-authentication failure

Project 2 experienced an actual AADSTS700213 federation subject mismatch. New repositories may use an immutable GitHub subject, so this repository now accepts both the exact immutable repository component and the exact legacy format, with no wildcard. A mock regression test verifies the immutable format and rejects wildcard subjects. This change is preventive; it is not proof of live Project 3 authentication. See [OIDC reference](https://docs.github.com/en/actions/reference/security/oidc).

## Deployment acceptance gate

1. Sign in to the new test tenant; verify the absence of unwanted governance access. Verify the active tenant and subscription association without publishing IDs. Review scope, cost and authorization; keep state private.
2. Verify license entitlements before any Conditional Access or PIM exercise. Create dedicated non-admin pilot accounts and two independently managed emergency access accounts; confirm pilot and emergency IDs are distinct and privileged accounts are excluded.
3. Validate Terraform, run mock tests, generate and inspect a lab-only saved plan with both optional flags false. Apply only the reviewed plan.
4. Test live scoped Reader OIDC sign-in using the exact immutable subject. No client secret or broad roles.
5. If licensed, deploy the explicitly scoped report-only MFA policy; run What If and sign-in-log checks. Report-only is not enforcement.
6. If licensed, assign eligible Reader at lab RG scope; activate and deactivate using the pilot identity, observe access and audit results. Do not make users persistent privileged admins.
7. If permitted and within budget, turn on dedicated test tenant diagnostics and verify ingestion using actual events. Record unavailable licensing/permissions as limitations rather than claiming success.
8. Retain only approved low-cost resources, and document cleanup/scheduled review. No live security claims yet.
