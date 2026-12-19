# Azure Kubernetes Fleet Manager

Terraform and OpenTofu module for creating an Azure Kubernetes Fleet Manager with a hub cluster, joining an existing AKS cluster to an update group, and defining a staged integration, acceptance and production update strategy.

## Example

The [example](example.d/) accepts the subscription ID and the ARM resource ID of an existing AKS cluster. Select unique fleet and resource group names and a regionally unique hub DNS prefix. Choose `int`, `acc`, or `prd` for the member's update group.

Fleet creation uses AzAPI with `Microsoft.ContainerService/fleets@2025-03-01` because the AzureRM provider deprecated the hub profile. See [Microsoft’s Fleet hub example](https://learn.microsoft.com/en-us/azure/kubernetes-fleet/howto-managed-namespaces). AzureRM manages the member and update strategy.

The default wait intervals preserve the previous implementation. Set `integration_wait_seconds`, `acceptance_wait_seconds` and `production_wait_seconds` for your rollout schedule. The module creates a strategy without starting an update run.

## Verification

Run `scripts/verify.sh` with the tools declared in [`.tool-versions`](.tool-versions). Mocked Terraform and OpenTofu tests cover the fleet, member and ordered rollout strategy. Floci AZ 0.20.0 supports managed Kubernetes clusters but does not implement Fleet Manager, Fleet member or update strategy operations. This module's Fleet behavior therefore requires a real Azure subscription test.

## License

[Apache-2.0](LICENSE).

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 4.0, < 6.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azapi"></a> [azapi](#provider\_azapi) | ~> 2.0 |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 4.0, < 6.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azapi_resource.fleet_manager](https://registry.terraform.io/providers/Azure/azapi/latest/docs/resources/resource) | resource |
| [azurerm_kubernetes_fleet_member.fleet_member](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_fleet_member) | resource |
| [azurerm_kubernetes_fleet_update_strategy.update_strategy](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_fleet_update_strategy) | resource |
| [azurerm_resource_group.fleet_manager_rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_acceptance_wait_seconds"></a> [acceptance\_wait\_seconds](#input\_acceptance\_wait\_seconds) | Seconds to wait after the acceptance stage. | `number` | `120000` | no |
| <a name="input_aks_cluster_resource_id"></a> [aks\_cluster\_resource\_id](#input\_aks\_cluster\_resource\_id) | The ARM resource ID of the AKS cluster. | `string` | n/a | yes |
| <a name="input_dns_prefix"></a> [dns\_prefix](#input\_dns\_prefix) | Regionally unique fleet hub DNS prefix, defaulting to the fleet name. | `string` | `null` | no |
| <a name="input_fleet_manager_name"></a> [fleet\_manager\_name](#input\_fleet\_manager\_name) | Name of the Fleet Manager. | `string` | `"test-fleet-manager"` | no |
| <a name="input_fleet_member_group"></a> [fleet\_member\_group](#input\_fleet\_member\_group) | The update group the fleet member should be a member of. | `string` | n/a | yes |
| <a name="input_fleet_member_name"></a> [fleet\_member\_name](#input\_fleet\_member\_name) | The name for the fleet member. | `string` | n/a | yes |
| <a name="input_integration_wait_seconds"></a> [integration\_wait\_seconds](#input\_integration\_wait\_seconds) | Seconds to wait after the integration stage. | `number` | `600000` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region for the fleet. | `string` | `"westeurope"` | no |
| <a name="input_production_wait_seconds"></a> [production\_wait\_seconds](#input\_production\_wait\_seconds) | Seconds to wait after the production stage. | `number` | `120000` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group to create for the fleet. | `string` | `"fleet-manager-rg"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_fleet_manager_id"></a> [fleet\_manager\_id](#output\_fleet\_manager\_id) | The ID of the Fleet Manager |
| <a name="output_fleet_manager_name"></a> [fleet\_manager\_name](#output\_fleet\_manager\_name) | The name of the Fleet Manager |
<!-- END_TF_DOCS -->
