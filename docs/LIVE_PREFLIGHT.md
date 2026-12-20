# Live deployment preflight — 2026-12-20

## Tenant isolation: blocked pending separate lab tenant

- Opened the authenticated Azure portal and examined Directories + subscriptions and Entra Manage tenants. Only the existing business directory was available; it includes real users and is not authorized for this identity lab.
- The tenant creation UI offered Governed Workforce and External. The Governed Workforce setup requires a subscription and resource group in the governing tenant. Microsoft documents that this flow establishes a governance relationship with the existing tenant. The External configuration is not the workforce IAM/PIM lab we need.
- Stopped before submitting tenant creation. No user, group, role assignment, Conditional Access policy, diagnostic setting, license, subscription or directory relationship was changed.
- The user selected a standalone workforce test tenant and separate isolated lab subscription. The existing Azure subscription and production directory must not be transferred or altered.
- Reference: [Microsoft tenant creation documentation](https://learn.microsoft.com/en-us/entra/fundamentals/create-new-tenant).

## Preventing a known workload-authentication failure

Project 2 experienced an actual AADSTS700213 federation subject mismatch. New repositories may use an immutable GitHub subject, so this repository now accepts both the exact immutable repository component and the exact legacy format, with no wildcard. A mock regression test verifies the immutable format and rejects wildcard subjects. This change is preventive; it is not proof of live Project 3 authentication. See [OIDC reference](https://docs.github.com/en/actions/reference/security/oidc).

## Deployment acceptance gate

1. Sign in to standalone test tenant. Verify the active tenant and subscription association without publishing IDs. Review scope, cost and authorization; keep state private.
2. Verify license entitlements before any Conditional Access or PIM exercise. Create dedicated non-admin pilot accounts and two independently managed emergency access accounts; confirm pilot and emergency IDs are distinct and privileged accounts are excluded.
3. Validate Terraform, run mock tests, generate and inspect a lab-only saved plan with both optional flags false. Apply only the reviewed plan.
4. Test live scoped Reader OIDC sign-in using the exact immutable subject. No client secret or broad roles.
5. If licensed, deploy the explicitly scoped report-only MFA policy; run What If and sign-in-log checks. Report-only is not enforcement.
6. If licensed, assign eligible Reader at lab RG scope; activate and deactivate using the pilot identity, observe access and audit results. Do not make users persistent privileged admins.
7. If permitted and within budget, turn on dedicated test tenant diagnostics and verify ingestion using actual events. Record unavailable licensing/permissions as limitations rather than claiming success.
8. Retain only approved low-cost resources, and document cleanup/scheduled review. No live security claims yet.
