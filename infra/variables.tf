variable "subscription_id" {
  description = "Disposable Azure subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID"
  type        = string
}

variable "location" {
  description = "Azure region; confirm resource availability and pricing"
  type        = string
  default     = "eastus"
}

variable "suffix" {
  description = "Unique 4-10 lowercase letters/digits appended to globally unique names"
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]{4,10}$", var.suffix))
    error_message = "Use 4-10 lowercase letters/digits."
  }
}

variable "confirm_lab_only" {
  description = "Explicit acknowledgement that this is an isolated, disposable authorized lab"
  type        = bool
  default     = false
  validation {
    condition     = var.confirm_lab_only
    error_message = "Set confirm_lab_only=true only after verifying the subscription, tenant, budget, and authorization."
  }
}


variable "pilot_user_object_ids" {
  description = "Dedicated lab test-user object IDs; never use administrator or production users"
  type        = set(string)
  validation {
    condition = length(var.pilot_user_object_ids) >= 1 && alltrue([
      for id in var.pilot_user_object_ids : can(regex("^[0-9a-fA-F-]{36}$", id))
    ])
    error_message = "Supply at least one valid test-user object ID."
  }
}

variable "emergency_access_object_ids" {
  description = "Object IDs of the lab tenant's independently managed emergency-access accounts"
  type        = set(string)
  validation {
    condition = length(var.emergency_access_object_ids) >= 2 && alltrue([
      for id in var.emergency_access_object_ids : can(regex("^[0-9a-fA-F-]{36}$", id))
    ])
    error_message = "Supply the two existing lab emergency-access account object IDs."
  }
}

variable "github_repository" {
  description = "Exact GitHub OIDC repository component: owner@owner-id/repo@repo-id (immutable) or owner/repo (legacy)"
  type        = string
  validation {
    condition     = can(regex("^([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+|[A-Za-z0-9_.-]+@[0-9]+/[A-Za-z0-9_.-]+@[0-9]+)$", var.github_repository))
    error_message = "Use exact owner@owner-id/repo@repo-id (immutable) or owner/repo (legacy), never a URL or wildcard."
  }
}

variable "enable_report_only_ca" {
  description = "Enable report-only pilot policy only after confirming Entra licensing and administrator approval"
  type        = bool
  default     = false
}

variable "enable_entra_diagnostics" {
  description = "Opt-in to tenant-level sign-in/audit export ONLY in dedicated lab tenant; may incur costs"
  type        = bool
  default     = false
}
