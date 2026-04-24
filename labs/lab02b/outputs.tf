output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "The name of the resource group."
}

output "require_cost_center_policy_assignment_id" {
  value       = azurerm_resource_group_policy_assignment.require_cost_center.id
  description = "The ID of the policy assignment requiring the Cost Center tag."
}

output "inherit_cost_center_policy_assignment_id" {
  value       = azurerm_resource_group_policy_assignment.inherit_cost_center.id
  description = "The ID of the policy assignment inheriting the Cost Center tag."
}
