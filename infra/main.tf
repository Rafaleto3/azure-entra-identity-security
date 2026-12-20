data "azuread_client_config" "current" {}

locals {
  name = "azidentity-${var.suffix}"
  tags = {
    project     = "azure-entra-identity-security"
    environment = "lab"
    managed_by  = "terraform"
  }
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-${local.name}"
  location = var.location
  tags     = local.tags
}

resource "azuread_group" "pilot" {
  display_name     = "LAB-CA-PILOT-${var.suffix}"
  security_enabled = true
  description      = "Dedicated non-admin test accounts for report-only MFA"
  owners           = [data.azuread_client_config.current.object_id]
  members          = var.pilot_user_object_ids

  lifecycle {
    precondition {
      condition     = length(setintersection(toset([for id in var.pilot_user_object_ids : lower(id)]), toset([for id in var.emergency_access_object_ids : lower(id)]))) == 0 && !contains([for id in var.pilot_user_object_ids : lower(id)], lower(data.azuread_client_config.current.object_id))
      error_message = "Pilot members cannot include emergency access accounts or the deploying identity."
    }
  }
}

resource "azuread_conditional_access_policy" "pilot_mfa" {
  count        = var.enable_report_only_ca ? 1 : 0
  display_name = "LAB-ReportOnly-MFA-${var.suffix}"
  # Intentionally not configurable to enabled. Report-only never enforces this policy.
  state = "enabledForReportingButNotEnforced"

  conditions {
    client_app_types = ["all"]
    applications {
      included_applications = ["All"]
    }
    users {
      included_groups = [azuread_group.pilot.object_id]
      excluded_users  = tolist(var.emergency_access_object_ids)
    }
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = ["mfa"]
  }
}

resource "azurerm_user_assigned_identity" "github" {
  name                = "id-reader-${var.suffix}"
  location            = var.location
  resource_group_name = azurerm_resource_group.lab.name
  tags                = local.tags
}

resource "azurerm_federated_identity_credential" "github" {
  name      = "github-identity-lab"
  parent_id = azurerm_user_assigned_identity.github.id
  audience  = ["api://AzureADTokenExchange"]
  issuer    = "https://token.actions.githubusercontent.com"
  subject   = "repo:${var.github_repository}:environment:identity-lab"
}

resource "azurerm_role_assignment" "reader" {
  scope                = azurerm_resource_group.lab.id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.github.principal_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_log_analytics_workspace" "lab" {
  name                = "law-${local.name}"
  location            = var.location
  resource_group_name = azurerm_resource_group.lab.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
  daily_quota_gb      = 0.1
  tags                = local.tags
}

resource "azurerm_monitor_aad_diagnostic_setting" "lab" {
  count                      = var.enable_entra_diagnostics ? 1 : 0
  name                       = "diag-${local.name}"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.lab.id

  enabled_log {
    category = "AuditLogs"
  }
  enabled_log {
    category = "SignInLogs"
  }
  enabled_log {
    category = "ServicePrincipalSignInLogs"
  }
  enabled_log {
    category = "ManagedIdentitySignInLogs"
  }
}
