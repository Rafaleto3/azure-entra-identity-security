# Entra lab architecture
```mermaid
flowchart LR
  Test["Dedicated test user"] --> Group["Pilot security group"]
  Emergency["Emergency access accounts"] -. excluded .-> CA["Report-only MFA policy"]
  Group --> CA
  CA --> Signin["Sign-in log results"]
  PIM["PIM eligible Reader role"] -->|Time-bound activation| RG["Disposable Azure resource group"]
  GH["GitHub identity-lab environment"] -->|OIDC token exchange| MI["User-assigned managed identity"]
  MI -->|Reader only| RG
  Signin --> Logs["Optional lab Log Analytics"]
  PIM --> Logs
  MI --> Logs
```
The Terraform code never creates an enforcing Conditional Access policy, assigns a tenant-wide administrative role, creates user passwords, modifies existing policies, or enables tenant diagnostics by default. Test only in a separately authorized non-production tenant.
