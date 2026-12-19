variable "fleet_member_name" {
  description = "The name for the fleet member."
  type        = string
}

variable "fleet_member_group" {
  description = "The update group the fleet member should be a member of."
  type        = string

  validation {
    condition     = contains(["int", "acc", "prd"], var.fleet_member_group)
    error_message = "The fleet member group must be one of: int, acc, prd."
  }
}

variable "aks_cluster_resource_id" {
  description = "The ARM resource ID of the AKS cluster."
  type        = string
}

variable "fleet_manager_name" {
  description = "Name of the Fleet Manager."
  type        = string
  default     = "test-fleet-manager"
}

variable "resource_group_name" {
  description = "Resource group to create for the fleet."
  type        = string
  default     = "fleet-manager-rg"
}

variable "location" {
  description = "Azure region for the fleet."
  type        = string
  default     = "westeurope"
}

variable "dns_prefix" {
  description = "Regionally unique fleet hub DNS prefix, defaulting to the fleet name."
  type        = string
  default     = null
}

variable "integration_wait_seconds" {
  description = "Seconds to wait after the integration stage."
  type        = number
  default     = 600000
}

variable "acceptance_wait_seconds" {
  description = "Seconds to wait after the acceptance stage."
  type        = number
  default     = 120000
}

variable "production_wait_seconds" {
  description = "Seconds to wait after the production stage."
  type        = number
  default     = 120000
}
