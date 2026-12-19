variable "subscription_id" {
  type        = string
  description = "Azure subscription ID."
}

variable "aks_cluster_resource_id" {
  type        = string
  description = "Resource ID of an existing AKS cluster."
}

variable "fleet_name" {
  type        = string
  description = "A unique Fleet Manager name."
}

module "fleet_manager" {
  source = "../"

  resource_group_name      = "${var.fleet_name}-rg"
  fleet_manager_name       = var.fleet_name
  fleet_member_name        = "example-member"
  fleet_member_group       = "int"
  aks_cluster_resource_id  = var.aks_cluster_resource_id
  integration_wait_seconds = 3600
  acceptance_wait_seconds  = 3600
  production_wait_seconds  = 0
}
