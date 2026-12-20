output "resource_group" {
  value = azurerm_resource_group.lab.name
}
output "pilot_group_object_id" {
  value = azuread_group.pilot.object_id
}
output "policy_object_id" {
  value = var.enable_report_only_ca ? basename(azuread_conditional_access_policy.pilot_mfa[0].id) : null
}
output "github_client_id" {
  value = azurerm_user_assigned_identity.github.client_id
}
output "workspace_id" {
  value = azurerm_log_analytics_workspace.lab.workspace_id
}
