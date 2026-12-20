mock_provider "azurerm" {}
mock_provider "azuread" {
  mock_data "azuread_client_config" {
    defaults = { object_id = "00000000-0000-0000-0000-000000000099" }
  }
}

variables {
  subscription_id  = "00000000-0000-0000-0000-000000000010"
  tenant_id        = "00000000-0000-0000-0000-000000000011"
  suffix           = "mock123"
  confirm_lab_only = true

  pilot_user_object_ids       = ["00000000-0000-0000-0000-000000000021"]
  emergency_access_object_ids = ["00000000-0000-0000-0000-000000000022", "00000000-0000-0000-0000-000000000023"]
  github_repository           = "example-owner/example-repo"
}
run "opt_in_defaults" {
  command = plan
  assert {
    condition     = length(azuread_conditional_access_policy.pilot_mfa) == 0 && length(azurerm_monitor_aad_diagnostic_setting.lab) == 0
    error_message = "Policy and tenant diagnostics require opt-in."
  }
  assert {
    condition     = azurerm_role_assignment.reader.role_definition_name == "Reader" && azurerm_federated_identity_credential.github.subject == "repo:example-owner/example-repo:environment:identity-lab"
    error_message = "Workload permissions must be Reader with a restricted federation subject."
  }
}
run "report_only_policy" {
  command = plan
  variables {
    enable_report_only_ca = true
  }
  assert {
    condition     = azuread_conditional_access_policy.pilot_mfa[0].state == "enabledForReportingButNotEnforced"
    error_message = "The policy may never enforce Conditional Access."
  }
}
run "reject_emergency_user" {
  command = plan
  variables {
    pilot_user_object_ids = ["00000000-0000-0000-0000-000000000022"]
  }
  expect_failures = [azuread_group.pilot]
}

run "immutable_oidc_subject" {
  command = plan
  variables {
    github_repository = "example-owner@123/example-repo@456"
  }
  assert {
    condition     = azurerm_federated_identity_credential.github.subject == "repo:example-owner@123/example-repo@456:environment:identity-lab"
    error_message = "The immutable repository component must be preserved exactly."
  }
}
run "reject_wildcard_subject" {
  command = plan
  variables {
    github_repository = "example-owner/*"
  }
  expect_failures = [var.github_repository]
}
