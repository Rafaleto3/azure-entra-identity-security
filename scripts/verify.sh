#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../infra"
group=$(terraform output -raw pilot_group_object_id)
rg=$(terraform output -raw resource_group)
az ad group show --group "$group" --query '{displayName:displayName,securityEnabled:securityEnabled}' -o json
policy=$(terraform output -json | jq -r '.policy_object_id.value // empty')
if [[ -n "$policy" ]]; then
  mode=$(az rest --method get --url "https://graph.microsoft.com/v1.0/identity/conditionalAccess/policies/$policy" --query state -o tsv)
  [[ "$mode" == enabledForReportingButNotEnforced ]]
  echo "PASS: Conditional Access is report-only"
else
  echo "SKIP: Optional Conditional Access policy not provisioned"
fi
az identity list -g "$rg" --query '[].name' -o tsv
az role assignment list --resource-group "$rg" --query '[].roleDefinitionName' -o tsv
echo "Review the output and ensure the workload identity has only the expected Reader assignment. Inherited roles may also appear."
