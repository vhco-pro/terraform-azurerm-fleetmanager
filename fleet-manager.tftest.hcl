mock_provider "azurerm" {
  mock_resource "azurerm_resource_group" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/example-fleet-rg"
    }
  }
}

mock_provider "azapi" {
  mock_resource "azapi_resource" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/example-fleet-rg/providers/Microsoft.ContainerService/fleets/example-fleet"
    }
  }
}

run "fleet_and_strategy" {
  command = apply

  variables {
    fleet_manager_name       = "example-fleet"
    resource_group_name      = "example-fleet-rg"
    fleet_member_name        = "example-member"
    fleet_member_group       = "int"
    aks_cluster_resource_id  = "/subscriptions/00000000-0000-0000-0000-000000000001/resourceGroups/example-aks-rg/providers/Microsoft.ContainerService/managedClusters/example-aks"
    integration_wait_seconds = 3600
  }

  assert {
    condition     = output.fleet_manager_name == "example-fleet" && azapi_resource.fleet_manager.body.properties.hubProfile.dnsPrefix == "example-fleet"
    error_message = "The fleet name and DNS prefix must follow the configured fleet."
  }
  assert {
    condition     = azurerm_kubernetes_fleet_member.fleet_member.group == "int" && azurerm_kubernetes_fleet_member.fleet_member.kubernetes_cluster_id == var.aks_cluster_resource_id
    error_message = "The existing cluster must be assigned to the requested update group."
  }
  assert {
    condition     = [for stage in azurerm_kubernetes_fleet_update_strategy.update_strategy.stage : stage.name] == ["integration-stage", "acceptance-stage", "production-stage"]
    error_message = "The integration, acceptance and production rollout order must be preserved."
  }
  assert {
    condition     = azurerm_kubernetes_fleet_update_strategy.update_strategy.stage[0].after_stage_wait_in_seconds == 3600
    error_message = "The integration stage must respect its wait override."
  }
}
