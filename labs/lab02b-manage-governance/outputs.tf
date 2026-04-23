output "subscription_id" {
  value       = data.azurerm_subscription.current.subscription_id
  description = "Current subscription ID where policy is assigned."
}

output "effective_policy_phase" {
  value       = var.policy_phase
  description = "Current lab phase: require or inherit."
}

output "require_policy_assignment_id" {
  value       = try(azurerm_resource_group_policy_assignment.require_tag_and_value[0].id, null)
  description = "Task 2 assignment ID when policy_phase=require."
}

output "inherit_policy_assignment_id" {
  value       = try(azurerm_resource_group_policy_assignment.inherit_tag_if_missing[0].id, null)
  description = "Task 3 assignment ID when policy_phase=inherit."
}

output "inherit_policy_remediation_id" {
  value       = try(azurerm_resource_group_policy_remediation.inherit_tag_remediation[0].id, null)
  description = "Remediation task ID for inherit policy."
}

output "resource_group_lock_id" {
  value       = azurerm_management_lock.rg_cannot_delete.id
  description = "Management lock ID created for the resource group."
}
