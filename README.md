# Azure and Microsoft Entra Identity Security
An authorized identity governance portfolio lab for IAM Engineer, Microsoft Entra Consultant, Cloud Security Engineer and SC-300 preparation.

**Status:** source implementation; live preflight performed and a separate workforce lab directory created using existing billing; live deployment pending new-directory sign-in, verification of isolation and isolated lab subscription, and licensing. No production directory policies or roles were changed. Conditional Access is opt-in and report-only; PIM and MFA registration are intentionally guided exercises, not tenant-wide automation.

[Live preflight](docs/LIVE_PREFLIGHT.md) | [Architecture](docs/ARCHITECTURE.md) | [Deployment](docs/DEPLOYMENT.md) | [Identity exercises](docs/LAB_EXERCISES.md) | [Evidence log](docs/EVIDENCE.md)

## What is implemented
- Terraform-managed security group for dedicated non-admin pilot members; precondition excludes emergency accounts and deploying identity.
- Optional report-only Conditional Access MFA policy, explicitly scoped and never enforced.
- User-assigned managed identity with federated GitHub credential bound to identity-lab environment; Reader only at the lab resource group.
- Log Analytics workspace, optional sign-in/audit export and KQL investigation queries.
- Read-only proof workflow, control-plane verification script and PIM eligible-Reader exercise with activation/deactivation evidence.
## Prerequisites
Use an isolated tenant and Azure subscription you are authorized to administer. Do not apply to a real Corvynt tenant with business users. Conditional Access requires suitable Entra licensing (typically P1); PIM requires P2 or Identity Governance. Check licenses for affected test accounts and the directory admin rights needed for group/CA management. The deploying identity needs approved group management and Conditional Access administration rights in the lab tenant plus scoped Azure resource creation/RBAC assignment rights. Tenant diagnostic settings need appropriate administrator access and available categories.
## Run
Create dedicated pilot users and emergency accounts through the approved lab process; obtain **only object IDs** (not passwords or tokens). Copy the tfvars example and replace all placeholders, including the exact GitHub repository. Keep flags false for first deployment. Review plan and resources using the common deployment runbook, then complete the exercises in sequence. Execute `bash scripts/verify.sh` if authorized. It checks the policy mode and lists lab configuration; sign-in, PIM and log testing must be performed separately. To enable the optional policy and diagnostic export, review each changed plan and apply only after approvals and license/cost checks.
## Safety and cost
Workload identity is restricted to a disposable RG. CA targets only the supplied pilot identities; use only non-admin users. The operator is responsible for checking pilot membership and emergency access before deployment. The report-only policy does not enforce MFA; PIM cannot be demonstrated without licensing and real activation. Log Analytics retention and ingestion, testing and premium licenses may incur charges. Do not turn on tenant-wide diagnostics for a production tenant; daily quota is not a billing cap. Use approved trials only if eligible.
## References
- https://learn.microsoft.com/en-us/entra/fundamentals/licensing
- https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-resource-roles-assign-roles
- https://learn.microsoft.com/en-us/azure/active-directory/conditional-access/howto-conditional-access-insights-reporting
- https://registry.terraform.io/providers/hashicorp/azuread/3.4.0/docs/resources/conditional_access_policy

Local verification results: [LOCAL_VALIDATION.md](docs/LOCAL_VALIDATION.md).
