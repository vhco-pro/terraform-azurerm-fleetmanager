resource "azurerm_resource_group" "fleet_manager_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azapi_resource" "fleet_manager" {
  type      = "Microsoft.ContainerService/fleets@2025-03-01"
  name      = var.fleet_manager_name
  location  = azurerm_resource_group.fleet_manager_rg.location
  parent_id = azurerm_resource_group.fleet_manager_rg.id

  body = {
    properties = {
      hubProfile = {
        dnsPrefix = var.dns_prefix == null ? var.fleet_manager_name : var.dns_prefix
      }
    }
  }

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_kubernetes_fleet_member" "fleet_member" {
  kubernetes_cluster_id = var.aks_cluster_resource_id
  kubernetes_fleet_id   = azapi_resource.fleet_manager.id
  name                  = var.fleet_member_name
  group                 = var.fleet_member_group
}

resource "azurerm_kubernetes_fleet_update_strategy" "update_strategy" {
  name                        = "default-update-strategy"
  kubernetes_fleet_manager_id = azapi_resource.fleet_manager.id

  stage {
    name                        = "integration-stage"
    after_stage_wait_in_seconds = var.integration_wait_seconds
    group {
      name = "int"
    }
  }
  stage {
    name                        = "acceptance-stage"
    after_stage_wait_in_seconds = var.acceptance_wait_seconds
    group {
      name = "acc"
    }
  }
  stage {
    name                        = "production-stage"
    after_stage_wait_in_seconds = var.production_wait_seconds
    group {
      name = "prd"
    }
  }

  timeouts {
    create = "30m"
    read   = "5m"
    update = "30m"
    delete = "30m"
  }
}
